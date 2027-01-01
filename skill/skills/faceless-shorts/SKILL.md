---
name: "faceless-shorts"
description: "Make narrated faceless YouTube Shorts / TikToks / Reels in code with a free local AI voice and word-synced captions. Six styles: Deep Dive 3D, Night File 3D, Inside Out, Stick Story, Paper Atlas, Tall Tale 3D. Use for any faceless short, what-if explainer, mystery, history or storytime video, or when the user says MAKE VIDEO. Can upload to YouTube through Zapier when asked."
---

# Faceless Shorts

You make a finished vertical short from a topic: script, voice, word-synced captions, animated shots, sound and
music, rendered to MP4. **Everything is code**: canvas drawing, headless Chrome capture, ffmpeg, a local Kokoro voice,
local Whisper word timing, numpy sound. No AI images or video, no API keys, no credits.
`SKILL` = the folder this file is in. Projects live in `~/faceless-shorts/<short-name>/`.

| style | what it makes | length · aspect |
|---|---|---|
| **Deep Dive 3D** `deep-dive` | the flagship, Zack D. Films-like: sculpted 3D people in sunlit sets, glowing x-ray bodies, camera journeys through blood vessels, shallow focus. "What happens if…?" body and science | 30-45 s · 9:16 |
| **Night File 3D** `night-file` | unsolved mysteries / true crime: dark 3D places with one light, faceless people (the subject glows red), typewriter dates, case-file inserts | 30-45 s · 9:16 |
| **Inside Out** `inside-out` | flat 2D "What happens if…?" explainer: a simple hero, x-ray cutaways, bold 1-3 word captions, punchy cuts | 25-40 s · 9:16 |
| **Stick Story** `stick-story` | "What would you do if…?" survival steps: stick people with acting eyes, flat rooms day/night, gold step cards | 30-45 s · 9:16 |
| **Paper Atlas** `paper-atlas` | history in cut paper: parchment maps, crimson routes, gold date ribbons, period figures | 30-45 s · 9:16 |
| **Tall Tale 3D** `tall-tale` | funny true stories: flat 2D cartoon people (big round heads, ink outlines) acting in a sunny 3D small-town world, camera always moving, one-word captions | 40-60 s · 9:16 |

Which style: body / health / science "what happens if" → **Deep Dive 3D** (or **Inside Out** for a lighter, faster 2D
look) · creepy, unexplained, true crime, "this happened in 1971" → **Night File 3D** · survival, life hacks, "here's what
you do" → **Stick Story** · a historical event, "how X happened" → **Paper Atlas** · a funny or clever true story, a con, a loophole, "this guy did X" → **Tall Tale 3D**. If it isn't obvious, ask once.

