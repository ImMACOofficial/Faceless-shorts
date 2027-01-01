# Shared Project Memory

## Repository
- GitHub repository: `ImMACOofficial/Faceless-shorts`.
- Working branch: `codespaces-2core-setup`.
- Main project: Faceless Shorts / AXIOMIFT content production skill.
- Main skill: `skill/skills/faceless-shorts/SKILL.md`.

## Environment
- GitHub Codespaces configuration exists under `.devcontainer/`.
- The current devcontainer is configured for a 2-core / 8 GB Codespace, Node.js 22, Python 3.11, FFmpeg, Chrome, and desktop-lite.
- FreeLLMAPI and Claude Code still need to be installed and tested in the Codespace.

## Persistence decisions
- Shared Claude instructions and memory belong in this repository.
- FreeLLMAPI's safe setup documentation and non-secret templates may be committed.
- FreeLLMAPI's database, provider keys, encryption key, and runtime state must remain local and ignored by Git.
- Automatic GitHub sync must never include secrets or runtime databases.

## Confirmed integrations
- The user wants Claude Code to work with Zapier and Google Drive.
- A temporary GitHub Release transfer fallback is implemented in `scripts/publish-video-release.sh` and `scripts/delete-video-release.sh`, documented in `VIDEO_RELEASE_TRANSFER.md`, and referenced by the faceless-shorts skill.
- The dedicated public video-only repository `ImMACOofficial/temp-videos` and Codespaces secret `VIDEO_TOKEN` still require one-time user setup. Never put the token in tracked files or logs.
- The release asset must remain available until required Zapier uploads succeed and YouTube processing is confirmed; then delete the release.
- The Google Drive/Zapier actions and the complete end-to-end release upload have not yet been tested.
