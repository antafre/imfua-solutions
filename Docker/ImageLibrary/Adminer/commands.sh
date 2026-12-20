#!/usr/bin/env bash
set -e
docker rm -f adminer-lab mysql-for-adminer 2>/dev/null || true
docker network rm adminer-net 2>/dev/null || true
docker network create adminer-net
docker run -d --name mysql-for-adminer --network adminer-net -e MYSQL_ROOT_PASSWORD=123 -e MYSQL_DATABASE=appdb mysql:8.0
docker run -d --name adminer-lab --network adminer-net -p 8084:8080 adminer:latest
for i in $(seq 1 60); do docker exec mysql-for-adminer mysql -uroot -p123 -e "SELECT 1" >/dev/null 2>&1 && break; sleep 2; done
sleep 2
docker ps --filter name=adminer-lab --filter name=mysql-for-adminer
curl -sS -I http://localhost:8084/ | head -10
docker logs --tail 10 adminer-lab || true
docker rm -f adminer-lab mysql-for-adminer
docker network rm adminer-net
