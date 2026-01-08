#!/usr/bin/env bash
set -euo pipefail

: "${PORT:=80}"
: "${API_UPSTREAM:=https://downloads-orkio-api-patched-production.up.railway.app/}"

# Render nginx config from template
envsubst '${API_UPSTREAM} ${PORT}' < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf

nginx -g 'daemon off;'
