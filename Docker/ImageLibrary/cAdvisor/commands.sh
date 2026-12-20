#!/usr/bin/env bash
set -e
docker rm -f cadvisor 2>/dev/null || true
docker run -d --name cadvisor -p 8086:8080 -v /:/rootfs:ro -v /var/run:/var/run:ro -v /sys:/sys:ro -v /var/lib/docker/:/var/lib/docker:ro gcr.io/cadvisor/cadvisor:latest || \
docker run -d --name cadvisor -p 8086:8080 gcr.io/google-containers/cadvisor:latest || true
sleep 5
docker ps --filter name=cadvisor || true
curl -sS -I http://localhost:8086/ | head -10 || true
docker logs --tail 10 cadvisor || true
docker rm -f cadvisor || true
