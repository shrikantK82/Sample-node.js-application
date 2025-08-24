#!/usr/bin/env bash
set -euo pipefail
DOMAIN="devlogin.nextastra.com"
sudo cp nginx/sample-node-ssl.conf /etc/nginx/sites-available/sample-node-ssl.conf
sudo ln -sf /etc/nginx/sites-available/sample-node-ssl.conf /etc/nginx/sites-enabled/sample-node-ssl.conf
sudo nginx -t
sudo systemctl reload nginx
sudo certbot --nginx -d "$DOMAIN" --non-interactive --agree-tos -m admin@"$DOMAIN" || true
sudo systemctl reload nginx
