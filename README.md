# Faceless Shorts

This is the consolidated project branch. It preserves the complete extracted Faceless Shorts skill, both original ZIP archives, Codespaces configuration, FreeLLMAPI documentation, Claude project memory, and automatic Git sync.

## Skill files

The complete extracted skill is in `skill/skills/faceless-shorts/`, including `SKILL.md`, `SEO_WORKFLOW.md`, scripts, styles, examples, assets, and reference files.

The original archives are preserved at:
- `faceless-shorts-skill.zip`
- `skill/faceless-shorts-skill.zip`

## GitHub Codespaces

See [CODESPACES.md](CODESPACES.md) for the 2-core setup, environment limits, setup steps, and operating notes.

The dev-container configuration is in `.devcontainer/`. Repository auto-sync is implemented by `scripts/auto-sync.sh` and started by `.devcontainer/start-services.sh`.

## FreeLLMAPI

See [freellmapi/README.md](freellmapi/README.md). Runtime databases, provider credentials, encryption keys, and logs must remain local and untracked.

## Build a complete downloadable ZIP

1. Open the repository's **Actions** tab.
2. Select **Build complete Faceless Shorts ZIP**.
3. Run the workflow on the `main` branch.
4. Open the completed run and download the `faceless-shorts-complete` artifact.

The workflow packages the complete extracted skill, includes both original archives when present, writes a SHA-256 manifest, and verifies ZIP integrity. GitHub retains the artifact for 30 days.

## Daily production automation

The **Daily Faceless Shorts production** workflow is retained in `.github/workflows/daily-faceless-shorts.yml`. It supports a safe connection test and a production run. Configure the required GitHub Actions secrets and verify the Codespace name and permissions before relying on scheduled runs.
