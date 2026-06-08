---
name: visual-prompt-builder
description: Takes a REMNANT script and generates a Higgsfield CLI command for matching B-roll. Enforces all aesthetic constraints — dark, desaturated, cinematic, no faces, 9:16.
---

# Visual Prompt Builder

## Purpose
Convert a REMNANT script into a Higgsfield CLI shell command that generates B-roll video matching the brand aesthetic. The output is a runnable shell command. No deviation from visual rules permitted.

## Input
- `script_file`: Path to the script .md file
- `pillar`: Content pillar (affects subject matter of B-roll)
- `model`: `soul` (photorealistic) or `cinema-studio` (motion physics) — default to `soul`
- `duration`: 5 or 10 seconds of video

## Higgsfield CLI Command Format

```bash
npx higgsfield generate \
  --prompt "[PROMPT TEXT]" \
  --model [soul|cinema-studio] \
  --aspect-ratio 9:16 \
  --duration [5|10] \
  --output content/visuals/[YYYY-MM-DD]_[topic-slug]/ \
  --save-job-id content/visuals/[YYYY-MM-DD]_[topic-slug]_job-id.txt
```

## Aesthetic Constraints (ALWAYS INCLUDE IN PROMPT)

Every visual prompt must contain these elements:
- `cinematic dark` — sets base tone
- `desaturated color palette` — removes vibrancy
- `single practical light source` — predawn or single bulb
- `no faces visible` — critical brand rule
- `9:16 vertical format` — portrait for mobile
- `photorealistic` or `physics-based motion` depending on model

## Subject Matter by Pillar

**Protocol Science:** medical vials, syringes, bloodwork reports, a pill organizer, testosterone lab report on a desk, hands handling medical equipment, close-up of a prescription bottle label

**Supplement Truth:** supplement bottle on dark surface, scoop of powder measured on food scale, close-up of ingredient label, hands twisting open a capsule bottle, measuring spoons

**Body Recomp:** weight scale readout (close-up), food scale with chicken breast, close-up of muscle striations under skin (no face), gym plates being loaded at 4am, hands chalking up

**Mental Architecture:** dark room with single desk lamp, notebook open with handwriting close-up, hands on a mechanical keyboard, cold water running over hands, predawn window with condensation

**Protocol Log:** data sheet with handwritten numbers, a notebook entry page close-up, stopwatch, weight on scale, blood pressure monitor readout

## Prompt Construction Template

```
Cinematic dark [SETTING], [TIME OF DAY — predawn/late night], single [LIGHT SOURCE] light source, close-up of [SUBJECT FROM PILLAR LIST], desaturated color palette, no faces visible, muted tones, [ADDITIONAL TEXTURE — steam/condensation/dust particles], 9:16 vertical format, [photorealistic|physics-based motion], [OPTIONAL: slow dolly in|static frame|subtle motion]
```

## Model Selection Logic

| Content | Model | Reason |
|---------|-------|--------|
| Static product shots, bloodwork, notebooks | `soul` | Photorealism |
| Liquid pours, steam, powder, fabric motion | `cinema-studio` | Physics accuracy |
| Gym equipment, 4am atmosphere | `soul` | Texture detail |
| Condensation, breath mist, water | `cinema-studio` | Fluid dynamics |

## Output

1. Print the full shell command (ready to copy-paste or execute)
2. After execution: read job ID from output, save to `content/visuals/[topic-slug]_job-id.txt`
3. Log job ID to `tracker/content-log.csv` in `visual_job_id` column

## Example Output

```bash
npx higgsfield generate \
  --prompt "Cinematic dark home gym interior, 4am, single overhead incandescent light source, close-up of hands wrapping wrists with athletic tape, desaturated color palette, no faces visible, dust particles in light beam, 9:16 vertical format, photorealistic, slow dolly in" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_discipline-fails/ \
  --save-job-id content/visuals/2026-06-08_discipline-fails_job-id.txt
```

## Execution Instructions

1. Read the script file to understand tone and setting
2. Identify the primary visual subject based on pillar
3. Construct the prompt using the template — never omit aesthetic constraints
4. Select model based on subject matter
5. Output the shell command
6. If running live: execute, capture job ID, save to txt file, log to CSV
