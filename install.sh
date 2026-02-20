#!/usr/bin/env bash
set -euo pipefail

DIST_BASE="https://raw.githubusercontent.com/RahulSingh-Asterisk/vicidial-alma8-installer-dist/master"
TARBALL="vicidial-alma8-installer.tar.gz"

mkdir -p /root/vici-install
cd /root/vici-install

echo "[INFO] Downloading installer tarball..."
curl -fsSL "${DIST_BASE}/${TARBALL}" -o "${TARBALL}"

echo "[INFO] Extracting..."
tar -xzf "${TARBALL}"

echo "[INFO] Running installer..."
chmod +x vicidial-alma8.sh
./vicidial-alma8.sh "$@"
