#!/usr/bin/env bash
# Run on the home server: sends these addresses to their apps through the server's Cloudflare
# tunnel. Needs the sudo password. Restarting the tunnel drops every site on it, and SSH, for a
# few seconds. Safe to run again: addresses already set up are left alone.
set -euo pipefail
SITES=("gideon.jonesfamserver.us 8770" "moviepick.jonesfamserver.us 8771")
TUNNEL=82b686b3-0464-4750-a8ee-0def75d96065
CONF="${CONF:-/etc/cloudflared/config.yml}"
NEW="$(mktemp --suffix=.yml)"
trap 'rm -f "$NEW"' EXIT
cp "$CONF" "$NEW"
for site in "${SITES[@]}"; do
  read -r host port <<< "$site"
  grep -q "hostname: $host" "$NEW" && continue
  sed -i "/service: http_status:404/i\  - hostname: $host\n    service: http://127.0.0.1:$port" "$NEW"
  grep -q "hostname: $host" "$NEW"
done
cloudflared tunnel --config "$NEW" ingress validate
diff "$CONF" "$NEW" || true
if [ "${1:-}" = "--dry-run" ]; then exit 0; fi
if ! cmp -s "$CONF" "$NEW"; then
  sudo cp "$CONF" "$CONF.backup"
  sudo cp "$NEW" "$CONF"
fi
for site in "${SITES[@]}"; do
  cloudflared tunnel route dns "$TUNNEL" "${site% *}"
done
echo "Restarting the tunnel. This connection will drop, which is expected."
sudo systemctl restart cloudflared
