#!/usr/bin/env bash
set -euo pipefail

BINARY="shove"
MODULE="github.com/jacobrinaldi/shove"

if ! command -v go &>/dev/null; then
    echo "Go not found. Please install Go first (https://go.dev/dl)."
    exit 1
fi

if ! command -v ffmpeg &>/dev/null; then
    echo "ffmpeg not found. Please install ffmpeg first."
    exit 1
fi

echo "Building ${BINARY} from source..."
go install "${MODULE}"@latest

echo "Done! Run: ${BINARY} <filepath> <mp4|mov>"   
