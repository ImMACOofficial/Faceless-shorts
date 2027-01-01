# Temporary GitHub Release video transfer

This is a fallback transport for the Faceless Shorts workflow when Zapier cannot read a
Codespace-local MP4 and the Google Drive connector's direct-file route is unavailable.

## Safety model

- Main repository: `ImMACOofficial/Faceless-shorts` remains public/private according to its existing setting; this workflow does not change it.
- Video-only repository: `ImMACOofficial/temp-videos` must be a separate **public** repository containing no source code, credentials, or private data.
- Only the MP4 is attached to a GitHub Release. The video is publicly downloadable until the release is deleted.
- The token is stored only as the Codespaces secret `VIDEO_TOKEN`; never put it in a file, command history, workflow log, or commit.
- The upload script refuses to publish unless the target repository reports public visibility.

## One-time GitHub setup

1. Create `ImMACOofficial/temp-videos` on GitHub as **Public**, and initialize it with a README.
2. In Settings → Developer settings → Personal access tokens → Fine-grained tokens, create a token restricted to `temp-videos` only, with **Contents: Read and write**.
3. In `ImMACOofficial/Faceless-shorts`, open Settings → Secrets and variables → Codespaces → New repository secret. Name it `VIDEO_TOKEN`; paste the token as its value.
4. Stop and restart the Codespace so the secret is available in its environment.
5. Do not add this token to Actions secrets unless a GitHub Actions workflow is explicitly changed to use it.

## Publish an MP4

From the Codespace repository root:

```bash
bash scripts/publish-video-release.sh "$HOME/faceless-shorts/PROJECT/renders/VIDEO.mp4"
```

The script prints:
- `RELEASE_TAG=...`
- `VIDEO_DOWNLOAD_URL=https://github.com/ImMACOofficial/temp-videos/releases/download/...`

Copy the exact `VIDEO_DOWNLOAD_URL` into the Zapier action's actual file/video URL field. Use the Google Drive **Upload File** action if a Drive copy is required, and YouTube **Upload Video** for YouTube. Do not map the URL into a text-file or description field. Confirm the Zapier actions accept/download the MP4 and inspect their results.

## Cleanup

Only after all required downstream uploads have succeeded **and YouTube processing is confirmed**, run:

```bash
bash scripts/delete-video-release.sh RELEASE_TAG
```

The cleanup script validates the tag format and deletes only the specified release. If any downstream step fails or YouTube is still processing, keep the release so the asset remains available for retry.

## Troubleshooting

- `VIDEO_TOKEN is not set`: check the Codespaces secret name and restart the Codespace.
- `HTTP 404/403` from GitHub: verify the repo exists, token is restricted to that repo, and Contents permission is Read and write.
- `not public`: check that the dedicated video repository is Public.
- Missing asset URL after release creation: keep the release for recovery; inspect it in GitHub Releases rather than deleting it.
- Never paste token values into chat or logs. Share only the exact non-secret error text.
