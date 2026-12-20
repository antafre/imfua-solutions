#!/usr/bin/env bash
set -e
docker rm -f my-mysql 2>/dev/null || true
docker volume rm mysql_data 2>/dev/null || true
docker run --name my-mysql \
  -e MYSQL_ROOT_PASSWORD=123 \
  -e LANG=C.UTF-8 \
  -v mysql_data:/var/lib/mysql \
  -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf \
  -d mysql:8.0
for i in $(seq 1 60); do docker exec my-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec my-mysql sh -c ': > /var/lib/mysql/general.log'
docker exec -i my-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE sales CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sales;
CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
INSERT INTO customers (customer_id, customer_name) VALUES
  (12, 'Дания'),
  (23, 'Испания'),
  (25, 'Албания');

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price        INT NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
INSERT INTO products (product_id, product_name, price) VALUES
  (101, 'Дыня',     800),
  (102, 'Клубника', 150),
  (103, 'Яблоко',   120),
  (104, 'Лимон',    200);

CREATE TABLE reports (
    report_id   INT PRIMARY KEY,
    report_date DATE NOT NULL,
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
INSERT INTO reports (report_id, report_date, customer_id) VALUES
  (1101, '2026-03-05', 12),
  (1102, '2026-03-07', 23),
  (1103, '2026-03-08', 25),
  (1104, '2026-03-10', 12),
  (1105, '2026-03-12', 25);

CREATE TABLE report_items (
    report_id  INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT NOT NULL,
    PRIMARY KEY (report_id, product_id),
    FOREIGN KEY (report_id)  REFERENCES reports(report_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
INSERT INTO report_items (report_id, product_id, quantity) VALUES
  (1101, 101, 1100),
  (1101, 102,  300),
  (1102, 103, 1700),
  (1103, 104,  500),
  (1104, 101, 2500),
  (1105, 103, 2000),
  (1105, 104,  700);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM reports;
SELECT * FROM report_items;
SELECT r.report_id, r.report_date, c.customer_name, p.product_name, p.price, ri.quantity,
       (p.price * ri.quantity) AS total
FROM report_items ri
JOIN reports r ON r.report_id=ri.report_id
JOIN customers c ON c.customer_id=r.customer_id
JOIN products p ON p.product_id=ri.product_id
ORDER BY r.report_id, p.product_id;
SQL
docker exec my-mysql mysqldump -uroot -p123 --databases sales --skip-lock-tables > dump.sql
docker exec my-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f my-mysql
docker volume rm mysql_data || true
