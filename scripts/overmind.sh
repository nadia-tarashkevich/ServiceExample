#!/usr/bin/env bash
set -euo pipefail

NAME="Overmind"

cleanup() {
  echo "[$NAME] Caught signal, shutting down..."
  exit 0
}
trap cleanup INT TERM

echo "[$NAME] PID $$ starting"
while true; do
  echo "[$NAME] alive at $(date '+%H:%M:%S')"
  sleep 2
done
