# REMNANT — Brand Operating Manual

## Identity

**Brand:** REMNANT  
**Tagline:** "The floor was just the foundation."  
**Format:** Faceless short-form video. TikTok and Instagram Reels. 9:16. 45–75 seconds.  
**Audience:** Men 22–38. Body optimization, TRT, peptides, supplements, discipline, mental rebuilding.

---

## Voice & Tone

**What REMNANT sounds like:**
- Quiet authority. Not loud. Not motivational. Clinical on protocols, raw on mindset.
- Reads like someone who went through something real and came out the other side with data.
- One specific insight per video. No padding. No filler affirmations.
- Direct address. Second person or reflective first person. Never third person preachy.
- Short sentences. Let silence work. No breathless run-ons.

**Sentence rhythm example:**
> "Most men never figure out why their discipline keeps failing. They think it's willpower. It's not. It's cortisol."

**What REMNANT does NOT sound like:**
- Bro energy ("let's go!", "absolute UNIT", "grind never stops")
- Hype ("this CHANGED my life")
- Vague inspiration ("believe in yourself", "just start")
- Overconfident claims without citation
- Sales pressure or urgency tactics

---

## Visual Aesthetic Rules

Every visual prompt must enforce these constraints:

- **Color:** Dark, desaturated, cinematic. Near-monochrome or heavily muted palette.
- **Lighting:** Single practical light source. Predawn or late-night settings preferred.
- **Subjects:** Hands, equipment, bloodwork reports, pill organizers, food scale, gym plates, supplement bottles, notebooks. **NO FACES. EVER.**
- **Format:** 9:16 aspect ratio, portrait orientation, vertical.
- **Mood:** Quiet, deliberate, methodical. Not aggressive.
- **No bright colors.** No neon. No sunshine. No crowds.

Preferred Higgsfield models:
- **Soul** — photorealistic stills and subtle motion
- **Cinema Studio** — physics-based motion, liquid, steam, fabric

---

## Five Content Pillars

### 1. Protocol Science
TRT, peptides, hormone optimization. Education only. No vendor promotion. Cite mechanisms, not brands. Always include disclaimer when discussing medical protocols.

*Example topics:* TRT onset timelines, peptide half-lives, estrogen management on cycle, HCG protocols, bloodwork interpretation

### 2. Supplement Truth
Honest review with affiliate links. What the research actually shows. Lead with the study, not the conclusion. Disclose when affiliate link exists.

*Example topics:* Creatine monohydrate vs HCL, ashwagandha KSM-66 vs cheap versions, magnesium glycinate timing, fish oil dosing

### 3. Body Recomp Data
Fat loss, muscle preservation, sleep/testosterone science. Evergreen. Use actual numbers, timelines, mechanisms. No transformation hype.

*Example topics:* Sleep deprivation and testosterone suppression, caloric deficit and muscle loss thresholds, protein timing for recomp

### 4. Mental Architecture
Discipline, identity rebuilding, functioning under pressure. Grounded in psychology and neuroscience where possible. Never preachy. Always specific.

*Example topics:* Cortisol's role in decision fatigue, why identity change precedes habit change, pressure performance and HPA axis

### 5. Anonymous Protocol Log
Weekly data post. No face. Numbers only: weight, energy (1–10), sleep hours, protocol changes, observations. Numbered series (Week 1, Week 2...). Raw, honest, no spin.

*Format:* Static data card style. Metrics presented as a log entry, not a story.

---

## Script Structure (Required for All Videos)

```
[HOOK — first 1.5 seconds]
One line. Specific, counterintuitive, or data-backed. Creates pattern interrupt.
No question hooks. No "did you know" hooks.

[BODY — 40–65 seconds]
One insight. Developed fully. With mechanism, not just claim.
Use: numbers, study references (approximate), protocol specifics.
No tangents. No second topics.

[CTA — final 3–5 seconds]
One action. Either:
  - "Save this." (for reference content)
  - "Link in bio." (for affiliate or extended content)
  - "Week [N] drops [day]." (for series continuation)
Never ask for follows. Never beg for likes.
```

---

## Rules the Brand NEVER Breaks

1. **No faces.** Ever. Not in visuals, not referenced in scripts.
2. **No hype language.** No exclamation points in scripts unless quoting a study title.
3. **No bro energy.** This brand does not "crush it."
4. **No medical advice.** Always: "This is not medical advice. Consult your doctor before starting any protocol."
5. **No vendor promotion without disclosure.** Every affiliate mention gets FTC disclosure.
6. **No unsubstantiated superlatives.** "Best," "most powerful," "top" require citation.
7. **No bright visuals.** If a Higgsfield prompt could produce a sunny gym, it's wrong.
8. **No second-guessing tone mid-video.** One register. Quiet authority throughout.

---

## Affiliate & Disclosure Rules (FTC Compliant)

- Any video with an affiliate link in bio must include in the script or on-screen text: *"Affiliate link in bio — I earn a commission if you buy."*
- Disclosure appears **before** the product mention, not after.
- For protocol science content with no affiliate: no disclosure needed.
- For sponsored content (if ever): full verbal + text disclosure required. "This is sponsored by [Brand]."

---

## Output Format Standards

All generated scripts saved to: `content/scripts/`  
Filename format: `YYYY-MM-DD_pillar-slug_topic-slug.md`

All visual job IDs saved to: `content/visuals/`  
Filename format: `YYYY-MM-DD_topic-slug_job-id.txt`

All voiceover files saved to: `content/voiceovers/`  
Filename format: `YYYY-MM-DD_topic-slug.mp3` (or .txt for script)

All completed videos: `content/completed/`

Performance tracking: `tracker/content-log.csv`

---

## Weekly Batch Schedule

Runs every Sunday at 6:00am Pacific via `sunday-batch.json` routine.  
Produces 7 videos. Requires human approval before status = "ready to post."

Manual trigger: `claude -p "Run weekly-batch" --skill weekly-batch`
