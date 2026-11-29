#!/bin/sh
set -e
export PORT="${PORT:-7860}"
export WS_PATH="${WS_PATH:-/ray}"
: "${UUID:?UUID env var is required}"
envsubst '$UUID $WS_PATH $PORT' < /etc/xray/config.template.json > /tmp/config.json
exec /usr/local/bin/xray run -c /tmp/config.json
