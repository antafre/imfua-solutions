#!/usr/bin/env bash
set -e
docker rm -f pg-lab 2>/dev/null || true
docker run --name pg-lab -e POSTGRES_PASSWORD=123 -e POSTGRES_DB=testdb -d postgres:16-alpine
for i in $(seq 1 40); do docker exec pg-lab pg_isready -U postgres >/dev/null 2>&1 && break; sleep 2; done
docker ps --filter name=pg-lab
docker exec pg-lab psql -U postgres -d testdb -c "CREATE TABLE t(id serial primary key, name text); INSERT INTO t(name) VALUES ('ok'); SELECT * FROM t;"
docker logs --tail 10 pg-lab
docker stop pg-lab && docker rm pg-lab
