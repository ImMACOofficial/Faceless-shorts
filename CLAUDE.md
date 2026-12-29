# Faceless Shorts — Claude Code Project Guide

## Start here
1. Read `skill/skills/faceless-shorts/SKILL.md` before changing the video-production workflow.
2. Read `CODESPACES.md` for the environment and resource limits.
3. Read `freellmapi/README.md` before installing or changing FreeLLMAPI.
4. Read `.claude/memory/MEMORY.md` for durable project decisions.

## Working rules
- Work in the current Git branch. Do not switch branches or rewrite history unless explicitly asked.
- Inspect existing files before editing. Preserve existing working behavior and make focused changes.
- Do not invent provider capabilities, model availability, quotas, credentials, analytics, or successful test results.
- Never write API keys, OAuth tokens, passwords, encryption keys, cookies, or private credentials into tracked files, logs, prompts, or commits.
- Keep FreeLLMAPI runtime data, its SQLite database, and encryption key local and excluded by `.gitignore`. Commit only safe configuration templates and documentation.
- Keep generated videos, large model weights, and caches out of Git.
- Before finishing, run the relevant checks, inspect `git diff`, and report exactly what changed and what remains unverified.
- Ask before destructive actions, deleting data, changing authentication, or publishing externally.

## Persistent project memory
- Treat `.claude/memory/MEMORY.md` as the repository's shared long-term project notes.
- After a major decision, completed setup, discovered constraint, or user correction, update that file with concise durable facts.
- Do not store secrets or temporary terminal output in memory.
- Keep the memory factual; distinguish confirmed setup from planned work.

## Auto-save
- The Codespace periodically commits and pushes repository changes using `scripts/auto-sync.sh`.
- Never bypass `.gitignore` for local secrets or FreeLLMAPI runtime data.
- If auto-sync reports a push failure, explain it; do not claim the changes reached GitHub.
