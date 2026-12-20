#!/usr/bin/env bash
set -e
docker rm -f my-mysql 2>/dev/null || true
docker volume rm mysql_data 2>/dev/null || true
docker run --name my-mysql \
  -e MYSQL_ROOT_PASSWORD=123 \
  -e LANG=C.UTF-8 \
  -e MYSQL_INITDB_SKIP_TZINFO=1 \
  -v mysql_data:/var/lib/mysql \
  -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf \
  -d mysql:8.0
for i in $(seq 1 60); do docker exec my-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec -u mysql my-mysql sh -c ': > /var/lib/mysql/general.log'
docker exec -i my-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE fulltext_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE fulltext_practice;
CREATE TABLE articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    body TEXT NOT NULL,
    author VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
INSERT INTO articles (title, body, author) VALUES
  ('MySQL FULLTEXT search', 'MySQL provides full-text search capabilities. You can search for words in text columns using MATCH AGAINST syntax. FULLTEXT indexes are fast.', 'Иван'),
  ('MySQL replication', 'MySQL replication allows you to replicate data from one server to another. It is useful for backup and scaling. FULLTEXT search works well with replication.', 'Мария'),
  ('Optimizing MySQL queries', 'Query optimization is important for performance. Use indexes, EXPLAIN, and FULLTEXT search to speed up slow queries.', 'Пётр'),
  ('InnoDB full-text search', 'InnoDB supports FULLTEXT indexes since MySQL 5.6. InnoDB full-text search is crash-safe and does not have the 50% threshold that MyISAM has.', 'Ольга'),
  ('Boolean mode in MySQL', 'Boolean mode allows you to use operators like + (required), - (excluded), * (wildcard), and "..." (phrase) in FULLTEXT searches.', 'Алексей');
SELECT * FROM articles;
-- LIKE full scan
EXPLAIN SELECT * FROM articles WHERE body LIKE '%replication%';
-- create FULLTEXT index
CREATE FULLTEXT INDEX ft_articles ON articles(title, body);
SHOW INDEX FROM articles;
-- natural language mode
SELECT id, title, MATCH(title, body) AGAINST('replication') AS score
FROM articles
WHERE MATCH(title, body) AGAINST('replication');
-- boolean mode
SELECT id, title FROM articles WHERE MATCH(title, body) AGAINST('+MySQL -replication' IN BOOLEAN MODE);
SELECT id, title FROM articles WHERE MATCH(title, body) AGAINST('"full-text search"' IN BOOLEAN MODE);
SELECT id, title FROM articles WHERE MATCH(title, body) AGAINST('optim*' IN BOOLEAN MODE);
SQL
docker exec my-mysql mysqldump -uroot -p123 --databases fulltext_practice --skip-lock-tables > dump.sql
docker exec my-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f my-mysql
docker volume rm mysql_data || true
