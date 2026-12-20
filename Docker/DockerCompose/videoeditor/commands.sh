#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
rm -rf videoeditor
git clone https://github.com/trykimu/videoeditor.git videoeditor
cd videoeditor
docker compose up -d
sleep 40
docker compose ps
docker compose logs --tail 30 || true
docker compose down -v || true
cd ..
rm -rf videoeditor
