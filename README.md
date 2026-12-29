# Faceless-shorts

## Updated skill and complete ZIP

The original faceless-shorts skill remains in `skill/skills/faceless-shorts/`. The YouTube SEO process is added in `SEO_WORKFLOW.md` and linked from the end of `SKILL.md`; the existing scripts, styles, examples, and source ZIP archives are preserved.

To build a complete downloadable ZIP:
1. Open the repository's **Actions** tab.
2. Select **Build complete Faceless Shorts ZIP**.
3. Press **Run workflow** on the `add-seo-workflow-and-full-zip` branch (or the branch containing this workflow).
4. Open the completed run and download the `faceless-shorts-complete` artifact.

The ZIP contains the full extracted skill folder, both original source ZIP archives, and a SHA-256 manifest. The workflow verifies that every skill file is present and that the ZIP passes its integrity check. The artifact is retained by GitHub Actions for 30 days.

## GitHub Codespaces

See [CODESPACES.md](CODESPACES.md) for the 2-core Codespaces configuration, setup steps, and the monthly 60-video compute budget.
