# FreeLLMAPI in this Codespace

This directory stores **safe setup documentation and templates only**.

## Local runtime data
The FreeLLMAPI application, its SQLite database, encryption key, provider credentials, and runtime logs must stay in the ignored local directory:

`freellmapi/runtime/`

That directory is deliberately excluded from Git. Do not force-add it.

## What belongs in GitHub
- This README and safe setup instructions.
- Non-secret configuration templates with placeholder values.
- Scripts that do not contain credentials.

## What must never be committed
- `.env` files containing real values.
- Provider API keys (Google AI Studio, OpenRouter, or other providers).
- FreeLLMAPI's encryption key or SQLite database.
- Unified API keys, OAuth tokens, session files, or backups containing credentials.

## Persistence warning
GitHub stores the setup instructions, not the live FreeLLMAPI database. The local runtime directory survives ordinary terminal closure while the Codespace filesystem is retained, but it is not a substitute for an encrypted off-machine backup. Codespace deletion can remove local runtime data.

## Official installation references
- Project: https://github.com/apollodb/FreeLLMAPI
- Install guide: https://github.com/apollodb/FreeLLMAPI/blob/main/docs/install.md
- Coding-agent guide: https://github.com/apollodb/FreeLLMAPI/blob/main/docs/clients.md

Do not install until Docker availability and the Codespace persistence strategy have been checked.
