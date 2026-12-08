#!/bin/bash
set -euo pipefail

APP_DIR="/opt/acs730-web"
SOURCE_DIR="$(cd "$(dirname "$0")/../app" && pwd)"

sudo mkdir -p "$APP_DIR"
sudo cp "$SOURCE_DIR/index.html" "$APP_DIR/index.html"
sudo chown -R acs730web:acs730web "$APP_DIR"
sudo chmod 755 "$APP_DIR"
sudo chmod 644 "$APP_DIR/index.html"

echo "ACS730 Lab 2 web application deployed successfully."
