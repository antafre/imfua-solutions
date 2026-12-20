#!/usr/bin/env bash
set -e
docker rm -f norm3-mysql 2>/dev/null || true
docker volume rm norm3_data 2>/dev/null || true
docker run --name norm3-mysql -e MYSQL_ROOT_PASSWORD=123 -e LANG=C.UTF-8 -v norm3_data:/var/lib/mysql -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf -d mysql:8.0
for i in $(seq 1 60); do docker exec norm3-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker exec norm3-mysql sh -c ': > /var/lib/mysql/general.log'
docker exec -i norm3-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE norm3_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE norm3_db;
-- Unnormalized table (contains repeating/partial/transitive dependencies)
CREATE TABLE sales_unnormalized (
  employee_id INT,
  employee_name VARCHAR(100),
  sale_month VARCHAR(20),
  sales_amount DECIMAL(10,2),
  department_id INT,
  department_name VARCHAR(100)
);
INSERT INTO sales_unnormalized VALUES
(1,'Иванов Иван','2026-01',100000,10,'Отдел реализации'),
(1,'Иванов Иван','2026-02',120000,10,'Отдел реализации'),
(2,'Петров Петр','2026-01',90000,20,'Отдел развития'),
(2,'Петров Петр','2026-02',95000,20,'Отдел развития'),
(3,'Сидорова Анна','2026-01',110000,30,'Отдел экспорта'),
(3,'Сидорова Анна','2026-02',115000,30,'Отдел экспорта');
SELECT * FROM sales_unnormalized;
-- 3NF: departments, employees, sales
CREATE TABLE departments (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL
);
CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  employee_name VARCHAR(100) NOT NULL,
  department_id INT NOT NULL,
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE sales (
  employee_id INT NOT NULL,
  sale_month VARCHAR(20) NOT NULL,
  sales_amount DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (employee_id, sale_month),
  FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
INSERT INTO departments SELECT DISTINCT department_id, department_name FROM sales_unnormalized;
INSERT INTO employees SELECT DISTINCT employee_id, employee_name, department_id FROM sales_unnormalized;
INSERT INTO sales SELECT employee_id, sale_month, sales_amount FROM sales_unnormalized;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM sales;
SELECT SUM(sales_amount) AS bad_total FROM sales_unnormalized;
SELECT SUM(sales_amount) AS norm_total FROM sales;
SQL
docker exec norm3-mysql mysqldump -uroot -p123 --databases norm3_db --skip-lock-tables > dump.sql
docker exec norm3-mysql sh -c "tail -120 /var/lib/mysql/general.log" > my_actions.log || true
docker rm -f norm3-mysql
docker volume rm norm3_data || true
