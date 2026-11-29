#!/bin/sh
set -e
export PORT="${PORT:-10000}"
export WS_PATH="${WS_PATH:-/ray}"
: "${UUID:?UUID env var is required}"
envsubst '$UUID $WS_PATH $PORT' < /etc/xray/config.template.json > /etc/xray/config.json
exec /usr/local/bin/xray run -c /etc/xray/config.json
