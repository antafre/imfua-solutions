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
for i in $(seq 1 40); do
  if docker exec my-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1; then echo "MYSQL_READY"; break; fi
  sleep 2
done
docker exec -i my-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
SET GLOBAL general_log = 'ON';
SET GLOBAL log_output = 'TABLE';
SHOW VARIABLES LIKE 'general_log%';
SHOW VARIABLES LIKE 'log_output';
CREATE DATABASE sql_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sql_practice;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'new',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE orders;
INSERT INTO customers (name, email, city) VALUES
  ('Ivan Ivanov', 'ivan@example.com', 'Moscow'),
  ('Petr Petrov', 'petr@example.com', 'SPb'),
  ('Maria Sidorova', 'maria@example.com', 'Moscow');
INSERT INTO orders (customer_id, order_date, amount, status) VALUES
  (1,'2026-01-10',1500.00,'new'),
  (1,'2026-01-15',2500.50,'paid'),
  (2,'2026-02-01',999.99,'new');
SELECT * FROM customers;
SELECT * FROM orders;
SELECT c.name, o.amount, o.status FROM customers c JOIN orders o ON c.id=o.customer_id;
CREATE OR REPLACE VIEW my_actions AS
SELECT event_time,
       command_type,
       CONVERT(argument USING utf8mb4) AS argument
FROM mysql.general_log
WHERE user_host LIKE '%root%'
  AND command_type = 'Query'
  AND argument NOT LIKE 'SET %'
  AND argument NOT LIKE 'SHOW %'
  AND argument NOT LIKE 'SELECT @@%'
  AND argument NOT LIKE 'SELECT DATABASE()%'
  AND argument NOT LIKE 'SELECT * FROM my_actions%'
  AND argument NOT LIKE 'TRUNCATE TABLE mysql.general_log%'
  AND argument NOT LIKE 'CREATE OR REPLACE VIEW my_actions%';
SELECT * FROM my_actions ORDER BY event_time DESC LIMIT 30;
SQL
# export actions log
docker exec -i my-mysql mysql -uroot -p123 --default-character-set=utf8mb4 -N -e "USE sql_practice; SELECT event_time, command_type, CONVERT(argument USING utf8mb4) FROM mysql.general_log WHERE user_host LIKE '%root%' AND command_type='Query' ORDER BY event_time;" > my_actions_export.log || true
docker exec my-mysql mysqldump -uroot -p123 --databases sql_practice > dump.sql
docker rm -f my-mysql
docker volume rm mysql_data || true
