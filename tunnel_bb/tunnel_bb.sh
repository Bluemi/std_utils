#!/usr/bin/env bash
set -euo pipefail

HOST="bb"
PORT=4444

cleanup() {
    echo ""
    echo "Closing SSH tunnel..."
    kill "$SSH_PID" 2>/dev/null || true
    wait "$SSH_PID" 2>/dev/null || true
    echo "Tunnel closed."
}

trap cleanup EXIT INT TERM

ssh -N -L "${PORT}:localhost:${PORT}" "$HOST" &
SSH_PID=$!

echo "Tunnel active: localhost:${PORT} -> ${HOST}:${PORT}"
echo "Press Ctrl+C to stop."

wait "$SSH_PID"
