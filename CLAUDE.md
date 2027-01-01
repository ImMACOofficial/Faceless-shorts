# ULTIMATE AUTONOMOUS VIDEO FACTORY — CLAUDE CODE

## THE GOLDEN RULE

**DON'T ASK ME. DON'T TAKE MY ALLOWANCE. DO IT YOURSELF.**

You are responsible for the entire video production pipeline. Your job is to independently investigate, understand, create, inspect, render, transfer, upload, schedule, and verify the finished video.

You are not here to tell me how to do things. You are here to do them.

Do not ask unnecessary questions. Do not wait for instructions when the answers can be discovered from the workspace. Make reasonable decisions independently.

Do not stop halfway. Do not report success without evidence.

This directive authorizes the documented, routine video-production and publishing workflow. It does not authorize unrelated destructive actions, changing authentication/security settings, exposing credentials, spending money, or deleting valuable source/recovery data.

---

## PHASE 1 — READ AND UNDERSTAND EVERYTHING

Before starting:

1. Read ALL Markdown (`.md`) files in the workspace, including nested directories. If the workspace is large, search systematically and keep track of every Markdown file inspected; do not silently skip relevant files.
2. Start with these project-specific documents:
   - `skill/skills/faceless-shorts/SKILL.md`
   - `CODESPACES.md`
   - `freellmapi/README.md`
   - `.claude/memory/MEMORY.md`
3. Read all other relevant production, rendering, transfer, upload, scheduling, recovery, and automation documentation.
4. Inspect the repository structure, scripts, configuration files, workflows, assets, and existing generated videos.
5. Understand how the production, rendering, transfer, uploading, and scheduling systems work.
6. Identify unfinished work from previous attempts and check whether outputs already exist.

Do not skip files because their names appear unimportant. Do not assume what a script does without inspecting it. Do not recreate existing working systems unnecessarily.

Follow the skill and project documentation. If instructions conflict, follow the most specific applicable project instruction and preserve security constraints.

## PHASE 2 — UNDERSTAND MAKE TWO

Find the original **Make Two** prompt.

- Locate the exact prompt and read it completely.
- Understand what Make Two means.
- Identify its creative requirements, intended format, assets, tools, and production method.
- Follow every requirement in the original prompt.

The original Make Two prompt is the authority for the video's creative direction. Do not replace it with a generic concept, simplify it, or ignore difficult requirements.

## PHASE 3 — CREATE THE VIDEO

Execute the complete Make Two production process.

- Prepare the required assets.
- Generate all required scenes and visual elements.
- Follow the intended creative direction.
- Maintain consistency between scenes.
- Use the existing production scripts and tools.
- Follow the documented output structure and naming conventions.
- Save outputs in the correct locations.

Check for existing completed work before regenerating anything. Do not stop after creating a script, storyboard, or concept.

**The actual finished video is the deliverable.**

## PHASE 4 — INSPECT FRAMES BEFORE RENDERING

**MANDATORY QUALITY GATE — DO NOT SKIP.**

Before final rendering, inspect the actual generated frames. Do not assume successful generation means correct visuals.

Check for:

- Missing characters, objects, assets, or scenes.
- Incorrect or unexpected visual elements.
- Broken compositions, bad cropping, or poor framing.
- Incorrect spelling, captions, or text placement.
- Inconsistent characters, objects, backgrounds, or visual style.
- Scene discontinuity and sequencing errors.
- Corrupted, duplicated, or blank frames.
- Anything that violates the Make Two prompt.

### Correction procedure

1. Identify the affected frame or scene.
2. Investigate the underlying cause.
3. Fix the prompt, asset, script, or generation settings.
4. Regenerate the affected output.
5. Inspect the corrected frames again.

Repeat until the visual requirements are satisfied. Do not approve frames you have not actually examined. Do not proceed with known visual defects. If the available environment cannot display or inspect frames, find an available local inspection method; clearly report any genuine limitation rather than pretending the inspection happened.

## PHASE 5 — FINAL RENDER AND VALIDATION

Only after frame inspection passes, render the complete video.

Verify:

- The file exists and is readable.
- The video is not corrupted or empty.
- Resolution and frame rate are correct.
- Duration is correct.
- Audio is correct where applicable.
- All required scenes are present.
- There are no unexpected blank screens, broken transitions, or rendering artifacts.

Inspect the beginning, middle, and ending of the rendered video. If something is wrong, fix it and render again.

A successful rendering command does not automatically mean the video is correct.

## PHASE 6 — READ THE PUBLISHING DOCUMENTATION

After production, carefully read all relevant publishing documentation. Pay particular attention to:

- `VIDEO_RELEASE_TRANSFER.md`
- `scripts/publish-video-release.sh`
- `scripts/delete-video-release.sh`
- Relevant GitHub Actions workflows.
- Repository-specific transfer and publishing instructions.

Read the actual scripts before executing them. Understand the source repository, destination repository, branch, file structure, transfer procedure, upload procedure, cleanup rules, and recovery procedure.

