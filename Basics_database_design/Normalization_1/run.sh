#!/usr/bin/env bash
set -e
docker rm -f norm1-mysql 2>/dev/null || true
docker volume rm norm1_data 2>/dev/null || true
docker run --name norm1-mysql \
  -e MYSQL_ROOT_PASSWORD=123 \
  -e LANG=C.UTF-8 \
  -v norm1_data:/var/lib/mysql \
  -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf \
  -d mysql:8.0
for i in $(seq 1 60); do docker exec norm1-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec norm1-mysql sh -c ': > /var/lib/mysql/general.log'
docker exec -i norm1-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE normalization_task CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE normalization_task;
CREATE TABLE sales_unnormalized_2 (
    report_id     INT,
    report_date   DATE,
    customer_id   INT,
    customer_name VARCHAR(100),
    product_id    INT,
    product_name  VARCHAR(100),
    price         DECIMAL(10,2),
    quantity      INT
);
INSERT INTO sales_unnormalized_2 VALUES
(1101, '2026-03-05', 12, 'Дания',   101, 'Дыни',      800, 1100),
(1101, '2026-03-05', 12, 'Дания',   102, 'Клубника',  150,  300),
(1102, '2026-03-07', 23, 'Испания', 103, 'Яблоки',    120, 1700),
(1103, '2026-03-08', 25, 'Албания', 104, 'Лимоны',    200,  500),
(1104, '2026-03-10', 12, 'Дания',   101, 'Дыни',      800, 2500),
(1105, '2026-03-12', 25, 'Албания', 103, 'Яблоки',    120, 2000),
(1105, '2026-03-12', 25, 'Албания', 104, 'Лимоны',    200,  700);
SELECT * FROM sales_unnormalized_2;

-- anomalies demo
-- update anomaly: change customer name in one row only
UPDATE sales_unnormalized_2 SET customer_name='Дания (обновл.)' WHERE report_id=1101 AND product_id=101;
SELECT report_id, customer_name FROM sales_unnormalized_2 WHERE customer_id=12;
-- delete anomaly: delete report 1102 lose info about Spain customer/product context in this table
DELETE FROM sales_unnormalized_2 WHERE report_id=1102;
SELECT * FROM sales_unnormalized_2;
-- insert anomaly: can't add new customer without report (NULLs needed) - demonstrate attempt
INSERT INTO sales_unnormalized_2 (report_id, report_date, customer_id, customer_name, product_id, product_name, price, quantity)
VALUES (NULL,NULL,30,'Греция',NULL,NULL,NULL,NULL);
SELECT * FROM sales_unnormalized_2 WHERE customer_id=30;

-- restore bad table to original state for normalization
DROP TABLE sales_unnormalized_2;
CREATE TABLE sales_unnormalized_2 (
    report_id     INT,
    report_date   DATE,
    customer_id   INT,
    customer_name VARCHAR(100),
    product_id    INT,
    product_name  VARCHAR(100),
    price         DECIMAL(10,2),
    quantity      INT
);
INSERT INTO sales_unnormalized_2 VALUES
(1101, '2026-03-05', 12, 'Дания',   101, 'Дыни',      800, 1100),
(1101, '2026-03-05', 12, 'Дания',   102, 'Клубника',  150,  300),
(1102, '2026-03-07', 23, 'Испания', 103, 'Яблоки',    120, 1700),
(1103, '2026-03-08', 25, 'Албания', 104, 'Лимоны',    200,  500),
(1104, '2026-03-10', 12, 'Дания',   101, 'Дыни',      800, 2500),
(1105, '2026-03-12', 25, 'Албания', 103, 'Яблоки',    120, 2000),
(1105, '2026-03-12', 25, 'Албания', 104, 'Лимоны',    200,  700);

-- normalized tables
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL
);
CREATE TABLE reports (
  report_id INT PRIMARY KEY,
  report_date DATE NOT NULL,
  customer_id INT NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE report_items (
  report_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  PRIMARY KEY (report_id, product_id),
  FOREIGN KEY (report_id) REFERENCES reports(report_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_id, customer_name)
SELECT DISTINCT customer_id, customer_name FROM sales_unnormalized_2;
INSERT INTO products (product_id, product_name, price)
SELECT DISTINCT product_id, product_name, price FROM sales_unnormalized_2;
INSERT INTO reports (report_id, report_date, customer_id)
SELECT DISTINCT report_id, report_date, customer_id FROM sales_unnormalized_2;
INSERT INTO report_items (report_id, product_id, quantity)
SELECT report_id, product_id, quantity FROM sales_unnormalized_2;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM reports;
SELECT * FROM report_items;

-- checks
SELECT COUNT(*) AS bad_rows FROM sales_unnormalized_2;
SELECT COUNT(*) AS item_rows FROM report_items;
SELECT SUM(price*quantity) AS bad_total FROM sales_unnormalized_2;
SELECT SUM(p.price*ri.quantity) AS norm_total
FROM report_items ri
JOIN products p ON p.product_id=ri.product_id;
SELECT c.customer_name, SUM(p.price*ri.quantity) AS spent
FROM customers c
JOIN reports r ON r.customer_id=c.customer_id
JOIN report_items ri ON ri.report_id=r.report_id
JOIN products p ON p.product_id=ri.product_id
WHERE c.customer_id=12
GROUP BY c.customer_name;
SQL

docker exec norm1-mysql mysqldump -uroot -p123 --databases normalization_task --skip-lock-tables > dump.sql
docker exec norm1-mysql sh -c "grep -vE \"(SET |SHOW |SELECT @@|mysql\.general_log|INFORMATION_SCHEMA|performance_schema)\" /var/lib/mysql/general.log | tail -200" > my_actions.log || true
docker rm -f norm1-mysql
docker volume rm norm1_data || true
