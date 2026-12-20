#!/usr/bin/env bash
set -e
docker rm -f libredb-studio 2>/dev/null || true
docker run -d --name libredb-studio -p 3000:3000 -e ADMIN_EMAIL=admin@example.com -e ADMIN_PASSWORD=YourStrongPassword -e JWT_SECRET=your-random-32-char-secret-string ghcr.io/libredb/libredb-studio:latest
sleep 8
docker ps --filter name=libredb-studio
curl -sS -I http://localhost:3000/ | head -10 || true
docker logs --tail 20 libredb-studio || true
docker stop libredb-studio && docker rm libredb-studio
