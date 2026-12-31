#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"
mkdir -p .claude/memory

PID_FILE="/tmp/faceless-shorts-auto-sync.pid"
if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  echo "Auto-sync is already running (PID $(cat "$PID_FILE"))."
  exit 0
fi

nohup bash scripts/auto-sync.sh >/dev/null 2>&1 &
echo "$!" > "$PID_FILE"
echo "Auto-sync started. It checks for changes every 120 seconds."
echo "Log: /tmp/faceless-shorts-auto-sync.log"
