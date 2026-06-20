#!/bin/sh

set -e

echo "Starting Nginx web server..."
echo "Container hostname: $(hostname)"
echo "Time: $(date -u)"

nginx -g "daemon off;"
