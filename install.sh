#!/usr/bin/env bash
set -euo pipefail

BINARY="shove"
INSTALL_DIR="/usr/local/bin"

# Check for ffmpeg
if ! command -v ffmpeg &>/dev/null; then
    echo "ffmpeg not found. Please install ffmpeg first."
    exit 1
fi

# Build
echo "Building ${BINARY}..."
go build -o "${BINARY}" .

# Install
echo "Installing to ${INSTALL_DIR}/${BINARY}..."
sudo install -m 755 "${BINARY}" "${INSTALL_DIR}/${BINARY}"

# Clean up
rm -f "${BINARY}"

echo "Done! Run: shove <filepath> <mp4|mov> (it works with other file types also make sure to read the readme!)"   