#!/usr/bin/env bash
set -u

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 1
cd "$ROOT"

INTERVAL_SECONDS="${AUTO_SYNC_INTERVAL_SECONDS:-120}"
LOG_FILE="${AUTO_SYNC_LOG:-/tmp/faceless-shorts-auto-sync.log}"

log() { printf '[%s] %s\n' "$(date -Is)" "$*" >> "$LOG_FILE"; }

while true; do
  sleep "$INTERVAL_SECONDS"

  if ! git remote get-url origin >/dev/null 2>&1; then
    log "No origin remote; skipping."
    continue
  fi

  # Stage repository changes. .gitignore excludes secrets, provider state,
  # FreeLLMAPI databases, generated media, caches and local Claude settings.
  git add -A

  if git diff --cached --quiet; then
    continue
  fi

  # Refuse common credential patterns in newly staged additions.
  if git diff --cached --unified=0 | grep -E '^[+].*(AIza[0-9A-Za-z_-]{25,}|sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{25,}|xox[baprs]-[A-Za-z0-9-]{10,}|ENCRYPTION_KEY=[^[:space:]]{16,})' >/dev/null; then
    log "BLOCKED: possible credential detected in staged changes. Review git status; nothing was committed."
    git reset -q
    continue
  fi

  if ! git diff --cached --check; then
    log "Whitespace check failed; skipping commit."
    git reset -q
    continue
  fi

  if ! git config user.name >/dev/null || ! git config user.email >/dev/null; then
    log "Git author identity is not configured; skipping commit."
    git reset -q
    continue
  fi

  if git commit -m "autosave: $(date -u +%Y-%m-%dT%H:%M:%SZ)" >> "$LOG_FILE" 2>&1; then
    if git push origin HEAD >> "$LOG_FILE" 2>&1; then
      log "Changes committed and pushed."
    else
      log "PUSH FAILED. Local commit exists; GitHub is not yet updated."
    fi
  else
    log "Commit failed; inspect the log."
  fi
done
