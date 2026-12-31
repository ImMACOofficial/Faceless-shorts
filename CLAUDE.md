# Daily Faceless Shorts production

## Automation trigger

When the user asks exactly `make two` (including when this is submitted by the daily automation), treat it as a request to create exactly two finished videos.

## Required workflow

1. Use the connected Zapier MCP tools to find the Google Drive folder named `Maco Shorts`.
2. Inside that folder, locate and read the complete `Faceless Shorts` skill and every instruction/reference file it explicitly requires.
3. Follow that skill as the source of truth for the complete production workflow. Do not invent a separate creative brief, topics, script, style, assets, or production steps. Let the skill determine those.
4. Produce exactly two finished video files, following the skill.
5. Save the finished files to the destination specified by the skill. If it does not specify a destination, save them in a clearly named `Output` folder inside `Maco Shorts`.
6. Follow the `Faceless Shorts` skill's instructions for delivery, including uploading or publishing the finished videos to the platform(s) it specifies. The user's `make two` request authorizes the uploads that the skill explicitly requires. Do not publish to additional platforms or take unrelated actions. Do not spend money, subscribe to services, or delete/overwrite existing files.
7. If the Drive connection, skill, required assets, provider, or a required permission is unavailable, stop and report the exact blocker instead of improvising or claiming success.
8. At the end, report only the two output filenames, their Drive locations, and any blocker. Never print API keys, OAuth tokens, or other credentials.

Do not ask the user to restate the production instructions: the skill in Google Drive is the production specification.
