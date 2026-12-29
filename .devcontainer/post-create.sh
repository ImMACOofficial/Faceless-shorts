#!/usr/bin/env bash
set -euo pipefail

echo "[1/4] Installing FFmpeg and Chrome prerequisites..."
sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  ca-certificates curl gnupg ffmpeg python3-venv python3-pip

echo "[2/4] Adding Google's official Chrome package source..."
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://dl.google.com/linux/linux_signing_key.pub \
  | sudo gpg --dearmor --yes -o /etc/apt/keyrings/google-chrome.gpg
echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/google-chrome.gpg] https://dl.google.com/linux/chrome/deb/ stable main" \
  | sudo tee /etc/apt/sources.list.d/google-chrome.list >/dev/null

echo "[3/4] Installing Chrome..."
sudo apt-get update
sudo apt-get install -y --no-install-recommends google-chrome-stable
sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*

echo "[4/4] Linking the existing Faceless Shorts skill for Claude Code..."
mkdir -p "$HOME/.claude/skills" "$HOME/faceless-shorts"
ln -sfn "$PWD/skill/skills/faceless-shorts" "$HOME/.claude/skills/faceless-shorts"

echo "[5/5] Starting repository auto-sync..."
bash .devcontainer/start-services.sh

echo
echo "Codespaces base setup complete."
echo "Next run: bash skill/skills/faceless-shorts/scripts/setup.sh"
echo "Then run: bash skill/skills/faceless-shorts/scripts/selftest.sh"
echo "Chrome: $(google-chrome --version)"
echo "Node: $(node --version)"
echo "Python: $(python3 --version)"
echo "FFmpeg: $(ffmpeg -version | head -n 1)"
