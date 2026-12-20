#!/usr/bin/env bash
set -e
docker rm -f squid-proxy 2>/dev/null || true
docker run -d --name squid-proxy -p 3128:3128 ubuntu/squid:latest
sleep 5
docker ps --filter name=squid-proxy
# check proxy works
curl -sS -I -x http://localhost:3128 http://example.com | head -10
docker logs --tail 15 squid-proxy
docker stop squid-proxy && docker rm squid-proxy
