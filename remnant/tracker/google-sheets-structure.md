# REMNANT Google Sheets — Content Tracker Structure

## Sheet 1: Batch Log
Receives Sunday batch report data automatically.

| Column | Header | Type | Notes |
|--------|--------|------|-------|
| A | Date | Date | YYYY-MM-DD |
| B | Week | Number | Integer week number |
| C | Videos Generated | Number | Count (always 7) |
| D | Visual Jobs Submitted | Number | Count of Higgsfield submits |
| E | Voiceovers Submitted | Number | Count of ElevenLabs submits |
| F | Batch Status | Text | generated / partial / failed |
| G | Report File | Text | Filename of batch report |
| H | Notes | Text | Any batch-level notes |

## Sheet 2: Video Tracker
One row per video. Source of truth for status.

| Column | Header | Type | Notes |
|--------|--------|------|-------|
| A | Date | Date | Production date |
| B | Week | Number | Week number |
| C | Pillar | Text | Content pillar |
| D | Topic | Text | Full topic string |
| E | Hook Line | Text | First line of script |
| F | Script File | Text | Path to .md file |
| G | Visual Job ID | Text | Higgsfield job ID |
| H | Visual Status | Text | pending / processing / complete |
| I | Voiceover File | Text | Path to audio file |
| J | Voiceover Status | Text | pending / complete |
| K | Status | Text | generated / approved / assembled / posted |
| L | Post Date | Date | Actual date posted |
| M | Platform | Text | TikTok / Reels / Both |
| N | Completion Rate | Number | % (manual entry after posting) |
| O | Saves | Number | Count (manual entry) |
| P | Views | Number | Count (manual entry) |
| Q | Notes | Text | Any per-video notes |

## Sheet 3: Performance Dashboard
Formulas-based view. Auto-calculates from Video Tracker.

**Cells to configure:**
- B2: `=AVERAGEIF('Video Tracker'!C:C,"Protocol Science",'Video Tracker'!N:N)` — Avg completion, protocol science
- B3: `=AVERAGEIF('Video Tracker'!C:C,"Supplement Truth",'Video Tracker'!N:N)` — Avg completion, supplement truth
- B4: `=AVERAGEIF('Video Tracker'!C:C,"Body Recomp",'Video Tracker'!N:N)`
- B5: `=AVERAGEIF('Video Tracker'!C:C,"Mental Architecture",'Video Tracker'!N:N)`
- B6: `=AVERAGEIF('Video Tracker'!C:C,"Protocol Log",'Video Tracker'!N:N)`
- D2: `=INDEX('Video Tracker'!E:E,MATCH(MAX('Video Tracker'!N:N),'Video Tracker'!N:N,0))` — Top performing hook

## Sheet 4: Weekly Analytics Briefing
Paste or import the analytics-reviewer output here each Sunday.

---

## Setup Instructions

1. Create a new Google Sheet named "REMNANT Content System"
2. Create the 4 tabs above
3. Copy the Spreadsheet ID from the URL: `docs.google.com/spreadsheets/d/[SPREADSHEET_ID]/edit`
4. Add to environment: `GOOGLE_SHEETS_ID=[SPREADSHEET_ID]`
5. Authorize Google Sheets API access in your Google Cloud project
6. Sunday batch routine will auto-append to Sheet 1 (Batch Log) on completion
