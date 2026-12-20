#!/usr/bin/env bash
set -e
docker rm -f products-mysql 2>/dev/null || true
docker volume rm mysql_data 2>/dev/null || true
docker run --name products-mysql \
  -e MYSQL_ROOT_PASSWORD=123 \
  -e LANG=C.UTF-8 \
  -v mysql_data:/var/lib/mysql \
  -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf \
  -d mysql:8.0
for i in $(seq 1 60); do
  if docker exec products-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1; then echo "MYSQL_READY"; break; fi
  sleep 2
done
docker ps --filter name=products-mysql
docker exec -i products-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE shop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shop;
SHOW DATABASES;
CREATE TABLE products1 (
    name  VARCHAR(100) NOT NULL,
    price INT NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE products2 (
    name  VARCHAR(100) NOT NULL,
    price INT NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
SHOW TABLES;
INSERT INTO products1 (name, price) VALUES
  ('Дыни', 800),
  ('Клубника', 150),
  ('Яблоки', 120),
  ('Лимоны', 200);
INSERT INTO products2 (name, price) VALUES
  ('Дыни', 800),
  ('Клубника', 150),
  ('Каштаны', 200),
  ('Хурма', 350);
SELECT * FROM products1;
SELECT * FROM products2;
SELECT * FROM products1 WHERE price > 150;
SELECT name FROM products1;
SELECT name FROM products1
UNION
SELECT name FROM products2;
SELECT name, price FROM products1
EXCEPT
SELECT name, price FROM products2;
SELECT name, price FROM products1
INTERSECT
SELECT name, price FROM products2;
SQL
docker exec products-mysql mysqldump -uroot -p123 --databases shop --skip-lock-tables > dump.sql
docker rm -f products-mysql
docker volume rm mysql_data || true
