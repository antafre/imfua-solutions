#!/usr/bin/env bash
set -e
# Jira (may not start fully in constrained/headless env). Capture real attempt.
docker rm -f jira 2>/dev/null || true
docker run -d --name jira -p 2990:8080 atlassian/jira-software:latest
sleep 20
docker ps --filter name=jira
docker logs --tail 60 jira || true
curl -sS -I http://localhost:2990/ | head -10 || true
docker stop jira && docker rm jira
