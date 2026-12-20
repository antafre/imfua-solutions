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
CREATE DATABASE join_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE join_practice;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    city VARCHAR(100)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'new'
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
(2, '2026-10-03',  800.00, 'new'),
(3, '2026-10-07', 4200.00, 'paid'),
(3, '2026-10-10', 1100.00, 'cancelled'),
(4, '2026-10-12',  950.00, 'new'),
(5, '2026-10-15', 3000.00, 'paid');

-- JOIN without index on join column
EXPLAIN SELECT c.name, o.order_date, o.amount
FROM customers c
JOIN orders o ON o.customer_id = c.id
WHERE c.city = 'Москва';

-- add index
CREATE INDEX idx_orders_customer ON orders(customer_id);
EXPLAIN SELECT c.name, o.order_date, o.amount
FROM customers c
JOIN orders o ON o.customer_id = c.id
WHERE c.city = 'Москва';

-- FK creates index automatically (demo)
CREATE TABLE orders_fk (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
SHOW INDEX FROM orders_fk;

-- composite index for JOIN+WHERE
CREATE INDEX idx_orders_customer_status ON orders(customer_id, status);
EXPLAIN SELECT c.name, o.order_date, o.amount
FROM customers c
JOIN orders o ON o.customer_id = c.id
WHERE c.city = 'Москва' AND o.status = 'paid';

-- LEFT JOIN
EXPLAIN SELECT c.name, o.order_date, o.amount
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
WHERE c.city = 'Москва';
SQL
docker exec my-mysql mysqldump -uroot -p123 --databases join_practice --skip-lock-tables > dump.sql
docker exec my-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f my-mysql
docker volume rm mysql_data || true
