#!/usr/bin/env bash
set -euo pipefail
APP_DIR="/opt/sample-node-app"
SRC_DIR="$(pwd)"
sudo mkdir -p "$APP_DIR"
sudo rsync -a --delete "$SRC_DIR/app/" "$APP_DIR/"
pushd "$APP_DIR"
sudo npm ci || sudo npm install
sudo pm2 startOrReload ecosystem.config.js || true
sudo pm2 save
popd
