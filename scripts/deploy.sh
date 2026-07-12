#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-henry@192.168.64.2}"
REMOTE_TMP="/tmp/linux-web-lab"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "[1/4] Checking project files"
test -f "$PROJECT_DIR/index.html"
test -f "$PROJECT_DIR/style.css"

echo "[2/4] Creating remote staging directory"
ssh "$TARGET" "mkdir -p '$REMOTE_TMP/assets'"

echo "[3/4] Uploading website"
scp "$PROJECT_DIR/index.html" "$PROJECT_DIR/style.css" "$TARGET:$REMOTE_TMP/"
scp "$PROJECT_DIR"/assets/*.png "$TARGET:$REMOTE_TMP/assets/"

echo "[4/4] Publishing through Nginx"
ssh -t "$TARGET" "sudo mkdir -p /var/www/html/assets && sudo cp '$REMOTE_TMP/index.html' '$REMOTE_TMP/style.css' /var/www/html/ && sudo cp '$REMOTE_TMP'/assets/*.png /var/www/html/assets/ && sudo nginx -t && sudo systemctl reload nginx"

echo "Deployment complete. Open http://${TARGET#*@}"
