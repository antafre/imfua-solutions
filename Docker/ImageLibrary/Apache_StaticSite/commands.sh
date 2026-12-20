#!/usr/bin/env bash
set -e
# Apache + static site mounted from host (per imfua Apache+StaticSite.md)
mkdir -p /tmp/opencode/my-site-apache
cat > /tmp/opencode/my-site-apache/index.html <<'HTML'
<meta charset="UTF-8">
<h1>Hello Docker!</h1>
<p>Static site served by Apache httpd:alpine (mounted volume).</p>
HTML
docker rm -f my-apache-site 2>/dev/null || true
docker run -d --name my-apache-site -p 8089:80 -v /tmp/opencode/my-site-apache:/usr/local/apache2/htdocs httpd:alpine
sleep 2
docker ps --filter name=my-apache-site
curl -sS http://localhost:8089/ | head -10
docker logs --tail 10 my-apache-site
docker stop my-apache-site && docker rm my-apache-site
