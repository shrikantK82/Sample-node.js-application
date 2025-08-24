#!/usr/bin/env bash
set -euo pipefail
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get update
sudo apt-get install -y nodejs nginx python3-certbot-nginx
sudo npm install -g pm2
sudo mkdir -p /var/www/certbot
sudo chown -R www-data:www-data /var/www/certbot
sudo systemctl enable --now nginx
