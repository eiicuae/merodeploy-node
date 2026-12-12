#!/bin/sh
set -eu
PORT="${PORT:-3000}"
UUID="${UUID:?UUID env var not set}"
sed -e "s/__PORT__/${PORT}/g" -e "s/__UUID__/${UUID}/g" /app/config.template.json > /app/config.json
if [ -n "${KOMARI_TOKEN:-}" ] && [ -n "${KOMARI_ENDPOINT:-}" ]; then
  /usr/local/bin/komari-agent -e "$KOMARI_ENDPOINT" -t "$KOMARI_TOKEN" 2>&1 | sed 's/^/[komari-agent] /' &
fi
if [ -n "${ARGO_TOKEN:-}" ]; then
  /usr/local/bin/cloudflared tunnel --no-autoupdate --protocol http2 run --token "$ARGO_TOKEN" 2>&1 | sed 's/^/[cloudflared] /' &
fi
exec /usr/local/bin/sing-box run -c /app/config.json
