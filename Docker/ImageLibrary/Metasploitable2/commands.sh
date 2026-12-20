#!/usr/bin/env bash
set -e
docker rm -f metasploitable2 2>/dev/null || true
# image is old; run non-interactively and capture service startup + basic info
docker run -d --name metasploitable2 tleemcjr/metasploitable2:latest sh -c "/bin/services.sh && sleep infinity" || true
sleep 10
docker ps -a --filter name=metasploitable2
docker logs --tail 40 metasploitable2 || true
docker exec metasploitable2 uname -a || true
docker exec metasploitable2 ls / | head -10 || true
docker stop metasploitable2 || true
docker rm metasploitable2 || true
