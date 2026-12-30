#!/usr/bin/env bash
set -euo pipefail

WALLPAPER_DIR="${1:-/usr/share/wallpapers}"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

DATA_URL="https://github.com/Zaratras-85/Plaid-Pi-Plus_Installer/releases/latest//download/Wallpapers.tar.gz"
ARCHIVE_PATH="$TMPDIR/Wallpapers.tar.gz"

if ! mkdir -p "$WALLPAPER_DIR" 2>/dev/null; then
    echo "Error: No write permissions for '$WALLPAPER_DIR'."
    echo "Please run the script with 'sudo' or specify a custom directory:"
    echo "  sudo $0"
    echo "  or: $0 \$HOME/Images/Wallpapers"
    exit 1
fi

echo "Downloading 'Wallpapers'..."
curl -fL "$DATA_URL" -o "$ARCHIVE_PATH"

echo "Installing 'Wallpapers' to '$WALLPAPER_DIR' ..."
tar -xf "$ARCHIVE_PATH" -C "$WALLPAPER_DIR"

echo "Done! Wallpapers were successfully installed to '$WALLPAPER_DIR'."
