#!/usr/bin/env bash
# One-click launcher for Linux / macOS Terminal.
# Usage: ./start.sh [--host cp02-xxxx.local] [--port 8787] [--lan]
set -euo pipefail
cd "$(dirname "$0")"

# Homebrew Node is not always on PATH in a fresh terminal.
for dir in /opt/homebrew/bin /usr/local/bin; do
  if [ -x "$dir/node" ]; then
    PATH="$dir:$PATH"
    break
  fi
done

if ! command -v node >/dev/null 2>&1; then
  echo
  echo "[cocan-ultra-dashboard] Node.js 18+ is required."
  echo "Install it from https://nodejs.org/ and run this script again."
  echo
  exit 1
fi

NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0)"
if [ "$NODE_MAJOR" -lt 18 ]; then
  echo
  echo "[cocan-ultra-dashboard] Node.js $NODE_MAJOR detected; Node.js 18+ is required."
  echo
  exit 1
fi

echo "[cocan-ultra-dashboard] local:  http://127.0.0.1:8787"
echo "[cocan-ultra-dashboard] LAN:    add --lan"
echo "[cocan-ultra-dashboard] press Ctrl+C to stop"
echo

exec node server.mjs "$@"
