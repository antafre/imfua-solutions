#!/usr/bin/env bash
set -e
docker rm -f mysql-lab 2>/dev/null || true
docker run --name mysql-lab -e MYSQL_ROOT_PASSWORD=123 -e MYSQL_DATABASE=testdb -d mysql:8.0
for i in $(seq 1 60); do docker exec mysql-lab mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
docker ps --filter name=mysql-lab
docker exec mysql-lab mysql -uroot -p123 -e "SHOW DATABASES; USE testdb; CREATE TABLE t(id int primary key, name varchar(20)); INSERT INTO t VALUES(1,'ok'); SELECT * FROM t;"
docker logs --tail 10 mysql-lab
docker stop mysql-lab && docker rm mysql-lab
