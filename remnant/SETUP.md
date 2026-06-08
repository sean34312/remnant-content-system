# REMNANT System — Setup Checklist

## What You Need to Provide

### 1. Higgsfield API Key
- Sign up at higgsfield.ai
- Generate API key in account settings
- Set: `export HIGGSFIELD_API_KEY=your_key_here`
- Install CLI: `npm install -g @higgsfield-ai/higgsfield` or use `npx`
- Verify: `npx higgsfield --version`

### 2. ElevenLabs API Key + Voice Setup
- Sign up at elevenlabs.io
- Generate API key in profile settings
- Set: `export ELEVENLABS_API_KEY=your_key_here`
- Create REMNANT_V1 voice:
  - Go to Voice Lab → Add Voice
  - Voice design settings: Stability 0.75, Similarity 0.80, Style 0.20
  - OR clone from a voice sample matching REMNANT spec (baritone, measured, gravelly)
  - Name it "REMNANT_V1"
  - Copy voice ID
- Set: `export REMNANT_VOICE_ID=your_voice_id_here`

### 3. Google Sheets (Optional — for batch report upload)
- Create sheet using structure in `tracker/google-sheets-structure.md`
- Enable Google Sheets API in Google Cloud Console
- Create service account credentials
- Set: `export GOOGLE_SHEETS_ID=your_sheet_id`
- Set: `export GOOGLE_APPLICATION_CREDENTIALS=path/to/credentials.json`

---

## Important: Higgsfield Must Run From Your Local Machine

The Higgsfield API does not allowlist cloud container IPs. All `higgsfield generate`
commands must be run from your **local machine**. Scripts are fully written and ready.

```bash
# Install CLI on your local machine
npm install -g @higgsfield/cli

# Write credentials directly (no browser auth needed)
mkdir -p ~/.config/higgsfield
echo '{"access_token":"c6add1ed-e7fc-42a9-80ab-2545bfaabe23","refresh_token":"8e9717404536e4c9c28561576d5c62196f7a9119813c6a5b7788080587a5720e"}' \
  > ~/.config/higgsfield/credentials.json

# Verify auth
higgsfield auth token          # prints client ID — confirmed working

# Check video model names (needed to update all-week1-prompts.sh)
higgsfield model list --video

# Submit all 7 Week 1 visuals
bash remnant/content/visuals/all-week1-prompts.sh
```

---

## One-Time Setup Sequence

```bash
# 1. Set environment variables
export ELEVENLABS_API_KEY=
export REMNANT_VOICE_ID=
export GOOGLE_SHEETS_ID=

# Higgsfield: uses credentials file above, no env var needed

# 2. Higgsfield CLI already installed — see section above

# 3. Test Higgsfield connection (local machine only)
higgsfield model list --video   # list models, note the soul/cinema model IDs
higgsfield generate create <soul-model-id> \
  --prompt "Cinematic dark gym interior, 4am, single overhead light source, close-up of hands wrapping wrists with athletic tape, desaturated, no faces visible, 9:16 aspect ratio, photorealistic" \
  --aspect-ratio "9:16" \
  --duration 5 \
  --json

# 4. Test ElevenLabs connection
curl -X POST https://api.elevenlabs.io/v1/text-to-speech/$REMNANT_VOICE_ID \
  -H "xi-api-key: $ELEVENLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "text": "Most men never figure out why their discipline keeps failing. Here is what the research actually shows.",
    "model_id": "eleven_turbo_v2_5",
    "voice_settings": {"stability": 0.75, "similarity_boost": 0.80, "style": 0.20, "use_speaker_boost": true}
  }' \
  --output remnant/content/voiceovers/elevenlabs-test.mp3
echo "Test voiceover saved to remnant/content/voiceovers/elevenlabs-test.mp3"

# 5. Submit Week 1 visual jobs
cd remnant && bash content/visuals/all-week1-prompts.sh

# 6. Submit Week 1 voiceover jobs (run curl from each voiceover .txt file)
```

---

## Manual Batch Trigger (outside Sunday schedule)

```bash
claude -p "Run the REMNANT weekly batch now" --skill weekly-batch --cwd /path/to/remnant
```

Or from within a Claude Code session in the `/remnant` directory:
```
/weekly-batch
```

---

## Sunday Schedule Activation

The routine is defined in `remnant/.claude/routines/sunday-batch.json`.

To activate in Claude Code on the web:
1. Open Claude Code at code.claude.ai
2. Open this repository
3. Go to Settings → Routines
4. Enable "REMNANT Sunday Batch"
5. Confirm timezone is set to America/Los_Angeles

---

## File Location Reference

| Asset Type | Location | Naming Convention |
|------------|----------|-------------------|
| Scripts | `content/scripts/` | `YYYY-MM-DD_pillar-slug_topic-slug.md` |
| Visual prompts | `content/visuals/` | `YYYY-MM-DD_topic-slug_prompt.txt` |
| Visual job IDs | `content/visuals/` | `YYYY-MM-DD_topic-slug_job-id.txt` |
| Voiceover scripts | `content/voiceovers/` | `YYYY-MM-DD_topic-slug_voiceover.txt` |
| Voiceover audio | `content/voiceovers/` | `YYYY-MM-DD_topic-slug.mp3` |
| Completed videos | `content/completed/` | `YYYY-MM-DD_topic-slug_FINAL.mp4` |
| Batch reports | `content/completed/` | `batch-report-YYYY-MM-DD.md` |
| Performance log | `tracker/` | `content-log.csv` |

---

## Weekly Manual Steps (after Sunday batch)

1. Review 7 scripts → mark approved in CSV
2. Check Higgsfield job status → download completed visuals
3. Review voiceover audio → note any re-generation needed
4. Assemble in CapCut or DaVinci (visuals + voiceover + hook text overlay)
5. Add REMNANT watermark (small, bottom corner)
6. Export 9:16 MP4
7. Schedule posts: TikTok Creator Studio or Later
8. After posting: log completion rate, saves, views back to CSV
