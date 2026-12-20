#!/usr/bin/env bash
set -e
docker rm -f norm5-mysql 2>/dev/null || true
docker volume rm norm5_data 2>/dev/null || true
docker run --name norm5-mysql -e MYSQL_ROOT_PASSWORD=123 -e LANG=C.UTF-8 -v norm5_data:/var/lib/mysql -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf -d mysql:8.0
for i in $(seq 1 60); do docker exec norm5-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec norm5-mysql sh -c ': > /var/lib/mysql/general.log'
docker exec -i norm5-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE norm5_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE norm5_db;
CREATE TABLE orders_unnormalized (
  order_id INT,
  order_date DATE,
  client_id INT,
  client_name VARCHAR(100),
  product_id INT,
  product_name VARCHAR(100),
  price DECIMAL(10,2),
  category_id INT,
  category_name VARCHAR(100),
  quantity INT
);
INSERT INTO orders_unnormalized VALUES
(9001,'2026-05-01',501,'ООО Ромашка',101,'Дыни',800,10,'Фрукты',10),
(9001,'2026-05-01',501,'ООО Ромашка',102,'Клубника',150,10,'Фрукты',5),
(9002,'2026-05-02',502,'ИП Иванов',103,'Яблоки',120,10,'Фрукты',20),
(9003,'2026-05-03',503,'ООО Лето',104,'Лимоны',200,11,'Цитрусы',7);
SELECT * FROM orders_unnormalized;
-- 3NF (orders by order_id, products classified by category)
CREATE TABLE clients (
  client_id INT PRIMARY KEY,
  client_name VARCHAR(100) NOT NULL
);
CREATE TABLE categories (
  category_id INT PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  category_id INT NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  order_date DATE NOT NULL,
  client_id INT NOT NULL,
  FOREIGN KEY (client_id) REFERENCES clients(client_id)
);
CREATE TABLE order_items (
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  PRIMARY KEY(order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO clients SELECT DISTINCT client_id, client_name FROM orders_unnormalized;
INSERT INTO categories SELECT DISTINCT category_id, category_name FROM orders_unnormalized;
INSERT INTO products SELECT DISTINCT product_id, product_name, price, category_id FROM orders_unnormalized;
INSERT INTO orders SELECT DISTINCT order_id, order_date, client_id FROM orders_unnormalized;
INSERT INTO order_items SELECT order_id, product_id, quantity FROM orders_unnormalized;
SELECT * FROM clients; 
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT SUM(price*quantity) AS bad_total FROM orders_unnormalized;
SELECT SUM(p.price*oi.quantity) AS norm_total FROM order_items oi JOIN products p ON p.product_id=oi.product_id;
SQL
docker exec norm5-mysql mysqldump -uroot -p123 --databases norm5_db --skip-lock-tables > dump.sql
docker exec norm5-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f norm5-mysql; docker volume rm norm5_data || true
