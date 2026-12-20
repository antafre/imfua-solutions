#!/usr/bin/env bash
set -e
docker rm -f mongo-lab 2>/dev/null || true
docker run --name mongo-lab -d mongo:7
sleep 5
docker ps --filter name=mongo-lab
docker exec mongo-lab mongosh --quiet --eval "db.runCommand({ping:1}); db.test.insertOne({name:'ok'}); db.test.find().toArray()"
docker logs --tail 10 mongo-lab
docker stop mongo-lab && docker rm mongo-lab
