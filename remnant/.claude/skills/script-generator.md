---
name: script-generator
description: Generates a complete 45–75 second REMNANT video script given a content pillar and optional topic hint. Enforces brand voice, hook structure, and CTA format.
---

# Script Generator

## Purpose
Given a pillar name and topic hint, produce one complete REMNANT video script. No improvisation on voice or tone — match the brand operating manual in CLAUDE.md exactly.

## Input
- `pillar`: One of [protocol-science | supplement-truth | body-recomp | mental-architecture | protocol-log]
- `topic`: Specific topic string (e.g., "TRT at 25", "BPC-157 vs TikTok claims")
- `week_number`: Integer — used for protocol-log series numbering
- `affiliate`: true/false — whether affiliate disclosure is needed

## Output Format

Save to: `content/scripts/YYYY-MM-DD_[pillar-slug]_[topic-slug].md`

```
---
date: YYYY-MM-DD
pillar: [pillar name]
topic: [topic string]
estimated_duration: [seconds]
affiliate: [true/false]
---

# HOOK (0:00–0:02)
[One line. No question. Counterintuitive or data-backed. Creates pattern interrupt.]

# BODY (0:02–[X]:XX)
[Paragraph-by-paragraph breakdown with timing markers every ~10 seconds.
One insight only. No tangents. Use mechanism, numbers, study references.
Write for audio — short sentences, natural pauses.]

## Timing Markers
- [0:02] — Opening claim / thesis
- [0:12] — Mechanism or data point 1
- [0:22] — Mechanism or data point 2
- [0:35] — Practical application or what this means for the viewer
- [0:50] — Reinforcement / emotional close

# CTA (final 3–5 seconds)
[One of: "Save this." / "Link in bio." / "Week [N] drops [day]."]

# DISCLAIMER (if pillar = protocol-science)
"This is not medical advice. Consult your physician before starting any protocol."

# AFFILIATE DISCLOSURE (if affiliate = true)
"Affiliate link in bio — I earn a commission if you buy."
```

## Voice Rules (enforce these, no exceptions)
- No exclamation points in body copy
- No "you need to" — use "most men" or declarative statements
- No hype verbs: "crush," "destroy," "dominate," "hack"
- No second-guessing mid-script — one tone throughout
- Sentences: 8 words or fewer preferred. Never more than 15.
- No rhetorical questions as the hook

## Example Hook Lines by Pillar

**Protocol Science:** "Most men get their TRT dose wrong on week one."  
**Supplement Truth:** "The study everyone cites for this supplement is 23 years old."  
**Body Recomp:** "You can lose muscle while eating at maintenance. Here's when."  
**Mental Architecture:** "Discipline doesn't fail because you're weak. It fails because of cortisol."  
**Protocol Log:** "Week [N]. Starting numbers. No spin."

## Execution Instructions

1. Read CLAUDE.md brand rules before generating
2. Write HOOK first — do not start with body
3. Develop BODY with timing markers — aim for 45–60 seconds of audio (roughly 110–150 words of spoken content at measured pace)
4. Write CTA — pick the one that matches pillar and content type
5. Add DISCLAIMER if protocol-science pillar
6. Add AFFILIATE DISCLOSURE if affiliate = true
7. Save file to correct path
8. Output the script to stdout and return the filename
