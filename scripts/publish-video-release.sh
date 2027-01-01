#!/usr/bin/env bash
# Publish one MP4 as a temporary GitHub Release asset for Zapier to fetch.
# Required: VIDEO_TOKEN (fine-grained token scoped to VIDEO_REPO, Contents: read/write).
# Optional: VIDEO_REPO (defaults to ImMACOofficial/temp-videos).
set -euo pipefail

VIDEO_REPO="${VIDEO_REPO:-ImMACOofficial/temp-videos}"
VIDEO_TOKEN="${VIDEO_TOKEN:-}"
VIDEO_FILE="${1:-}"

if [[ -z "$VIDEO_TOKEN" ]]; then
  echo "ERROR: VIDEO_TOKEN is not set. Add it to Codespaces Secrets and restart the Codespace." >&2
  exit 1
fi
if [[ -z "$VIDEO_FILE" || ! -f "$VIDEO_FILE" ]]; then
  echo "Usage: VIDEO_TOKEN=... $0 /path/to/video.mp4" >&2
  exit 2
fi
if [[ "${VIDEO_FILE,,}" != *.mp4 ]]; then
  echo "ERROR: Only MP4 files may be published." >&2
  exit 2
fi

# Refuse to publish to a private or unexpected repository.
repo_json="$(GH_TOKEN="$VIDEO_TOKEN" gh api "repos/$VIDEO_REPO")"
visibility="$(printf '%s' "$repo_json" | jq -r '.visibility // (if .private then "private" else "public" end)')"
if [[ "$visibility" != "public" ]]; then
  echo "ERROR: $VIDEO_REPO is not public. Create/confirm the dedicated public video-only repository first." >&2
  exit 1
fi

stamp="$(date -u +%Y%m%dT%H%M%SZ)"
nonce="$(od -An -N4 -tx1 /dev/urandom | tr -d ' \n')"
tag="video-$stamp-$nonce"
asset_name="$(basename "$VIDEO_FILE")"

echo "Creating temporary release $tag in $VIDEO_REPO ..."
GH_TOKEN="$VIDEO_TOKEN" gh release create "$tag" "$VIDEO_FILE" \
  --repo "$VIDEO_REPO" \
  --title "Temporary video transfer $stamp" \
  --notes "Temporary MP4 transfer asset for the user's approved Zapier workflow. Delete after downstream uploads and processing are confirmed."

download_url="$(GH_TOKEN="$VIDEO_TOKEN" gh release view "$tag" --repo "$VIDEO_REPO" --json assets --jq ".assets[] | select(.name == \"$asset_name\") | .browserDownloadUrl")"
if [[ -z "$download_url" || "$download_url" == "null" ]]; then
  echo "ERROR: Release was created but its asset download URL could not be read. Keep release $tag for recovery; do not delete it." >&2
  exit 1
fi

echo "RELEASE_TAG=$tag"
echo "VIDEO_DOWNLOAD_URL=$download_url"
echo "The URL is public while this release exists. Give it to Zapier's file/video field."
echo "Do not delete the release until every required downstream upload succeeds and YouTube processing is confirmed."
