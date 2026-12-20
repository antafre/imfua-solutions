#!/usr/bin/env bash
set -e
docker rm -f alt-lab 2>/dev/null || true
docker run --name alt-lab -itd alt:p11 /bin/bash
sleep 3
docker ps --filter name=alt-lab
docker exec alt-lab uname -a
docker exec alt-lab cat /etc/os-release | head -12
docker exec alt-lab bash -lc "ls /bin | head -10"
docker stop alt-lab && docker rm alt-lab
