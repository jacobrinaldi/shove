#!/usr/bin/env bash
set -euo pipefail

BINARY="shove"
INSTALL_DIR="/usr/local/bin"

if ! command -v ffmpeg &>/dev/null; then
    echo "ffmpeg not found. Please install ffmpeg first."
    exit 1
fi

ARCH=$(uname -m)
case "$ARCH" in
  x86_64)  ARCH="amd64" ;;
  aarch64|arm64) ARCH="arm64" ;;
  *) echo "Unsupported arch: $ARCH"; exit 1 ;;
esac

OS=$(uname -s | tr '[:upper:]' '[:lower:]')

echo "Downloading ${BINARY}..."
curl -sL "https://github.com/jacobrinaldi/shove/releases/latest/download/${BINARY}-${OS}-${ARCH}" \
  -o "/tmp/${BINARY}"

echo "Installing to ${INSTALL_DIR}/${BINARY}..."
sudo install -m 755 "/tmp/${BINARY}" "${INSTALL_DIR}/${BINARY}"
rm -f "/tmp/${BINARY}"

echo "Done! Run: shove <filepath> <mp4|mov>"   