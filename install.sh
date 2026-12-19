#!/bin/bash
# Installs Télé Libre into Applications. A file downloaded by curl is not flagged as "from the Internet",
# so macOS does not block the app (which is not signed by Apple).
set -euo pipefail
DEST="${DEST:-/Applications}"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
echo "Downloading Télé Libre (about 220 MB)…"
curl -fL --progress-bar -o "$TMP/t.zip" https://github.com/gwenchnal-dev/tele-libre/releases/latest/download/TeleLibre-Mac.zip
rm -rf "$DEST/TeleLibre.app"
ditto -x -k "$TMP/t.zip" "$DEST"
xattr -dr com.apple.quarantine "$DEST/TeleLibre.app" 2>/dev/null || true
echo "Installed in $DEST. Launching…"
open "$DEST/TeleLibre.app"
