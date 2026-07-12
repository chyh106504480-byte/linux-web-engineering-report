#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-192.168.64.2}"
TARGET="${2:-henry@$HOST}"

echo "=== 1. Network ==="
ping -c 2 "$HOST"

echo "=== 2. SSH ==="
ssh -o ConnectTimeout=5 "$TARGET" "hostname && uname -m"

echo "=== 3. Services ==="
ssh "$TARGET" "systemctl is-active nginx; systemctl is-active ssh.socket"

echo "=== 4. Nginx configuration ==="
ssh "$TARGET" "sudo nginx -t"

echo "=== 5. HTTP ==="
curl --fail --head --max-time 5 "http://$HOST/"

echo "All checks passed."
