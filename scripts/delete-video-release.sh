#!/usr/bin/env bash
# Delete a temporary video release only after downstream success is confirmed.
set -euo pipefail
VIDEO_REPO="${VIDEO_REPO:-ImMACOofficial/temp-videos}"
VIDEO_TOKEN="${VIDEO_TOKEN:-}"
TAG="${1:-}"

if [[ -z "$VIDEO_TOKEN" || -z "$TAG" ]]; then
  echo "Usage: VIDEO_TOKEN=... $0 <release-tag>" >&2
  exit 2
fi
if [[ ! "$TAG" =~ ^video-[0-9]{8}T[0-9]{6}Z-[a-f0-9]+$ ]]; then
  echo "ERROR: Refusing to delete a tag that does not match the temporary-video naming pattern." >&2
  exit 2
fi

echo "Deleting release $TAG from $VIDEO_REPO ..."
GH_TOKEN="$VIDEO_TOKEN" gh release delete "$TAG" --repo "$VIDEO_REPO" --yes
echo "Release deleted. The release asset URL should no longer be available."
