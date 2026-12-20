#!/usr/bin/env bash
set -e
docker rm -f ollama 2>/dev/null || true
docker run -d --name ollama -p 11434:11434 ollama/ollama:latest
sleep 8
docker ps --filter name=ollama
curl -sS http://localhost:11434/ | head -5 || true
docker exec ollama ollama --version || true
docker logs --tail 20 ollama || true
docker stop ollama && docker rm ollama
