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
CREATE DATABASE index_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE index_practice;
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
INSERT INTO customers (name, email, city) VALUES
  ('Иван Иванов', 'ivan@example.com', 'Москва'),
  ('Пётр Петров', 'petr@example.com', 'Санкт-Петербург'),
  ('Мария Сидорова', 'maria@example.com', 'Москва'),
  ('Алексей Смирнов', 'alex@example.com', 'Казань'),
  ('Ольга Кузнецова', 'olga@example.com', 'Новосибирск');
INSERT INTO orders (customer_id, order_date, amount, status) VALUES
  (1, '2026-10-01', 1500.00, 'paid'),
  (1, '2026-10-05', 2300.50, 'paid'),
  (2, '2026-10-03', 800.00, 'new'),
  (3, '2026-10-07', 4200.00, 'paid'),
  (3, '2026-10-10', 1100.00, 'cancelled'),
  (4, '2026-10-12', 950.00, 'new');
SHOW TABLES;
SELECT * FROM customers;
SELECT * FROM orders;
-- existing indexes
SHOW INDEX FROM orders;
-- EXPLAIN before index
EXPLAIN SELECT * FROM orders WHERE order_date = '2026-10-05';
-- create index
CREATE INDEX idx_orders_date ON orders(order_date);
SHOW INDEX FROM orders;
-- EXPLAIN after index
EXPLAIN SELECT * FROM orders WHERE order_date = '2026-10-05';
-- function breaks index
EXPLAIN SELECT * FROM orders WHERE YEAR(order_date) = 2026;
-- rewritten query uses index
EXPLAIN SELECT * FROM orders WHERE order_date >= '2026-01-01' AND order_date < '2027-01-01';
-- composite index
CREATE INDEX idx_orders_customer_status ON orders(customer_id, status);
EXPLAIN SELECT * FROM orders WHERE customer_id = 1 AND status = 'paid';
-- covering index example
CREATE INDEX idx_orders_cover ON orders(customer_id, status, amount);
EXPLAIN SELECT customer_id, status, amount FROM orders WHERE customer_id = 1 AND status = 'paid';
SQL
docker exec my-mysql mysqldump -uroot -p123 --databases index_practice --skip-lock-tables > dump.sql
docker exec my-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f my-mysql
docker volume rm mysql_data || true