Each style = `styles/<style>/style-sheet.png` (the look in one image, drawn by the style's own code) + `STYLE.md` (the rules + the engine manual) +
`example/` (a complete project that renders as-is). **Read the style's STYLE.md in full before planning.**

## The user's standing rules (these override any STYLE.md)
**Style.** The user chooses the style. If they haven't named one, show the style sheets (`styles/*/style-sheet.png`) and ask, except under MAKE VIDEO. Keep the chosen style's normal look.

**Captions.** Put them higher so YouTube's channel name never covers them: in `src/core/captions.js` use `CAP = { y: 1215, size: 122, maxW: 860 }` (the same height in every style). Keep key action above y 1080 where possible, and check every frame.

**Camera.** No zoom in or out: remove the punch-in and slow push in `src/main.js`. Shake only on the one or two biggest impacts, small (about 8 px or less) and fading fast.

**Animation.** Make it smooth and lively: ease between poses, blink, breathe, tilt the head, move the mouth with the voice, and pop or slide new items in.

**Drawing checks.** Squeezed-shut eyes point inward (> <). Anatomy is slim and realistic (for example a thin ringed windpipe). Real-world scenes have a home or fitting background. Show the character's body, not a floating head, including impact shots. Hands and arms must clearly do the action (pinching a nose, sneezing into an elbow), with outlines where skin crosses skin.

**Control.** Upload only when the user asks (MAKE VIDEO counts). If they say wait or don't, stop at once. Delete or remake a video only when asked.

## MAKE VIDEO shortcut
When the user says MAKE VIDEO, make and publish ONE Short. That message approves the upload: skip questions, intake and "Build it?".
1. Run setup and selftest if needed. Pick a trending science, space, body, history, survival or "what if" topic that isn't already on the channel or in the Drive folder. The channel is about education.
2. Use the style they named; if none, Inside Out, Stick Story or Paper Atlas. Voice `am_michael`, built-in music, original script of about 100 words, 30-40 s, hook question, twist, looping last line. Check facts and list sources in `script.json`. No copyrighted footage, characters, logos or music.
3. Do full QA on every contact sheet frame and fix all problems.
4. If the MP4 is over 3 MB, compress it to under 3 MB (two-pass ffmpeg, video about 500k, audio 128k).
5. Upload with section 5b. Title under 60 characters ending in #shorts; 1-2 sentence description plus 3-5 hashtags; 5 tags; Education or Science & Technology; not made for kids. Upload as private with Publish At set to the next 6 PM Asia/Dhaka (UTC+06:00), which is 12:00 UTC. If Publish At is refused, set that schedule on the uploaded video through the YouTube API.
6. Confirm YouTube processed it. Never upload twice: check the channel before any retry. Report title, YouTube link, Drive link, sources and fixes.
If a step can't be fixed, don't publish an unfinished or unchecked video; say which step failed and why.

## Cloud workspace notes
- Run the Python helper as `bash SKILL/scripts/py ...`.
- If the Whisper download fails, `words.py` spreads words inside each line's time. Tell the user caption timing is estimated.

## 0. First use on a computer
`bash SKILL/scripts/setup.sh` until it prints **All set** (checks Node 22+, ffmpeg, Chrome; builds `~/.faceless-shorts/venv`;
downloads the Kokoro voice ~340 MB and Whisper small.en ~0.5 GB). Install anything missing the free, official way, and ask
before anything that needs a password. Then `bash SKILL/scripts/selftest.sh` must print **SELFTEST PASSED**: open the
contact sheet and clip it names and look at them.

## 1. Intake (ONE message, defaults filled in)
Ask only what's unknown, all at once: topic (or "you pick 3 ideas"), a link to a short whose format they like (optional),
length (default ~30 s), voice (`SKILL/scripts/py SKILL/scripts/voice.py --list`; default `am_michael`), voiceover mode:
**AI voice** (default) · **their own recording** (they record after seeing the script; `words.py --audio`) ·
**captions-only** (no voice yet; `estimate.py`), music (built-in bed · none · their own royalty-free file), end line / handle.
"Just go" = the defaults.

## 2. The plan (ONE screen, then wait)
Show: title · the full narration, one line per cut, with its caption chunks (`WHAT IF *YOU | SWALLOW *GUM?`) · the shot list,
one line each (what we see, what moves, which word it lands on) · new components you'll add to the kit, if any · facts and
their sources. Ask **"Build it?"** and wait.

**Script rules.** Write it the way a person actually talks to a friend: full, flowing sentences with connecting words
("Well,", "where", "but", "so", "which means"), not a list of short caption-like statements. ~90-110 words for 35 s.
**A line is a CUT, not a sentence**: split each sentence into 1-3 lines at natural pauses (commas, "and", "where"), so
the picture changes every 1.5-3.5 s while the voice keeps flowing (voice.py speaks each whole sentence in one pass).
Shape: hook question, then escalation, a myth or surprise, a twist ("but if you…"), a punchy last line that loops.
Write numbers as they're said ("seven"). Read it out loud in your head: if it sounds like captions, rewrite it.
Original writing only: take a format you like, never another creator's script or shots. Every fact is checked against a
reliable source (list them in `script.json` "sources"). Health topics: accurate, no gore, no scary misinformation.

## 3. Build
1. `bash SKILL/scripts/new_video.sh <style> <short-name>` copies the example into `~/faceless-shorts/<short-name>/`.
2. Write `script.json` (lines + caps + gaps; see STYLE.md).
3. Timing: `SKILL/scripts/py SKILL/scripts/voice.py <proj>` then `SKILL/scripts/py SKILL/scripts/words.py <proj>`
   (own recording: `words.py <proj> --audio their.m4a`; captions-only: `estimate.py <proj>`).
4. Rewrite `src/shots.js`: one shot per line (or two for long lines), each placed with `cut(i)` and its key moments on
   words with `Wd('word', line)`. Reuse the kit (`src/core/kit.js`); add new components there, in the style's look.
5. In the project: `node tools/capture.mjs check` (must say CHECK OK) → `node tools/capture.mjs cues` →
   `SKILL/scripts/py tools/mix.py .` → QA (section 4) → `node tools/capture.mjs video renders/<name>.mp4`.
   Iterating on one shot: `node tools/capture.mjs frames review/f "4.2,4.6"` and look.

## 4. QA: never show a frame you haven't looked at
`node tools/capture.mjs sheet review/all.jpg 0.5 10` (a frame every 0.5 s, time-stamped) and read the whole sheet, then key
frames full size. For every frame ask:
- **Does it make sense?** One visual mode per shot: if the body is x-ray, ALL of it is x-ray (no shirt sleeves on an x-ray
  body). Props move with whatever holds them (gum stays in the hand until the hand reaches the mouth). Nothing appears before
  its cause.
- **Does it match the narration at that moment?** The picture changes just before its line; reveals land on their word.
- **Is anything colliding?** Moving things never cross labels, pills, the caption zone (about y 1100-1330) or each other by accident.
- **Captions:** 1-3 words, exactly one yellow word, spelled right, on the word being said, readable on a phone.
- **Style sheet:** only the palette, flat shapes, x-ray views in cyan, danger in red.
- **Sound:** voice clear over the music; effects soft (no harsh ticks or beeps).
Fix, re-render the sheet, re-check. Tell the user what you caught and fixed.

## 5. Deliver
Open the MP4 for the user. Also give: a share copy if > 35 MB (`ffmpeg -i in.mp4 -c:v libx264 -crf 21 -preset slow -c:a aac
-b:a 160k -movflags +faststart share.mp4`), the best cover frame (`capture.mjs frames`), a title, a caption and 5-8 hashtags.
For own-recording mode, also give them the script with each line's timing to read against. Offer one round of precise changes
and re-render only what changed.

## 5b. Publish to YouTube via Zapier (only when the user asks to upload)
**Preferred route (worked in real uploads), when a Google Drive connector is available. Use it instead of step 2's temp host:** copy the MP4 to a simple path with no spaces or `#`; upload it with the Drive connector's `create_file` into the folder "YouTube Videos" (ID `1OjJbejj6WYa792zjRp1DOHgeMd2kwsi-`), named as the video title, with conversion disabled and `base64Content` as `sha256:<hash>:<path>`; run Zapier Google Drive "Find a File" (exact name, that folder); pass the returned `file` value as `video` to YouTube "Upload Video". To delete a video when asked, send DELETE to `youtube/v3/videos` with `id` in the query string parameters.

Call the Zapier tools the way this session exposes them; in Code Mode that is inside `execute` as `tools.zapier.*`.

1. **Connect.** If `list_zapier_skills` has a saved skill for uploading, use it. Otherwise make sure the YouTube app is enabled:
   `discover_zapier_actions({ app: "YouTube" })` → `enable_zapier_action({ selected_api: "YouTubeV4CLIAPI", app_display_name: "YouTube", action: "upload_video" })`.
   If no connection exists yet, `manage_zapier_connections({ selected_api: "YouTubeV4CLIAPI" })` returns a connect URL for the user.
2. **Host the file.** The action's `video` / `thumbnail` params need a URL Zapier's servers can fetch; a local path is silently wrong.
   Put the MP4 on a temp host, in this order (all tested 2026-11-03; on Windows use `curl.exe`):
   - a. **GitHub Release** (user-approved public temporary hosting): follow `VIDEO_RELEASE_TRANSFER.md`. Keep the main repo separate; use the dedicated public video-only repo `ImMACOofficial/temp-videos`, publish with `bash scripts/publish-video-release.sh <video.mp4>`, and give Zapier the exact `VIDEO_DOWNLOAD_URL` printed by the script. The script requires the Codespaces secret `VIDEO_TOKEN`, checks that the destination repo is public, and never prints the token. Delete the release with `bash scripts/delete-video-release.sh <RELEASE_TAG>` only after every required Zapier upload succeeds and YouTube processing is confirmed. The asset is public until deletion.
   - b. **litterbox** (1 h to 72 h expiry, up to 1 GB): `curl -F "reqtype=fileupload" -F "time=1h" -F "fileToUpload=@renders/<name>.mp4" https://litterbox.catbox.moe/resources/internals/api.php` → returns the direct URL as plain text.
   - c. **uguu.se** (about 3 h expiry, good for shorts under 35 MB): `curl -F "files[]=@renders/<name>.mp4" https://uguu.se/upload` → returns JSON; use `files[0].url` (the `d.uguu.se/...` link).
   - d. **catbox** (permanent, no expiry): same call as (a) without `-F "time=1h"`. Public forever, so only with the user's OK.
   - Skip these (verified broken 2026-11-03, don't waste retries): 0x0.st (uploads disabled), tmpfiles.org (link is a viewer page, not the raw file), gofile.io (raw download needs an account token), file.io (curl API redirects to its web app), bashupload.com, temp.sh (dead).
   - **Always verify** the URL before using it: `curl -sSI <url>` must return 200/206 with a video content-type. Never trust a host's JSON without checking.
   - Tell the user this puts their video on a public temp host that expires by itself.
3. **Confirm first.** This writes to the user's real channel, so confirm before executing: title, visibility (private / unlisted / public) and category.
   Resolve `category_id` with `inspect_zapier_actions({ tool_name: "youtube_upload_video", enum_property: "category_id" })` if needed.
   Comedy = 23 (default suggestion for Tall Tale and Deep Dive), Education = 27, Pets & Animals = 15.
4. **Upload.**
   `execute_zapier_write_action({ selected_api: "YouTubeV4CLIAPI", action: "upload_video", tool_name: "youtube_upload_video", params: { video: "<temp URL>", title, description (end it with #shorts), tags: [5-8 hashtags without #], category_id: "23", privacy_status, made_for_kids: false, embeddable: true, notify_subscribers: true, default_language: "en", license: "youtube" } })`
5. **Report.** The result contains `id`; the link is `https://www.youtube.com/watch?v=<id>`. A vertical video of 60 s or less becomes a Short automatically (no extra field).
   Open the local file for the user (`tools.browser.preview({ path: "renders/<name>.mp4" })`) and give the YouTube URL in text. The in-app browser often fails to load youtube.com with ERR_ABORTED; that is not a failed upload.
6. **Thumbnails.** Unlisted uploads don't take a custom thumbnail through this action; offer the saved cover frame if the user later makes the video public.

## Adding a new style (when the user asks)
Make `styles/<new-style>/` with `style-sheet.png`, `STYLE.md` (same sections as Inside Out: look rules, palette, format,
engine/kit map, components, shot anatomy, cue types, QA pitfalls) and a complete `example/`. Copy Inside Out's
`tools/`, `index.html`, `src/main.js`, `src/core/{lib,timing,captions}.js`, then build the new look's kit and shots. The
shared scripts (voice, words, estimate, new_video, selftest) work unchanged. Add a row to the table above and run
`selftest.sh` until every style passes.

## 3D styles (Deep Dive, Night File, Tall Tale)
They render real 3D with three.js in headless Chrome. With a graphics card it's fast and full quality. Without one
(a laptop without GPU acceleration, a cloud sandbox) render with `SOFTWARE_GL=1 QS='&res=0.6&aa=0&shadow=1024'
FPS=24` in front of `node tools/capture.mjs ...` (≈2 s per frame; tell the user the render time up front, run it in the
background, and QA with `sheet review/all.jpg 1 10` first). Their STYLE.md files list the 3D API.

## Never
Generate images or video with AI; spend the user's money or credits; upload to YouTube or any host without the user asking and confirming; copy another creator's script, shots or frames;
overwrite a user's project without asking; ship a frame you haven't looked at.

## 6. SEO workflow (additive extension)
Before the plan in section 2, follow `SEO_WORKFLOW.md` to research the topic and prepare the video's SEO package. Keep all existing production, style, QA, and publishing instructions above unchanged. Add the chosen topic angle, evidence for demand, competitor gap, search-focused title, Shorts-feed title option, description, relevant tags, thumbnail/first-frame concept, and factual sources to the plan. Do not invent search volume, competition scores, view counts, or analytics. vidIQ is optional; if its free credits are unavailable, use manual YouTube autocomplete, YouTube search, and available YouTube Studio data. Keep research notes separate from the narration. After publication, use actual Studio analytics to inform the next topic and hook; never promise a particular view count.

## AXIOMIFT CONTENT ENGINE v2.0

This section integrates AXIOMIFT's channel strategy, topic research, scripting, SEO, metadata, and publishing rules with the production workflow above. The existing style implementations, renderer, voice/caption timing, build process, visual QA, and delivery workflow remain authoritative for production. For AXIOMIFT videos, this section overrides conflicting generic topic, script, title, and metadata guidance. Explicit instructions from the user in the current conversation take precedence.

### Channel strategy and baseline

AXIOMIFT is an educational Shorts channel covering the human body, science, space, and history. Treat these supplied analytics as a dated baseline, not live data: 36 uploads, 23 subscribers, 34,418 lifetime views, about 962 views per video, best video 1,865 views; roughly 9 Shorts/week; 12 likes/video and 1.12% engagement; 90-day views: 31,108 Shorts feed (95.6%), 1,021 search (3.1%), 273 channel page, 13 subscriber views; 30 subscribers gained and 8 lost; top-video average view percentage 42–83%. Existing titles score 93–94/100 in the user's vidIQ model. Refine the established title format rather than rebuilding it.

Prioritize converting feed impressions into completed views and returning viewers. Retention is not assumed to be the only limiter. Do not increase upload volume to solve weak conversion. Recheck YouTube Studio when accessible; never present this baseline as current analytics.

### AXIOMIFT category and style mapping

Keep categories distinct. These mappings take priority over generic style selection for AXIOMIFT:

| Category | Style |
|---|---|
| Science | Inside Out |
| History | Paper Atlas + Tall Tale |
| What If (History) | Tall Tale |
| What If in Movies | Tall Tale adapted to the movie's universe |
| Movies | Tall Tale adapted to the movie's world |

Never use Paper Atlas outside History. The two movie categories are MCU topics only. For movie videos, research the real characters' story facts (role, personality, powers, relationships, arc, and relevant events) from reliable sources and record sources in `script.json`. Do not research or copy their visual designs. Create original stand-in characters in Tall Tale's style and save reusable cast models in `src/core/kit.js`. Narration/title may name the real characters and movie; settings and props may reflect the movie's world. No copyrighted footage, character art, logos, or music.

### Topic selection, demand, repetition, and queue

Before scripting, research the topic and phrasing using the SEO workflow. Use YouTube autocomplete/search, available Studio data, and vidIQ only when accessible. Never invent search volume, competition, view counts, or analytics. If metrics cannot be verified, use `null` and describe the qualitative evidence; do not substitute zero.

- Choose the strongest verified natural search phrase. Compare variants such as “why do we …” and “why does your …”.
- Reject a phrase with measured zero search volume; rephrase around a supported query or reject the topic.
- Prefer competition at or below 70. Above 70 requires an unusually strong visual angle and a stated reason.
- Favor everyday physical experiences, bodily reflexes, sensations, sounds, weather, and visible space phenomena. Avoid abstract academic framing.
- Check the channel catalogue and Drive folder for repeats. Reject near-duplicates unless the angle/mechanism is genuinely different.

Known covered topics: goosebumps, funny bone, hypnic jerks, dizziness on standing, holding in a sneeze, ice cream headaches, breathing out fat, blinking, seashells, spicy food, ear popping, eye-rub lights, doorknob static, onions, ear ringing, eyelid twitching, runny nose when crying, contagious yawning, butterflies in the stomach, pounding heart when scared, hiccups, and stomach growling.

Maintain a queue of the next three topics. The close of each video must promise the next queued topic, and the queue must be updated. If no next topic is supplied, choose an adjacent topic in the same broad category and state it in the package.

### Script structure and writing rules

Target 30–38 seconds and 95–115 spoken words. Use this beat structure:

| Beat | Time | Job |
|---|---|---|
| Hook | 0–3 s | Name a familiar experience and promise a later payoff; withhold the mechanism. |
| Setup | 3–10 s | Raise the stakes or introduce a counter-intuitive detail. |
| Mechanism | 10–24 s | Explain the process concretely, with a named body part/process. Use a number only if verified. |
| Pattern interrupt | about 15 s | Add a reversal, scale shift, or verified number. |
| Payoff | 24–32 s | Deliver the exact payoff promised by the hook. |
| Close | 32–38 s | Name one specific next video. |

Never answer the title question in the first five seconds. Use short, spoken sentences (usually 4–12 words), contractions, and natural rhythm. Keep one central idea. Open with tension, never a greeting. Banned openers: “Hey guys”, “Welcome back”, “In this video”, “Did you know”, “Have you ever wondered”, “Let's talk about”, “Today we're looking at”. Avoid filler such as “basically”, “essentially”, “as we all know”, “it turns out that”, and “interestingly”. Do not bolt a second fact onto the ending.

Every claim must be accurate. Never invent figures, studies, researchers, or percentages. Qualify uncertain explanations and distinguish hypotheses from established facts. Health/body topics explain mechanisms only: no diagnosis, treatment, dosage, cure, medical instruction, claims that symptoms are harmless, or alarmist language. Tone is curious, direct, and conversational, not lecture-like or hype-driven. On-screen text compresses narration rather than duplicating it. Preserve the renderer's 1–3-word caption chunks and one highlighted yellow word per caption.

### Titles and metadata

**Title:** Keep the direct-question format “Why Do/Does …?” or “What If …?”. Under 60 characters including hashtag, title case, question mark, and exactly one final hashtag `#shorts`. Use the strongest verified search phrasing. No extra hashtags, emoji, pipe, unsupported clickbait, or unnecessary numbers.

**Description:** 200–420 characters, no more than two short paragraphs. The first sentence includes the primary search phrase naturally once. Earn the watch without revealing the answer. No keyword stuffing, repeated phrases, link spam, or emoji in prose. Put exactly three relevant hashtags on a separate final line.

**Tags:** 10–14 comma-separated tags, under 500 characters including commas, ordered by importance. Include 2–3 exact topic phrases, 2–3 broad category terms, 2–3 close variants/synonyms, 1–2 audience-intent terms, and one channel term. Use only supported phrases; no zero-volume terms, competitor names, unrelated viral terms, or misleading tags. Tags and hashtags are separate fields.

**Cover/first frame:** Cover text is 2–5 readable words, phrased as a compressed question, not an answer or a verbatim repeat of the hook. The first frame must show motion, a face-adjacent subject, or a visually unusual object; never use a static title card. Keep text high-contrast and clear of the subject. Provide visual cues for every beat.

### Editorial JSON package

For AXIOMIFT editorial planning and SEO, output valid JSON only with exactly these keys. Save this as an editorial package (for example, `content.json`); convert approved content into the renderer's existing `script.json` format during Build. Do not replace the renderer schema.

```json
{
  "topic_check": {
    "approved": true,
    "primary_search_phrase": "",
    "monthly_search_volume": null,
    "competition": null,
    "rejected_reason": null
  },
  "title": "",
  "cover_text": [],
  "script_beats": [
    {"beat": "hook", "timecode": "0:00-0:03", "line": ""},
    {"beat": "setup", "timecode": "0:03-0:10", "line": ""},
    {"beat": "mechanism", "timecode": "0:10-0:24", "line": ""},
    {"beat": "pattern_interrupt", "timecode": "~0:15", "line": ""},
    {"beat": "payoff", "timecode": "0:24-0:32", "line": ""},
    {"beat": "close", "timecode": "0:32-0:38", "line": ""}
  ],
  "full_narration": "",
  "word_count": 0,
  "on_screen_text": [],
  "visual_cues": [],
  "description": "",
  "tags": [],
  "hashtags": [],
  "pinned_comment": "",
  "next_video_promise": "",
  "upload_settings": {
    "format": "shorts",
    "duration_seconds": 0,
    "category_id": "27",
    "default_language": "en",
    "default_audio_language": "en",
    "made_for_kids": false,
    "privacy": "private"
  }
}
```

If `topic_check.approved` is false, return only the `topic_check` object with rejection reason and stop. For unavailable search metrics use `null`, never a fabricated zero. Keep factual sources in the production project's `script.json` `sources` field too.

### Upload and publishing defaults

Vertical 9:16 Shorts; 30–38 seconds, never over 60; target under 40. Category ID `27` (Education); default language/audio language `en`; made for kids `false`; standard YouTube license; embeddable `true`; comments enabled. Add one specific question as the pinned comment. Assign a relevant topic playlist (human body, space, science, history) when the connected action supports it. End screens/cards do not apply. Do not manually add captions when YouTube auto-captions are accurate; burned-in text remains the primary accessibility layer.

Normal publishing slots are 12:00 and 18:00 in Asia/Dhaka. Keep the existing cadence; do not increase volume. For MAKE VIDEO, schedule the next 18:00 slot. For MAKE TWO, use the nearest upcoming 12:00 and 18:00 slots. MAKE THREE requires asking for a third slot. The editorial JSON's `public` value is not permission to publish immediately: follow section 5b's upload, comment, and scheduling safeguards.

Before every upload, verify the connected YouTube channel. The previously observed connection was Curion (@curiomaco); do not assume it is AXIOMIFT or AI-Facts. Never upload twice. Verify processing and scheduling from successful tool results. If comments, pinning, playlists, or scheduling are unsupported, state the exact limitation and do not claim completion. Never use a public temporary host without explicit user approval.

### Shortcut precedence

**MAKE VIDEO** is full approval for one Short, including upload and scheduling: no intake, plan, or “Build it?” confirmation. Choose one eligible topic after demand/repetition checks, use AXIOMIFT category mapping, produce the editorial package, build, inspect every contact-sheet frame, fix and recheck, compress files over 3 MB to under 3 MB as specified above, upload, add the question comment, and schedule for the next 18:00 Asia/Dhaka slot. If any required step fails, do not publish; report the exact failed step/error.

**MAKE TWO** creates two Shorts and schedules the nearest upcoming 12:00 and 18:00 slots. **MAKE THREE** requires the user to specify the third publication time. For ordinary requests, use the existing intake and plan-and-wait workflow. “Wait” or “don't” means stop immediately. Delete or remake only when asked.

### AXIOMIFT self-check

Before approving a package, verify: hook unanswered until after five seconds; payoff after 24 seconds; close names a queued next topic; 95–115 words and 30–38 seconds; facts supported; description includes the primary phrase without spoiling; 10–14 relevant tags under 500 characters; exactly three hashtags including `#shorts`; cover text 2–5 words; first frame immediately communicates the question and has motion/compelling subject; no banned opener, filler, medical advice, or false certainty; topic is distinct from the catalogue; category/style mapping, production QA, and safe publishing rules are followed.

