
#!/usr/bin/env bash
set -Eeuo pipefail

REPO="https://raw.githubusercontent.com/Sylt1996/speedtracker/main"
TARGET="/usr/local/bin/speedtracker"

echo "======================================"
echo "       SpeedTracker 1.0.0 Setup"
echo "======================================"

if [[ "$EUID" -ne 0 ]]; then
    echo "Bitte mit sudo ausführen."
    exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
    echo "Dieses Installationsskript benötigt apt-get."
    exit 1
fi

for cmd in curl openssl; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        apt-get update
        apt-get install -y "$cmd"
    fi
done

if ! command -v docker >/dev/null 2>&1; then
    echo "Docker ist nicht installiert."
    echo "Bitte installiere zuerst Docker."
    exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
    echo "Docker Compose ist nicht verfügbar."
    exit 1
fi

echo "Lade SpeedTracker herunter..."

TEMP_FILE=$(mktemp)
trap 'rm -f "$TEMP_FILE"' EXIT

curl -fsSL "$REPO/speedtracker" -o "$TEMP_FILE"

bash -n "$TEMP_FILE"

install -m 755 "$TEMP_FILE" "$TARGET"

echo "Installiere SpeedTracker-Anwendung..."

"$TARGET" install

echo
echo "======================================"
echo " SpeedTracker 1.0.0 installiert!"
echo "======================================"
echo
echo "Dashboard: http://$(hostname -I | awk '{print $1}'):8088"
echo
echo "Befehle:"
echo " speedtracker status"
echo " speedtracker update"
echo " speedtracker logs"
