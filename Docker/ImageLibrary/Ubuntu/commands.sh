#!/usr/bin/env bash
set -e
docker rm -f ubuntu-test 2>/dev/null || true
docker run --name ubuntu-test -itd ubuntu:latest bash
docker ps --filter name=ubuntu-test
docker exec ubuntu-test uname -a
docker exec ubuntu-test cat /etc/os-release | head -8
docker exec ubuntu-test bash -lc "apt-get update >/tmp/u.log && apt-get install -y curl >/tmp/i.log && curl --version | head -2"
docker logs --tail 5 ubuntu-test || true
docker stop ubuntu-test && docker rm ubuntu-test
