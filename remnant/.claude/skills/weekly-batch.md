---
name: weekly-batch
description: Master orchestrator skill. Runs the full REMNANT weekly content pipeline — analytics review, topic selection, script generation, visual prompt generation, voiceover formatting, logging, and summary report output.
---

# Weekly Batch Orchestrator

## Purpose
Run the complete REMNANT content production pipeline for one week. Produces 7 ready-for-review videos (scripts + visual prompts + voiceover scripts). Logs everything. Outputs a Sunday batch report.

## Trigger
- **Scheduled:** Sunday 6:00am Pacific via `sunday-batch.json`
- **Manual:** `claude -p "Run weekly-batch" --skill weekly-batch`
- **Forced topics:** Pass `--topics "[comma-separated topic list]"` to bypass analytics selection

## Required Environment Variables
```
ELEVENLABS_API_KEY=
HIGGSFIELD_API_KEY=
GOOGLE_SHEETS_ID=        # for summary upload
```

## Pipeline Steps

---

### STEP 1 — Load Performance Data
```
Read tracker/content-log.csv
Count posted videos → determine if analytics data is sufficient
```

---

### STEP 2 — Run Analytics Review
```
Invoke: analytics-reviewer skill
Input: tracker/content-log.csv, lookback_weeks=4
Output: 
  - leader_pillar
  - pillar_weights (dict: pillar → count)
  - top_performers (list of hook lines)
  - hook_pattern (string)
  - recommended_sequels (list)
```

---

### STEP 3 — Select 7 Topics

Using pillar_weights from analytics-reviewer, select 7 topics:
- If `--topics` flag provided: use those topics exactly (map to pillars automatically)
- Otherwise: generate topic selection based on:
  1. Recommended sequels from analytics (if high-confidence)
  2. Pillar weighting from analytics
  3. Topic freshness (no repeat topics within 4 weeks — check CSV)
  4. Protocol Log is always included (always Week N)

Output: 7 topic objects, each with:
```json
{
  "position": 1,
  "pillar": "protocol-science",
  "topic": "What nobody tells you before starting TRT at 25",
  "hook_hint": "data-driven",
  "affiliate": false,
  "week_number": null
}
```

---

### STEP 4 — Generate 7 Scripts

For each topic (run sequentially, not parallel — preserve order):
```
Invoke: script-generator skill
Input: pillar, topic, week_number (if protocol-log), affiliate flag
Output: script .md file saved to content/scripts/
Capture: script_file path
```

After all 7: confirm all files exist in content/scripts/

---

### STEP 5 — Generate 7 Visual Prompts

For each script (can describe parallel execution):
```
Invoke: visual-prompt-builder skill
Input: script_file, pillar, model selection
Output: shell command string + job-id txt file path
Action: Execute Higgsfield CLI command
Capture: visual_job_id (from output or txt file)
```

If Higgsfield CLI unavailable: save prompt to `content/visuals/[slug]_prompt.txt` with status `pending-api-key`

---

### STEP 6 — Generate 7 Voiceover Scripts

For each script:
```
Invoke: voiceover-builder skill  
Input: script_file, voice_id=REMNANT_V1
Output: formatted SSML text + curl command
Action: Submit to ElevenLabs (if API key present) OR save formatted text to content/voiceovers/[slug]_voiceover.txt
Capture: voiceover_file path
```

If ElevenLabs unavailable: save formatted script to `content/voiceovers/` with status `pending-api-key`

---

### STEP 7 — Log to content-log.csv

For each of the 7 videos, append a row:
```csv
[date],[week_number],[pillar],[hook_line],[script_file],[visual_job_id],[voiceover_file],generated,,,
```

Status = `generated` — never `ready to post` without human approval.

---

### STEP 8 — Output Sunday Batch Report

Print to stdout and save to `content/completed/batch-report-[YYYY-MM-DD].md`:

```markdown
# REMNANT WEEKLY BATCH REPORT
**Date:** [DATE]
**Week:** [WEEK NUMBER]
**Run time:** [HH:MM:SS]
**Status:** All 7 scripts generated | [N]/7 visuals submitted | [N]/7 voiceovers submitted

---

## THIS WEEK'S 7 VIDEOS

| # | Pillar | Topic | Hook | Script | Visual Job | Voiceover | Status |
|---|--------|-------|------|--------|------------|-----------|--------|
| 1 | [pillar] | [topic] | "[hook]" | [file] | [job_id] | [file] | generated |
...

---

## ANALYTICS DIRECTION
**Leader pillar this week:** [pillar]
**Hook pattern performing:** [pattern]
**Recommended for next week:** [sequel topic hints]

---

## APPROVAL REQUIRED
Review each script in content/scripts/ before marking as "ready to post."
Update status column in tracker/content-log.csv to "approved" for each approved video.

To mark approved (example):
Edit tracker/content-log.csv → change "generated" to "approved" in row [N]

---

## ESTIMATED PRODUCTION TIMELINE
- Higgsfield visual generation: 15–30 min per video (processing async)
- ElevenLabs voiceover: 2–5 min per video
- Manual assembly in CapCut/DaVinci: [N] hours estimated
- Target post window: [DATE+2] through [DATE+8]

---
*REMNANT batch complete. Awaiting approval.*
```

---

## Error Handling

| Error | Action |
|-------|--------|
| CSV not found | Create new CSV with headers, run as Week 1 |
| Higgsfield API key missing | Save prompts as .txt, mark status `pending-visual` |
| ElevenLabs API key missing | Save SSML scripts as .txt, mark status `pending-voice` |
| Script generation fails | Log error, skip to next, continue batch — report failures in summary |
| All 7 fail | Abort, output error report |

## Post-Run Checklist (output at end of report)
- [ ] Review all 7 scripts in content/scripts/
- [ ] Check Higgsfield job IDs for completion (run: `npx higgsfield status --job-id [ID]`)
- [ ] Download completed visuals when ready
- [ ] Review voiceover audio files
- [ ] Assemble in video editor (CapCut or DaVinci Resolve)
- [ ] Mark approved videos in content-log.csv
- [ ] Schedule posts (TikTok: Tue/Thu/Sat preferred, Reels: Mon/Wed/Fri)
