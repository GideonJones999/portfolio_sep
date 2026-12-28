#!/usr/bin/env bash
# Build the site and put it on the home server (https://gideon.jonesfamserver.us).
#   scripts/deploy.sh [host]      host: an SSH name from ~/.ssh/config (default: homeserver)
set -euo pipefail
HOST="${1:-homeserver}"
DIR="portfolio"
cd "$(dirname "$0")/.."
npm run build
ssh "$HOST" "mkdir -p $DIR/site"
rsync -az --delete build/ "$HOST:$DIR/site/"
rsync -az deploy/docker-compose.yml deploy/nginx.conf deploy/add-hostname.sh "$HOST:$DIR/"
ssh "$HOST" "cd $DIR && docker compose up -d && docker compose exec -T web nginx -s reload && curl -sf -o /dev/null http://127.0.0.1:8770/ && echo 'Site is up on the server.'"
