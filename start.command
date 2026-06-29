#!/bin/bash
# Bubble Pop! launcher — double-click this file to start the game.
cd "$(dirname "$0")"
PORT=8765
# If the game server is already running, just open the page again.
if ! lsof -i :$PORT >/dev/null 2>&1; then
  python3 -m http.server $PORT >/dev/null 2>&1 &
  sleep 1
fi
open "http://localhost:$PORT"
