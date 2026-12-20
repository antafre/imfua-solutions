#!/usr/bin/env bash
set -e
docker rm -f norm4-mysql 2>/dev/null || true
docker volume rm norm4_data 2>/dev/null || true
docker run --name norm4-mysql -e MYSQL_ROOT_PASSWORD=123 -e LANG=C.UTF-8 -v norm4_data:/var/lib/mysql -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf -d mysql:8.0
for i in $(seq 1 60); do docker exec norm4-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec norm4-mysql sh -c ': > /var/lib/mysql/general.log'
docker exec -i norm4-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE norm4_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE norm4_db;
-- Unnormalized (one order = one representative)
CREATE TABLE orders_unnormalized (
  order_id INT,
  order_date DATE,
  client_id INT,
  product_id INT,
  product_name VARCHAR(100),
  price DECIMAL(10,2),
  rep_id INT,
  rep_name VARCHAR(100),
  quantity INT
);
INSERT INTO orders_unnormalized VALUES
(9001,'2026-05-01',501,101,'Дыни',800,1,'Петров',10),
(9001,'2026-05-01',501,102,'Клубника',150,1,'Петров',5),
(9002,'2026-05-02',502,103,'Яблоки',120,2,'Смирнова',20),
(9003,'2026-05-03',503,104,'Лимоны',200,1,'Петров',7);
SELECT * FROM orders_unnormalized;
-- 3NF
CREATE TABLE representatives (
  rep_id INT PRIMARY KEY,
  rep_name VARCHAR(100) NOT NULL
);
CREATE TABLE clients (
  client_id INT PRIMARY KEY
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL
);
CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  order_date DATE NOT NULL,
  client_id INT NOT NULL,
  rep_id INT NOT NULL,
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (rep_id) REFERENCES representatives(rep_id)
);
CREATE TABLE order_items (
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  PRIMARY KEY(order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO representatives SELECT DISTINCT rep_id, rep_name FROM orders_unnormalized;
INSERT INTO clients SELECT DISTINCT client_id FROM orders_unnormalized;
INSERT INTO products SELECT DISTINCT product_id, product_name, price FROM orders_unnormalized;
INSERT INTO orders SELECT DISTINCT order_id, order_date, client_id, rep_id FROM orders_unnormalized;
INSERT INTO order_items SELECT order_id, product_id, quantity FROM orders_unnormalized;
SELECT * FROM representatives;
SELECT * FROM clients;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT SUM(price*quantity) AS bad_total FROM orders_unnormalized;
SELECT SUM(p.price*oi.quantity) AS norm_total FROM order_items oi JOIN products p ON p.product_id=oi.product_id;
SQL
docker exec norm4-mysql mysqldump -uroot -p123 --databases norm4_db --skip-lock-tables > dump.sql
docker exec norm4-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f norm4-mysql; docker volume rm norm4_data || true
