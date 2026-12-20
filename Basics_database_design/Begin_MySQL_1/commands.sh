#!/usr/bin/env bash
set -e
# Begin_MySQL_1 per imfua instructions
docker rm -f my-mysql 2>/dev/null || true
docker volume rm mysql_data 2>/dev/null || true
docker run --name my-mysql \
  -e MYSQL_ROOT_PASSWORD=123 \
  -e LANG=C.UTF-8 \
  -v mysql_data:/var/lib/mysql \
  -v "$(pwd)/my.cnf":/etc/mysql/conf.d/my.cnf \
  -d mysql:8.0
echo "WAITING_FOR_MYSQL..."
for i in $(seq 1 40); do
  if docker exec my-mysql mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1; then echo "MYSQL_READY"; break; fi
  sleep 2
done
docker ps --filter name=my-mysql
docker exec my-mysql mysql -uroot -p123 --default-character-set=utf8mb4 -e "SHOW DATABASES;"
# create practice DB and table as per guide
docker exec -i my-mysql mysql -uroot -p123 --default-character-set=utf8mb4 <<'SQL'
CREATE DATABASE IF NOT EXISTS sql_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sql_practice;
CREATE TABLE IF NOT EXISTS customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
SHOW TABLES;
DESCRIBE customers;
INSERT INTO customers (name,email,city) VALUES ('Ivan Ivanov','ivan@example.com','Moscow'),('Petr Petrov','petr@example.com','SPb');
SELECT * FROM customers;
SQL
# dump
docker exec my-mysql mysqldump -uroot -p123 --databases sql_practice > dump.sql
ls -la dump.sql
# show log
docker exec my-mysql tail -n 30 /var/lib/mysql/general.log || true
docker rm -f my-mysql
docker volume rm mysql_data || true
