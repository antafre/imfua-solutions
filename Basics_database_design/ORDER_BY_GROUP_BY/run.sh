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
CREATE DATABASE sort_group_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sort_group_practice;
CREATE TABLE sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    sale_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    region VARCHAR(50) NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT INTO sales (customer_id, product_id, sale_date, amount, region) VALUES
(1, 101, '2026-01-05', 1500.00, 'Москва'),
(2, 102, '2026-01-06', 800.00,  'СПб'),
(1, 103, '2026-01-07', 2300.00, 'Москва'),
(3, 101, '2026-01-08', 450.00,  'Казань'),
(2, 104, '2026-01-09', 1200.00, 'СПб'),
(1, 102, '2026-01-10', 990.00,  'Москва'),
(4, 105, '2026-01-11', 3000.00, 'Новосибирск'),
(3, 103, '2026-01-12', 750.00,  'Казань'),
(2, 101, '2026-01-13', 1800.00, 'СПб'),
(4, 104, '2026-01-14', 2100.00, 'Новосибирск'),
(1, 105, '2026-01-15', 600.00,  'Москва'),
(3, 102, '2026-01-16', 1350.00, 'Казань');
SELECT * FROM sales;

-- ORDER BY without index
EXPLAIN SELECT * FROM sales ORDER BY sale_date;
EXPLAIN ANALYZE SELECT * FROM sales ORDER BY sale_date\G

-- add index matching ORDER BY
CREATE INDEX idx_sales_date ON sales(sale_date);
EXPLAIN SELECT * FROM sales ORDER BY sale_date;
EXPLAIN ANALYZE SELECT * FROM sales ORDER BY sale_date\G

-- direction/mixed sort
EXPLAIN SELECT * FROM sales ORDER BY customer_id ASC, sale_date DESC;
CREATE INDEX idx_sales_cust_date ON sales(customer_id, sale_date);
EXPLAIN SELECT * FROM sales ORDER BY customer_id ASC, sale_date DESC;
EXPLAIN SELECT * FROM sales ORDER BY customer_id DESC, sale_date DESC;

-- GROUP BY without suitable index (use new table view)
EXPLAIN SELECT customer_id, SUM(amount) FROM sales GROUP BY customer_id;
CREATE INDEX idx_sales_customer ON sales(customer_id);
EXPLAIN SELECT customer_id, SUM(amount) FROM sales GROUP BY customer_id;
EXPLAIN SELECT customer_id, MAX(amount) FROM sales GROUP BY customer_id;

-- covering/grouping
CREATE INDEX idx_sales_cover_group ON sales(customer_id, amount);
EXPLAIN SELECT customer_id, SUM(amount) FROM sales GROUP BY customer_id;
SQL
docker exec my-mysql mysqldump -uroot -p123 --databases sort_group_practice --skip-lock-tables > dump.sql
docker exec my-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f my-mysql
docker volume rm mysql_data || true
