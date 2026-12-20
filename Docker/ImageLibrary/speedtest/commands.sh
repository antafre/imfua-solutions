#!/usr/bin/env bash
set -e
# run speedtest-cli in container (network dependent; log result)
docker run --rm --name speedtest-lab python:3.12-alpine sh -lc "pip install -q speedtest-cli && speedtest-cli --secure --simple" || true
