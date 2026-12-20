#!/usr/bin/env bash
set -e
docker rm -f redis-lab 2>/dev/null || true
docker run -d --name redis-lab redis:7-alpine
sleep 2
docker ps --filter name=redis-lab
docker exec redis-lab redis-cli ping
docker exec redis-lab redis-cli set hello world
docker exec redis-lab redis-cli get hello
docker logs --tail 10 redis-lab
docker stop redis-lab && docker rm redis-lab
