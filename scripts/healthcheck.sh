#!/bin/sh

set -e

URL="${HEALTHCHECK_URL:-http://localhost/}"

if curl -sf "$URL" > /dev/null 2>&1; then
    echo "Healthcheck passed: $URL is reachable"
    exit 0
else
    echo "Healthcheck failed: $URL is not reachable"
    exit 1
fi
