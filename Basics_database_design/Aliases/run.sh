#!/usr/bin/env bash
set -e
docker rm -f mysql_alias 2>/dev/null || true
docker volume rm mysql_alias_data 2>/dev/null || true
docker run --name mysql_alias \
  -e MYSQL_ROOT_PASSWORD=123 \
  -e LANG=C.UTF-8 \
  -e MYSQL_INITDB_SKIP_TZINFO=1 \
  -v mysql_alias_data:/var/lib/mysql \
  -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf \
  -d mysql:8.0
for i in $(seq 1 60); do docker exec mysql_alias mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec -u mysql mysql_alias sh -c ': > /var/lib/mysql/general.log'
docker exec -i mysql_alias mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE alias_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE alias_db;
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
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100),
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(id)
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
INSERT INTO employees (name, position, manager_id) VALUES
  ('Анна Петрова',   'Генеральный директор', NULL),
  ('Игорь Смирнов',  'Финансовый директор',  1),
  ('Елена Кузнецова','Технический директор', 1),
  ('Дмитрий Орлов',  'Ведущий разработчик',  3),
  ('Ольга Зайцева',  'Разработчик',          3),
  ('Сергей Волков',  'Бухгалтер',            2);
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM employees;
-- table aliases
SELECT c.name, o.order_date, o.amount
FROM customers c
JOIN orders o ON c.id = o.customer_id;
-- self join with aliases
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id;
-- column aliases
SELECT c.name AS customer_name, SUM(o.amount) AS total_amount
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
ORDER BY total_amount DESC;
-- derived table alias
SELECT t.customer_id, t.total
FROM (SELECT customer_id, SUM(amount) AS total FROM orders GROUP BY customer_id) AS t
WHERE t.total > 1000;
SQL
docker exec mysql_alias mysqldump -uroot -p123 --databases alias_db --skip-lock-tables > dump.sql
docker exec mysql_alias tail -n 30 /var/lib/mysql/general.log > general_tail.log || true
docker rm -f mysql_alias
docker volume rm mysql_alias_data || true
