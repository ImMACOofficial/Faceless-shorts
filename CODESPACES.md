# GitHub Codespaces setup

This repository now has a Codespaces configuration based on the linked tutorial's Ubuntu + desktop-lite approach, adjusted for a **2-core machine**.

## Machine selection

The dev container declares these minimum host requirements:

- CPU: 2 cores
- Memory: 8 GB
- Machine disk capacity: 32 GB

The hostRequirements setting defines minimum requirements; it does not force an exact machine type. When creating the Codespace, manually select the **2-core** machine if GitHub offers it.

GitHub's personal Free allowance is currently 120 core-hours and 15 GB-month of Codespaces storage. A 2-core Codespace uses 2 core-hours for every active hour. Storage is measured over time from the data stored in the Codespace, not simply by the machine's maximum disk capacity.

## Monthly production budget

Target plan:

- 2 videos per day
- 45 minutes per video
- 30 production days per month
- 15 minutes of preparation per day

Calculation:

| Item | Time |
|---|---:|
| Video production: 2 × 45 min × 30 days | 45 hours |
| Preparation: 15 min × 30 days | 7.5 hours |
| Total active Codespace time | 52.5 hours |
| 2-core compute usage: 52.5 × 2 | 105 core-hours |
| Included monthly compute | 120 core-hours |
| Estimated remaining buffer | 15 core-hours |

This is a budget target, not a guarantee that every video will finish in 45 minutes. The first production run must be timed. 3D styles use software rendering in a Codespace and can take longer than 2D styles.

A 4-core Codespace would use 4 core-hours per active hour, so this plan would require about 210 core-hours and exceed the Free allowance.

## Create the Codespace

1. Open this repository on GitHub.
2. Choose **Code → Codespaces → Create codespace on codespaces-2core-setup**.
3. Select the **2-core** machine.
4. Wait for the container setup to finish.
5. If you want the browser desktop from the tutorial, open forwarded port **6080**. The desktop-lite feature's default password is vscode.

## Finish installing the video skill

The automatic setup installs Node.js 22, Python 3.11, FFmpeg, Chrome, and links the existing skill into Claude Code's skills folder. It intentionally does not download the voice and Whisper models during Codespace creation.

Run these commands once inside the Codespace:

~~~bash
bash skill/skills/faceless-shorts/scripts/setup.sh
bash skill/skills/faceless-shorts/scripts/selftest.sh
~~~

The skill setup downloads the local Kokoro voice and Whisper model (about 0.9 GB combined, according to the skill's setup script). The self-test must print SELFTEST PASSED before production.

## Daily production routine

1. Start the Codespace about 15 minutes before production.
2. Check that the skill and models are installed.
3. Ask Claude Code to make two videos, one after the other.
4. Check both contact sheets and finished MP4s.
5. Save finished videos outside temporary working folders if you need to keep them.
6. Stop the Codespace when finished. Closing the browser tab alone does not stop compute usage.

The existing skill remains the source of truth for its video styles, narration, voice generation, Whisper timing, animation, FFmpeg rendering, and quality checks. This Codespaces setup does not rewrite or replace those production instructions.

## Important limits

- The 45-minute target must be validated with a real test video.
- The default idle timeout is 30 minutes. Set your personal Codespaces default idle timeout to 240 minutes (4 hours) in GitHub Settings → Codespaces before creating the Codespace. Terminal output and interaction count as activity, but do not rely on a quiet process to keep it awake. A Codespace also has a hard 12-hour maximum lifetime.
- The monthly storage allowance is separate from compute. Model files, generated projects, videos, and extensions all contribute to storage usage.
- This repository does not contain API keys, YouTube credentials, or provider secrets. Add secrets only through an appropriate private secret store; never commit them to this public repository.
- The Claude Code CLI and its authentication are not installed by this container script. The existing skill is linked into the Claude Code skills folder so it can be detected if Claude Code is already installed and authorized in the environment.
- FreeLLMAPI is not installed or configured yet. Its compatibility with Claude Code must be verified before connecting it; keep all provider keys out of the repository.
- The dev container does not automatically start a Codespace on a schedule. Start it manually before the planned production window.

## Claude Code, shared memory, and automatic GitHub sync

The repository includes:
- `CLAUDE.md`: shared project instructions loaded by Claude Code.
- `.claude/settings.json`: enables Claude auto-memory and directs it into the repository's `.claude/memory/` folder.
- `.claude/memory/MEMORY.md`: shared durable project notes.
- `scripts/auto-sync.sh`: checks for repository changes every 120 seconds, then commits and pushes them to the current branch.
- `.devcontainer/start-services.sh`: starts the background sync process when the Codespace is created or restarted.

The sync process requires a working GitHub remote and configured Git author identity. It uses the Codespace's Git credentials for `git push`. Check its log with:

~~~bash
tail -n 60 /tmp/faceless-shorts-auto-sync.log
~~~

To check whether it is running:

~~~bash
cat /tmp/faceless-shorts-auto-sync.pid
~~~

The sync script includes a basic credential-pattern check, and `.gitignore` excludes environment files, common secret files, FreeLLMAPI runtime data, databases, generated media, and caches. This is a safety layer, not a guarantee that every possible secret can be detected. Review changes before adding sensitive content.

Automatic sync runs while the Codespace is running. It cannot guarantee a final commit at the exact instant a Codespace is forcibly stopped or deleted. Normal Codespace stop/start retains the workspace filesystem; deleting the Codespace can remove local-only data.

## FreeLLMAPI storage

The repository contains safe FreeLLMAPI setup documentation in `freellmapi/README.md`. The live app database, provider credentials, and encryption key must remain in the ignored `freellmapi/runtime/` directory or another private persistent volume. They are not committed to GitHub. Back up sensitive runtime data only with an encrypted backup method; do not put raw database files or keys in this repository.

FreeLLMAPI's official installer requires Docker. Confirm Docker works in the Codespace before installing it. Claude Code's FreeLLMAPI connection should be configured only after the local API is running and its model catalogue is verified.

