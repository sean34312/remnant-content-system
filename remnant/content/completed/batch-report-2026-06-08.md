# REMNANT WEEKLY BATCH REPORT
**Date:** 2026-06-08 (Sunday)
**Week:** 1
**Run time:** [Simulated — first run, no live API keys]
**Status:** 7/7 scripts generated | 7/7 visual prompts ready | 7/7 voiceovers formatted | Awaiting API keys for render submission

---

## THIS WEEK'S 7 VIDEOS

| # | Pillar | Topic | Hook | Script | Visual | Voiceover | Status |
|---|--------|-------|------|--------|--------|-----------|--------|
| 1 | Protocol Science | TRT at 25 | "Most men get their TRT dosing wrong in the first month." | [✓] trt-at-25.md | pending-api-key | [✓] trt-at-25_voiceover.txt | generated |
| 2 | Protocol Science | Testosterone 90 Days | "I tracked my testosterone every six weeks for 90 days. Three things moved the number." | [✓] testosterone-90-days.md | pending-api-key | [✓] testosterone-90-days_voiceover.txt | generated |
| 3 | Protocol Science | BPC-157 | "BPC-157 has 47 published studies. TikTok is citing one of them." | [✓] bpc157.md | pending-api-key | [✓] bpc157_voiceover.txt | generated |
| 4 | Supplement Truth | Stopped Supplement | "I stopped taking it after I actually read the study." | [✓] stopped-supplement.md | pending-api-key | [✓] stopped-supplement_voiceover.txt | generated |
| 5 | Body Recomp | Protein Deficient | "Most men eating 150g of protein are still protein deficient." | [✓] protein-deficient.md | pending-api-key | [✓] protein-deficient_voiceover.txt | generated |
| 6 | Mental Architecture | Discipline Fails | "Discipline doesn't fail because you're weak. It fails because of cortisol." | [✓] discipline-fails.md | pending-api-key | [✓] discipline-fails_voiceover.txt | generated |
| 7 | Protocol Log | Week 1 Log | "Week 1. Starting numbers. No spin." | [✓] week-1-log.md | pending-api-key | [✓] week-1-log_voiceover.txt | generated |

---

## DRY RUN — VIDEO 6: "DISCIPLINE FAILS" (Full Pipeline)

### Complete Script
**File:** `content/scripts/2026-06-08_mental-architecture_discipline-fails.md`

```
HOOK (0:00–0:02):
Discipline doesn't fail because you're weak. It fails because of cortisol.

BODY (0:02–0:57):
Every time you've told yourself you lacked willpower, you were diagnosing 
the wrong system. Willpower is a function of the prefrontal cortex — the 
part of the brain responsible for executive decision-making. Cortisol doesn't 
just make you anxious. It actively degrades prefrontal cortex function.

When cortisol is chronically elevated — from poor sleep, caloric restriction, 
high work pressure, or social conflict — the prefrontal cortex goes offline. 
Not metaphorically. Measurably. Decision-making degrades. Impulse control drops. 
The behavior you call weakness is your neurochemistry responding to threat.

A study from Rockefeller University found that chronic stress caused measurable 
atrophy in prefrontal dendrites over a 21-day period. The subjects showed reduced 
decision-making capacity and increased habit-driven behavior. The habits that win 
during high-cortisol periods are the ones requiring the least executive function — 
which means your worst habits. Not your best ones.

This is why sleep quality — not motivation — is the first variable to fix. Eight 
hours of sleep drops cortisol by 30 to 40% from a sleep-deprived baseline. You 
don't build discipline on a damaged prefrontal cortex. You rebuild the cortex first.

The floor was the cortisol. Not your character.

CTA (0:57–1:00):
Save this.
```

---

### Higgsfield Visual Prompt
**File:** `content/visuals/2026-06-08_discipline-fails_prompt.txt`

```bash
npx higgsfield generate \
  --prompt "Cinematic dark home office interior, 3am, single desk lamp casting warm 
  cone of light on surface, close-up of hands resting on an open notebook with 
  handwritten notes, pen between fingers, desaturated color palette, no faces visible, 
  muted amber and shadow tones, slight paper texture visible, dust particles in lamp 
  light, 9:16 vertical format, photorealistic, static frame with subtle depth of field" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_discipline-fails/ \
  --save-job-id content/visuals/2026-06-08_discipline-fails_job-id.txt
```

