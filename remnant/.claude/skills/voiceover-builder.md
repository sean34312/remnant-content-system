---
name: voiceover-builder
description: Takes a REMNANT script and formats it for ElevenLabs MCP submission — clean spoken text with SSML pause markers, pacing notes, and tone guidance matching REMNANT voice.
---

# Voiceover Builder

## Purpose
Convert a REMNANT video script into a clean, ElevenLabs-ready voiceover text. The REMNANT voice is: measured, direct, slightly gravelly, authoritative without aggression. No breathless delivery. Pauses are content.

## Input
- `script_file`: Path to the .md script file
- `voice_id`: ElevenLabs voice ID for REMNANT_V1 (set at project config time)
- `output_format`: `mp3_44100_128` (default)

## Voice Characteristics for REMNANT_V1

When setting up ElevenLabs voice, target these settings:
- **Stability:** 0.75 (consistent, not robotic)
- **Similarity Boost:** 0.80
- **Style:** 0.20 (understated, not expressive)
- **Speaker Boost:** enabled
- **Model:** `eleven_multilingual_v2` or `eleven_turbo_v2_5`

Voice description for cloning/selection: *"Male, 35–45 apparent age, baritone, measured pacing, slight gravel in mid-range, no vocal fry, no upward inflection, military or clinical cadence without coldness"*

## Text Formatting Rules for ElevenLabs

1. **Strip all markdown** — no asterisks, headers, hyphens
2. **Convert timing markers to pauses** — use `<break time="0.8s"/>` for medium pause, `<break time="1.5s"/>` for long pause
3. **Emphasis via SSML** — use `<emphasis level="moderate">word</emphasis>` sparingly (1–2 per script max)
4. **Numbers spoken out** — "23" → "twenty-three", percentages → "thirty percent"
5. **Acronyms spaced** — "TRT" → "T-R-T" for correct pronunciation
6. **Sentence ends** — add `<break time="0.5s"/>` after every sentence in the body
7. **Hook** — no pause before it. Start cold.
8. **CTA** — add `<break time="1.2s"/>` before CTA line

## Output Format

```
# VOICEOVER SCRIPT — [TOPIC SLUG]
# Voice: REMNANT_V1
# Estimated Duration: [X] seconds
# ElevenLabs Model: eleven_turbo_v2_5

---

[FULL SSML-FORMATTED TEXT READY FOR API SUBMISSION]

---

# ElevenLabs API Call

curl -X POST https://api.elevenlabs.io/v1/text-to-speech/[VOICE_ID] \
  -H "xi-api-key: $ELEVENLABS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "text": "[ESCAPED SSML TEXT]",
    "model_id": "eleven_turbo_v2_5",
    "voice_settings": {
      "stability": 0.75,
      "similarity_boost": 0.80,
      "style": 0.20,
      "use_speaker_boost": true
    }
  }' \
  --output content/voiceovers/[YYYY-MM-DD]_[topic-slug].mp3
```

## Pacing Notes (include as comments in output file)

- Hook: deliver at 90% normal pace — let it land before the body begins
- Body data points: slow to 80% — numbers need space to register
- Body transitions: normal pace
- CTA: 85% pace — deliberate, not rushed

## SSML Example Transformation

**Raw script line:**
> "Most men never figure out why their discipline keeps failing. They think it's willpower. It's not. It's cortisol."

**Formatted for ElevenLabs:**
```xml
Most men never figure out why their discipline keeps failing.<break time="0.5s"/> They think it's willpower.<break time="0.5s"/> It's not.<break time="0.8s"/> It's cortisol.
```

## Execution Instructions

1. Read the script file
2. Extract only HOOK, BODY, and CTA text — skip headers, timing markers, disclaimers (disclaimers go in on-screen text, not voiceover)
3. Apply all formatting rules
4. Generate the curl command with correct voice ID and output path
5. If running live: execute curl, save .mp3 to `content/voiceovers/`
6. Log voiceover filename to `tracker/content-log.csv` in `voiceover_file` column
7. Return formatted text and curl command

## MCP Submission Alternative

If ElevenLabs MCP is connected via Composio, use the MCP tool instead of curl:

```
elevenlabs_tts(
  text="[SSML TEXT]",
  voice_id="[REMNANT_V1_ID]",
  model_id="eleven_turbo_v2_5",
  output_path="content/voiceovers/[YYYY-MM-DD]_[topic-slug].mp3"
)
```
