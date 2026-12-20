#!/usr/bin/env bash
set -e
# Nginx (ImageLibrary) - per https://github.com/rurewa/imfua/blob/main/content/Docker/ImageLibrary/Nginx.md
docker version
docker ps -a
docker stop $(docker ps -q) 2>/dev/null || true
docker container prune -f
docker ps -a
docker images
docker search nginx --limit 5 || true
docker run -d --name my-nginx -p 8081:80 nginx
docker images | head
docker ps -a
curl -sS http://localhost:8081/ | head -20
docker inspect nginx --format '{{.RepoTags}} {{.Id}}' || true
docker logs my-nginx | tail -20
docker stats --no-stream my-nginx || true
docker stop my-nginx
docker start my-nginx
docker restart my-nginx
docker exec my-nginx uname -a
docker exec my-nginx cat /etc/os-release | head -10
docker stop my-nginx
docker rm my-nginx
docker run -d --name nginx-my -p 8082:80 nginx
docker ps -a
curl -sS http://localhost:8082/ | head -5
docker stop nginx-my && docker rm nginx-my
docker image rm nginx || true
