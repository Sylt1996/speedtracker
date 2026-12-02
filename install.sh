#!/usr/bin/env bash
set -euo pipefail

REPO="https://raw.githubusercontent.com/Sylt1996/speedtracker/main"
TARGET="/usr/local/bin/speedtracker"

echo "================================"
echo "       SpeedTracker Setup"
echo "================================"

if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausführen."
    exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
    apt-get update
    apt-get install -y curl
fi

echo "Installiere SpeedTracker-Befehl..."

TEMP_FILE=$(mktemp)
trap 'rm -f "$TEMP_FILE"' EXIT

curl -fsSL "$REPO/speedtracker" -o "$TEMP_FILE"

install -m 755 "$TEMP_FILE" "$TARGET"

echo ""
echo "Installation erfolgreich!"
echo ""
echo "Jetzt kannst du ausführen:"
echo "sudo speedtracker install"
