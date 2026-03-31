#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.local/bin/omarchy-remind"

mkdir -p "$(dirname "$TARGET")"
ln -sf "$SCRIPT_DIR/bin/omarchy-remind" "$TARGET"
echo "Installed omarchy-remind to $TARGET"