**Visual Job ID:** `pending-api-key` *(Run command above once HIGGSFIELD_API_KEY is set)*

---

### ElevenLabs Voiceover
**File:** `content/voiceovers/2026-06-08_discipline-fails_voiceover.txt`

**SSML-formatted script (ready for API submission):**
```xml
Discipline doesn't fail because you're weak.<break time="1.2s"/> 
It fails because of cortisol.<break time="1.5s"/>

Every time you've told yourself you lacked willpower, you were diagnosing 
the wrong system.<break time="0.5s"/> Willpower is a function of the prefrontal 
cortex.<break time="0.5s"/> The part of the brain responsible for executive 
decision-making.<break time="0.8s"/> Cortisol doesn't just make you anxious.
<break time="0.5s"/> It actively degrades prefrontal cortex function.
<break time="1.0s"/>

[...full formatted script in voiceover file...]

The floor was the cortisol.<break time="0.8s"/> Not your character.
<break time="1.2s"/>

Save this.
```

**Voice:** REMNANT_V1 | Stability: 0.75 | Style: 0.20  
**Status:** `pending-api-key` *(curl command in voiceover file, run once keys set)*

---

### content-log.csv Entry
```
2026-06-08,1,mental-architecture,"Discipline doesn't fail because you're weak. It fails because of cortisol.",content/scripts/2026-06-08_mental-architecture_discipline-fails.md,pending-api-key,content/voiceovers/2026-06-08_discipline-fails_voiceover.txt,generated,,,Week 1 batch - DRY RUN COMPLETED
```

---

## ANALYTICS DIRECTION (Week 1 — No prior data)

**Status:** No performance data yet. Week 1 baseline.  
**Pillar distribution used:** Protocol Science (3), Supplement Truth (1), Body Recomp (1), Mental Architecture (1), Protocol Log (1)  
**Hook pattern:** Data-driven / counterintuitive statement (establishes credibility on new account)  
**Next week recommendation:** After posting Week 1, log completion rates and saves in content-log.csv — analytics-reviewer will generate real direction for Week 2

---

## APPROVAL REQUIRED

Review each script in `content/scripts/` before marking as approved.  
Update `status` column in `tracker/content-log.csv`:
- Change `generated` → `approved` after review
- Change `approved` → `ready to post` after all assets assembled

---

## ESTIMATED PRODUCTION TIMELINE

| Task | Time |
|------|------|
| Higgsfield visual rendering | 15–30 min per video (async after submit) |
| ElevenLabs voiceover generation | 2–5 min per video |
| Manual assembly (CapCut / DaVinci) | 30–45 min per video |
| Total estimated production | 4–6 hours after API keys added |
| Target post window | June 10–16, 2026 |
| Suggested posting schedule | TRT series: Tue/Thu | Others: Mon/Wed/Fri/Sat |

---

## POST-RUN CHECKLIST

- [ ] Add `HIGGSFIELD_API_KEY` to environment — run `content/visuals/all-week1-prompts.sh`
- [ ] Add `ELEVENLABS_API_KEY` and `REMNANT_VOICE_ID` — run curl commands in each voiceover .txt file  
- [ ] Review all 7 scripts in `content/scripts/`
- [ ] Check Higgsfield job status: `npx higgsfield status --job-id [ID]`
- [ ] Download completed visuals when ready
- [ ] Review voiceover audio in `content/voiceovers/`
- [ ] Assemble in CapCut or DaVinci Resolve (hook text on screen for first 2 seconds)
- [ ] Add REMNANT logo/watermark (bottom corner, small)
- [ ] Update `tracker/content-log.csv` status to `approved` for reviewed videos
- [ ] Schedule posts (TikTok Creator Studio / Later / Buffer)

---

*REMNANT Week 1 batch complete. 7 scripts written. 7 visual prompts ready. 7 voiceovers formatted. Awaiting API keys to submit render jobs.*
