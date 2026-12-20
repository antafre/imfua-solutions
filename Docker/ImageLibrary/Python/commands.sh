#!/usr/bin/env bash
set -e
docker rm -f python-test 2>/dev/null || true
docker run --rm python:3.12-alpine python -c "print('Hello from Python in Docker')"
docker run --name python-test -d python:3.12-alpine sleep 300
docker exec python-test python --version
docker exec python-test python -c "import platform; print(platform.platform())"
docker stop python-test && docker rm python-test
