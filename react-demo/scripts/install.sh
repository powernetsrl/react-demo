#!/usr/bin/env bash
set -euo pipefail

APP_NAME="react-demo"
APP_VERSION="${1:-latest}"
INSTALL_DIR="/opt/$APP_NAME"
WWW_DIR="$INSTALL_DIR/www"

echo "==> Installazione $APP_NAME ($APP_VERSION)"

TMP="$(mktemp -d)"
cd "$TMP"

if [ "$APP_VERSION" = "latest" ]; then
  ASSET_URL=$(curl -sL https://api.github.com/repos/powernetsrl/react-demo/releases/latest \
    | grep browser_download_url | grep build.zip | cut -d '"' -f 4)
else
  ASSET_URL=$(curl -sL https://api.github.com/repos/powernetsrl/react-demo/releases/tags/"$APP_VERSION" \
    | grep browser_download_url | grep build.zip | cut -d '"' -f 4)
fi

if [ -z "$ASSET_URL" ]; then
  echo "Asset build.zip non trovato. Verifica che il release contenga build.zip."
  exit 1
fi

echo "==> Scarico asset: $ASSET_URL"
curl -sL "$ASSET_URL" -o build.zip
unzip -q build.zip

sudo mkdir -p "$WWW_DIR"
sudo rm -rf "$WWW_DIR"/*
sudo cp -r dist/* "$WWW_DIR"/

echo "==> File copiati in $WWW_DIR"
echo "Suggerimento (sviluppo): npx serve $WWW_DIR"