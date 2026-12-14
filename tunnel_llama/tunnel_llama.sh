#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-bb}"
REMOTE_PORT=4444
LOCAL_PORT=4444

if [ "$HOST" != "bb" ]; then
    LOCAL_PORT=4443
fi

cleanup() {
    echo ""
    echo "Closing SSH tunnel..."
    kill "$SSH_PID" 2>/dev/null || true
    wait "$SSH_PID" 2>/dev/null || true
    echo "Tunnel closed."
}

trap cleanup EXIT INT TERM

ssh -N -L "${LOCAL_PORT}:localhost:${REMOTE_PORT}" "$HOST" &
SSH_PID=$!

echo "Tunnel active: localhost:${LOCAL_PORT} -> ${HOST}:${REMOTE_PORT}"
echo "Press Ctrl+C to stop."

wait "$SSH_PID"
