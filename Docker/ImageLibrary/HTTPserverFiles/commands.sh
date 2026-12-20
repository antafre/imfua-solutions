#!/usr/bin/env bash
set -e
mkdir -p /tmp/opencode/fileshare
echo "hello file" > /tmp/opencode/fileshare/hello.txt
docker rm -f fileserver 2>/dev/null || true
docker run -d --name fileserver -p 8085:80 -v /tmp/opencode/fileshare:/usr/share/nginx/html:ro nginx:alpine
sleep 2
curl -sS http://localhost:8085/hello.txt
docker logs --tail 5 fileserver
docker stop fileserver && docker rm fileserver