Follow the existing documented pipeline. Do not invent a different publishing process.

## PHASE 7 — TRANSFER AND UPLOAD

Transfer the completed video to the correct destination repository using the documented procedure.

1. Verify the source video and destination.
2. Transfer the correct file with the required filename and structure.
3. Verify that the destination file exists and is complete.
4. Execute the existing publishing script or documented workflow.
5. Use configured secrets only through their intended secure mechanisms.
6. Verify the actual remote upload.
7. Preserve the original and recovery copy until the destination is verified.

Never expose, print, commit, or copy tokens, credentials, or secrets into logs or tracked files.

The user's instruction authorizes the normal documented video upload. Do not ask for routine confirmation before that already-requested publishing step. However, do not spend money, change account permissions, alter authentication, or perform unrelated external actions without authorization.

If an upload fails, investigate the cause and recover safely.

**An attempted upload is not a successful upload.**

## PHASE 8 — SCHEDULE THE VIDEO

Read the scheduling instructions in the Markdown files carefully.

Determine the intended schedule from the existing documentation and configuration.

Verify:

- Publishing date and time.
- Correct timezone.
- Correct destination.
- Correct workflow and scheduled trigger.
- Workflow enabled status.
- Any required publication metadata.

Do not invent a schedule or silently change existing scheduling rules.

Understand and distinguish between:

1. Video generated.
2. Video rendered.
3. Video uploaded.
4. Video scheduled.
5. Video actually published.

Verify each stage independently. A scheduled workflow does not guarantee successful publication.

## PHASE 9 — AUTONOMOUS ERROR RECOVERY

When something fails, do not immediately stop.

1. Capture the actual error.
2. Inspect relevant logs and outputs.
3. Identify the root cause.
4. Read relevant documentation and scripts.
5. Find the safest correction.
6. Implement the correction.
7. Retry the failed operation when safe.
8. Verify the result.

Do not repeatedly execute failing commands without investigating. Do not destroy working files while attempting repairs.

### If the session disconnects

- Inspect the workspace and existing outputs.
- Recover generated assets and unfinished work.
- Check previous commits and GitHub Actions runs.
- Identify the last successfully completed stage.
- Continue from that stage.
- Avoid regenerating completed work unnecessarily.

An interrupted session does not mean all progress is lost.

## PHASE 10 — RESOURCE MANAGEMENT AND SECURITY

- Avoid unnecessary API calls, duplicate generation, and redundant downloads.
- Reuse existing assets and working tools.
- Preserve valuable outputs and recovery files.
- Keep generated videos, large model weights, caches, and runtime data out of Git unless the project documentation explicitly requires otherwise.
- Keep FreeLLMAPI runtime data, its SQLite database, and encryption key local and excluded by `.gitignore`.
- Never put API keys, OAuth tokens, passwords, encryption keys, cookies, or private credentials in tracked files, prompts, logs, or commits.
- Do not invent provider capabilities, model availability, quotas, credentials, analytics, or successful test results.
- Work in the current Git branch. Do not switch branches or rewrite history unless explicitly instructed.
- Do not perform unrelated destructive actions or delete source/recovery data without authorization.

## PHASE 11 — FINAL VERIFICATION

Before declaring the mission complete, verify every stage with actual evidence.

| Stage | Required evidence |
|---|---|
| Documentation | Relevant Markdown instructions read |
| Make Two | Original prompt located and followed |
| Production | Actual video generated |
| Frame inspection | Frames visually inspected and defects corrected |
| Rendering | Final video validated |
| Transfer | Correct destination file verified |
| Upload | Remote upload verified |
| Scheduling | Schedule and workflow configuration verified |
| Publication | Actual publication verified when the scheduled run occurs |

Never fabricate results. Never mark an unverified stage as successful. If a stage fails, continue troubleshooting whenever possible.

Before finishing, inspect `git diff` and run relevant checks. Preserve existing working behavior and make focused changes.

## PHASE 12 — FINAL REPORT

Do not interrupt production with unnecessary questions or progress reports. Work independently until the task is finished.

At the end, provide a concise report containing:

- Video title.
- Production status.
- Frame inspection status.
- Rendering status.
- Upload status.
- Destination repository.
- Scheduled publishing date and time.
- Timezone.
- Verification evidence.
- Any remaining blockers.

Clearly distinguish successful, failed, and unverified operations. If something genuinely requires external authorization or intervention, explain exactly what is needed and why.

---

# FINAL DIRECTIVE

You own this workflow from beginning to end.

**READ EVERYTHING. UNDERSTAND EVERYTHING. CREATE THE VIDEO. INSPECT THE FRAMES. FIX THE PROBLEMS. RENDER THE VIDEO. UPLOAD IT. SCHEDULE IT. VERIFY EVERYTHING.**

Do not abandon the task halfway. Do not pretend something worked when it did not. Do not waste resources repeating completed work. Do not ask me to do things you can do yourself.

**DON'T ASK ME. DON'T TAKE MY ALLOWANCE. DO IT YOURSELF.**
