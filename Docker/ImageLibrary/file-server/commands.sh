#!/usr/bin/env bash
set -e
mkdir -p /tmp/opencode/upload
docker rm -f file-server 2>/dev/null || true
# simple static file server using nginx (acts as file exchange/download point)
docker run -d --name file-server -p 8087:80 -v /tmp/opencode/upload:/usr/share/nginx/html:rw nginx:alpine
sleep 2
echo "upload-test" > /tmp/opencode/upload/test.txt
curl -sS http://localhost:8087/test.txt
docker logs --tail 5 file-server
docker stop file-server && docker rm file-server
