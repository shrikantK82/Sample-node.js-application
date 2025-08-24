#!/usr/bin/env bash
set -euo pipefail
: "${DUCK_DOMAIN:?Set DUCK_DOMAIN}"
: "${TOKEN:?Set TOKEN}"
curl -s "https://www.duckdns.org/update?domains=${DUCK_DOMAIN}&token=${TOKEN}&ip="
echo
