#!/usr/bin/env bash
set -e
docker run --rm node:20-alpine node -e "console.log('Hello from Node.js in Docker')"
docker run --rm node:20-alpine node -v
docker run --rm node:20-alpine npm -v
