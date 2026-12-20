#!/usr/bin/env bash
set -e
docker rm -f welcome-to-docker 2>/dev/null || true
docker run -d -p 8088:80 --name welcome-to-docker docker/welcome-to-docker
sleep 2
docker ps --filter name=welcome-to-docker
curl -sS http://localhost:8088/ | head -20
docker exec welcome-to-docker uname -a || true
docker exec welcome-to-docker cat /etc/os-release | head -10 || true
docker logs welcome-to-docker | tail -20 || true
docker stop welcome-to-docker
docker rm welcome-to-docker
