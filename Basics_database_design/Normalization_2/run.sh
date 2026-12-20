#!/usr/bin/env bash
set -e
docker rm -f norm2-mysql 2>/dev/null || true
docker volume rm norm2_data 2>/dev/null || true
docker run --name norm2-mysql -e MYSQL_ROOT_PASSWORD=123 -e LANG=C.UTF-8 -v norm2_data:/var/lib/mysql -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf -d mysql:8.0
for i in $(seq 1 60); do docker exec norm2-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec norm2-mysql sh -c ': > /var/lib/mysql/general.log'
docker exec -i norm2-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE sales_norm CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sales_norm;
CREATE TABLE sales_unnormalized (
    sale_id       INT,
    sale_date     DATE,
    client_id     INT,
    client_name   VARCHAR(100),
    client_city   VARCHAR(100),
    product_id    INT,
    product_name  VARCHAR(100),
    unit_price    DECIMAL(10,2),
    quantity      INT
);
INSERT INTO sales_unnormalized VALUES
(5001, '2026-11-01', 101, 'Иванов Иван',     'Москва',           201, 'Монитор',    15000.00, 2),
(5001, '2026-11-01', 101, 'Иванов Иван',     'Москва',           202, 'Клавиатура',  2000.00, 1),
(5002, '2026-11-02', 102, 'Петрова Мария',   'Санкт-Петербург', 203, 'Мышь',        1000.00, 3),
(5002, '2026-11-02', 102, 'Петрова Мария',   'Санкт-Петербург', 204, 'Наушники',    3500.00, 1),
(5003, '2026-11-03', 101, 'Иванов Иван',     'Москва',           205, 'Колонки',     2500.00, 2),
(5004, '2026-11-04', 103, 'Сидоров Алексей', 'Казань',           202, 'Клавиатура',  2000.00, 5),
(5004, '2026-11-04', 103, 'Сидоров Алексей', 'Казань',           203, 'Мышь',        1000.00, 2),
(5005, '2026-11-05', 102, 'Петрова Мария',   'Санкт-Петербург', 201, 'Монитор',    15000.00, 1),
(5006, '2026-11-06', 103, 'Сидоров Алексей', 'Казань',           204, 'Наушники',    3500.00, 2),
(5006, '2026-11-06', 103, 'Сидоров Алексей', 'Казань',           205, 'Колонки',     2500.00, 1);
SELECT * FROM sales_unnormalized;
-- anomalies
UPDATE sales_unnormalized SET client_city='Москва (новый адрес)' WHERE sale_id=5001 AND product_id=201;
SELECT sale_id, client_name, client_city FROM sales_unnormalized WHERE client_id=101;
DELETE FROM sales_unnormalized WHERE client_id=103;
SELECT DISTINCT client_id, client_name FROM sales_unnormalized;
-- restore
DROP TABLE sales_unnormalized;
CREATE TABLE sales_unnormalized (
    sale_id       INT,
    sale_date     DATE,
    client_id     INT,
    client_name   VARCHAR(100),
    client_city   VARCHAR(100),
    product_id    INT,
    product_name  VARCHAR(100),
    unit_price    DECIMAL(10,2),
    quantity      INT
);
INSERT INTO sales_unnormalized VALUES
(5001, '2026-11-01', 101, 'Иванов Иван',     'Москва',           201, 'Монитор',    15000.00, 2),
(5001, '2026-11-01', 101, 'Иванов Иван',     'Москва',           202, 'Клавиатура',  2000.00, 1),
(5002, '2026-11-02', 102, 'Петрова Мария',   'Санкт-Петербург', 203, 'Мышь',        1000.00, 3),
(5002, '2026-11-02', 102, 'Петрова Мария',   'Санкт-Петербург', 204, 'Наушники',    3500.00, 1),
(5003, '2026-11-03', 101, 'Иванов Иван',     'Москва',           205, 'Колонки',     2500.00, 2),
(5004, '2026-11-04', 103, 'Сидоров Алексей', 'Казань',           202, 'Клавиатура',  2000.00, 5),
(5004, '2026-11-04', 103, 'Сидоров Алексей', 'Казань',           203, 'Мышь',        1000.00, 2),
(5005, '2026-11-05', 102, 'Петрова Мария',   'Санкт-Петербург', 201, 'Монитор',    15000.00, 1),
(5006, '2026-11-06', 103, 'Сидоров Алексей', 'Казань',           204, 'Наушники',    3500.00, 2),
(5006, '2026-11-06', 103, 'Сидоров Алексей', 'Казань',           205, 'Колонки',     2500.00, 1);
SQL
docker exec norm2-mysql mysqldump -uroot -p123 --databases sales_norm --skip-lock-tables > dump_before.sql
docker exec -i norm2-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
USE sales_norm;
CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  client_name VARCHAR(100) NOT NULL,
  client_city VARCHAR(100) NOT NULL
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL
);
CREATE TABLE sales (
  sale_id INT PRIMARY KEY,
  sale_date DATE NOT NULL,
  client_id INT NOT NULL,
  FOREIGN KEY (client_id) REFERENCES clients(client_id)
);
CREATE TABLE sale_items (
  sale_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  PRIMARY KEY (sale_id, product_id),
  FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO clients SELECT DISTINCT client_id, client_name, client_city FROM sales_unnormalized;
INSERT INTO products SELECT DISTINCT product_id, product_name, unit_price FROM sales_unnormalized;
INSERT INTO sales SELECT DISTINCT sale_id, sale_date, client_id FROM sales_unnormalized;
INSERT INTO sale_items SELECT sale_id, product_id, quantity FROM sales_unnormalized;
SELECT * FROM clients;
SELECT * FROM products;
SELECT * FROM sales;
SELECT * FROM sale_items;
SELECT SUM(unit_price*quantity) AS bad_total FROM sales_unnormalized;
SELECT SUM(p.unit_price*si.quantity) AS norm_total FROM sale_items si JOIN products p ON p.product_id=si.product_id;
SELECT COUNT(*) AS bad_rows FROM sales_unnormalized;
SELECT COUNT(*) AS norm_rows FROM sale_items;
SQL
docker exec norm2-mysql mysqldump -uroot -p123 --databases sales_norm --skip-lock-tables > dump_after.sql
docker exec norm2-mysql sh -c "grep -vE \"(SET |SHOW |SELECT @@|mysql\.general_log|INFORMATION_SCHEMA|performance_schema)\" /var/lib/mysql/general.log | tail -200" > my_actions.log || true
docker rm -f norm2-mysql
docker volume rm norm2_data || true
