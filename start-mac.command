#!/bin/bash
# Double-click launcher for macOS Finder.
# Finder opens .command files in Terminal; keep the window on error.
set -u
cd "$(dirname "$0")" || exit 1

for dir in /opt/homebrew/bin /usr/local/bin; do
  if [ -x "$dir/node" ]; then
    PATH="$dir:$PATH"
    break
  fi
done

pause_on_error() {
  echo
  echo "[cocan-ultra-dashboard] $1"
  echo
  read -n 1 -s -r -p "Press any key to close..."
  echo
}

if ! command -v node >/dev/null 2>&1; then
  pause_on_error "Node.js 18+ is required. Install it from https://nodejs.org/ and run this file again."
  exit 1
fi

NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0)"
if [ "$NODE_MAJOR" -lt 18 ]; then
  pause_on_error "Node.js $NODE_MAJOR detected; Node.js 18+ is required."
  exit 1
fi

echo "[cocan-ultra-dashboard] local:  http://127.0.0.1:8787"
echo "[cocan-ultra-dashboard] LAN:    add --lan"
echo "[cocan-ultra-dashboard] press Ctrl+C to stop"
echo

node server.mjs "$@"
CODE=$?
if [ "$CODE" -ne 0 ]; then
  pause_on_error "Server exited with code $CODE."
fi
exit "$CODE"
