#!/usr/bin/env bash
set -e
docker rm -f portainer 2>/dev/null || true
docker volume rm portainer_data 2>/dev/null || true
docker run -d -p 9000:9000 --name portainer --restart=always -v /var/run/docker.sock:/var/run/docker.sock -v portainer_data:/data portainer/portainer-ce:latest
sleep 5
docker ps --filter name=portainer
curl -sS -I http://localhost:9000/ | head -10
docker logs --tail 10 portainer
docker stop portainer && docker rm portainer
docker volume rm portainer_data || true
