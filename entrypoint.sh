#!/bin/sh
set -e

# Required runtime configuration.
if [ -z "${APP_ID}" ]; then
  echo "entrypoint: APP_ID is required" >&2
  exit 1
fi
if [ -z "${APP_ROUTE}" ]; then
  echo "entrypoint: APP_ROUTE is required" >&2
  exit 1
fi

# Optional port, defaults to 8080.
PORT="${PORT:-8080}"

TEMPLATE="/app/config.json.template"
CONFIG="/tmp/config.json"

sed \
  -e "s/__APP_ID__/${APP_ID}/g" \
  -e "s/__APP_ROUTE__/${APP_ROUTE}/g" \
  -e "s/__PORT__/${PORT}/g" \
  "${TEMPLATE}" > "${CONFIG}"

exec /usr/local/bin/xray run -config "${CONFIG}"
