---
name: analytics-reviewer
description: Reads content-log.csv to identify top-performing pillars, hooks, and topics. Generates a weekly performance briefing with sequel recommendations and pillar weighting for the upcoming batch.
---

# Analytics Reviewer

## Purpose
Analyze historical performance data from `tracker/content-log.csv` and produce an actionable briefing that guides this week's content selection. Identify patterns, not just top numbers.

## Input
- `csv_path`: `tracker/content-log.csv` (default)
- `lookback_weeks`: How many weeks of data to analyze (default: 4, or all available if < 4)

## Performance Metrics (from CSV columns)

| Column | Interpretation |
|--------|---------------|
| `completion_rate` | % of viewers who watched to end — primary quality signal |
| `saves` | Absolute saves count — indicates reference value |
| `pillar` | Content category |
| `hook_line` | First line of video |
| `notes` | Manual annotations from poster |

## Analysis Logic

### Step 1: Rank by Completion Rate
Sort all rows with `status = "posted"` by `completion_rate` descending.  
Top 3 = Winners. Bottom 3 = Underperformers (note but don't over-weight).

### Step 2: Rank by Saves
Saves indicate "I want to come back to this." High saves + high completion = evergreen content worth sequeling.

### Step 3: Pillar Performance Aggregate
Average completion rate and saves per pillar. Identify:
- **Leader pillar:** Highest avg completion
- **High-save pillar:** Highest avg saves (even if completion is mid)
- **Underperforming pillar:** Lowest across both metrics

### Step 4: Hook Pattern Analysis
Look at hook lines of top 5 performers. Identify pattern:
- Data/number hooks vs. counterintuitive statement hooks vs. identity hooks
- Report which type is landing with REMNANT audience

### Step 5: Topic Gap Analysis
Which pillars haven't been posted in 2+ weeks? Flag for inclusion in next batch.

## Output Format

```
# REMNANT WEEKLY ANALYTICS BRIEFING
# Generated: [DATE]
# Data range: [START DATE] — [END DATE] ([N] videos)

---

## TOP 3 PERFORMERS
1. "[hook line]" — [pillar] — [completion_rate]% completion, [saves] saves
2. "[hook line]" — [pillar] — [completion_rate]% completion, [saves] saves  
3. "[hook line]" — [pillar] — [completion_rate]% completion, [saves] saves

## PILLAR RANKINGS (avg completion rate)
1. [Pillar] — [X]% avg completion, [N] avg saves
2. [Pillar] — ...
3. [Pillar] — ...
4. [Pillar] — ...
5. [Pillar] — ...

## HOOK PATTERN WINNER
[Pattern type] hooks are outperforming. Example: "[best hook line]"
Recommendation: Lead with [pattern] hooks in [N] of 7 videos this week.

## RECOMMENDED SEQUEL TOPICS
Based on top performers, these sequel topics are indicated:
- "[Topic from top performer] — Part 2: [specific angle]"
- "[High-save topic] — Follow-up with [data update or mechanism detail]"

## PILLAR WEIGHTING FOR THIS WEEK
Distribute 7 videos as follows (adjusted for performance + gap-filling):
- Protocol Science: [N] videos
- Supplement Truth: [N] videos
- Body Recomp: [N] videos
- Mental Architecture: [N] videos
- Protocol Log: 1 video (always 1 per week)

## PILLAR TO DOUBLE DOWN ON
[Pillar name] — [one sentence rationale]

## WATCH LIST (underperformers to deprioritize or retool)
- [Pillar or hook type]: [brief note on what's not landing]

---
Briefing ready. Pass to weekly-batch for topic selection.
```

## Execution Instructions

1. Read `tracker/content-log.csv`
2. Filter to rows where `status` is `posted` — ignore `generated` or `approved`
3. If fewer than 7 posted videos exist: note "Insufficient data for full analysis — using available [N] videos. All pillars weighted equally."
4. Run the 5-step analysis
5. Output the full briefing to stdout
6. Return: `leader_pillar`, `pillar_weights` dict, `top_performers` list, `hook_pattern` string — for use by weekly-batch

## When No Data Exists (first run)

Output:
```
# REMNANT ANALYTICS BRIEFING — WEEK 1
# No performance data yet. Using default pillar distribution.

PILLAR WEIGHTING:
- Protocol Science: 3 videos (lead pillar for new account — establishes authority)
- Supplement Truth: 1 video
- Body Recomp: 1 video  
- Mental Architecture: 1 video
- Protocol Log: 1 video

HOOK RECOMMENDATION: Use data/number hooks for first batch to establish credibility.
```
