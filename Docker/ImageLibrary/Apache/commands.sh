#!/usr/bin/env bash
set -e
docker rm -f my-apache 2>/dev/null || true
docker run -d --name my-apache -p 8083:80 httpd:2.4-alpine
sleep 2
docker ps --filter name=my-apache
curl -sS http://localhost:8083/ | head -10
docker logs --tail 10 my-apache
docker exec my-apache httpd -v | head -2
docker stop my-apache && docker rm my-apache
