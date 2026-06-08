#!/bin/bash
# REMNANT Week 1 — All Higgsfield Visual Prompts
# Run this script once HIGGSFIELD_API_KEY is configured
# Each command saves job ID to corresponding txt file

set -e

echo "REMNANT Week 1 Visual Batch — Starting"
echo "======================================="

# VIDEO 1 — TRT at 25 (Protocol Science)
echo "[1/7] Generating: TRT at 25..."
npx higgsfield generate \
  --prompt "Cinematic dark clinic interior, predawn, single overhead fluorescent light, close-up of a medical vial and syringe on a stainless steel surface, testosterone label partially visible, desaturated color palette, no faces visible, cool blue-grey tones, condensation on glass, 9:16 vertical format, photorealistic, slow dolly in" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_trt-at-25/ \
  --save-job-id content/visuals/2026-06-08_trt-at-25_job-id.txt
echo "Job ID saved: content/visuals/2026-06-08_trt-at-25_job-id.txt"

# VIDEO 2 — Testosterone 90 Days (Protocol Science)
echo "[2/7] Generating: Testosterone 90 Days..."
npx higgsfield generate \
  --prompt "Cinematic dark home office, 5am, single desk lamp, close-up of a bloodwork report printout with testosterone values circled in red pen, hands holding the paper, desaturated off-white and shadow tones, no faces visible, paper slightly crumpled, 9:16 vertical format, photorealistic, static frame with shallow depth of field" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_testosterone-90-days/ \
  --save-job-id content/visuals/2026-06-08_testosterone-90-days_job-id.txt
echo "Job ID saved: content/visuals/2026-06-08_testosterone-90-days_job-id.txt"

# VIDEO 3 — BPC-157 (Protocol Science)
echo "[3/7] Generating: BPC-157..."
npx higgsfield generate \
  --prompt "Cinematic dark laboratory counter, predawn, single overhead light source, close-up of research peptide vial next to printed study pages with highlighted text, hands beside vial not touching, desaturated cool grey tones, no faces visible, scientific notation visible on paper, 9:16 vertical format, photorealistic, static frame" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_bpc157/ \
  --save-job-id content/visuals/2026-06-08_bpc157_job-id.txt
echo "Job ID saved: content/visuals/2026-06-08_bpc157_job-id.txt"

# VIDEO 4 — Stopped Supplement (Supplement Truth)
echo "[4/7] Generating: Stopped Supplement..."
npx higgsfield generate \
  --prompt "Cinematic dark kitchen counter, night, single under-cabinet light, close-up of supplement bottle being set down on dark marble surface, label facing camera slightly blurred, lid off, capsules spilling slightly, desaturated muted tones, no faces visible, 9:16 vertical format, photorealistic, physics-based motion as bottle settles" \
  --model cinema-studio \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_stopped-supplement/ \
  --save-job-id content/visuals/2026-06-08_stopped-supplement_job-id.txt
echo "Job ID saved: content/visuals/2026-06-08_stopped-supplement_job-id.txt"

# VIDEO 5 — Protein Deficient (Body Recomp)
echo "[5/7] Generating: Protein Deficient..."
npx higgsfield generate \
  --prompt "Cinematic dark kitchen, 5am, single overhead pendant light, close-up of digital food scale displaying grams, raw chicken breast on scale, hands adjusting, stainless steel bowl, desaturated blue-grey and steel tones, no faces visible, steam barely visible, 9:16 vertical format, photorealistic, slow zoom out" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_protein-deficient/ \
  --save-job-id content/visuals/2026-06-08_protein-deficient_job-id.txt
echo "Job ID saved: content/visuals/2026-06-08_protein-deficient_job-id.txt"

# VIDEO 6 — Discipline Fails (Mental Architecture)
echo "[6/7] Generating: Discipline Fails..."
npx higgsfield generate \
  --prompt "Cinematic dark home office interior, 3am, single desk lamp casting warm cone of light on surface, close-up of hands resting on an open notebook with handwritten notes, pen between fingers, desaturated color palette, no faces visible, muted amber and shadow tones, slight paper texture visible, dust particles in lamp light, 9:16 vertical format, photorealistic, static frame with subtle depth of field" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_discipline-fails/ \
  --save-job-id content/visuals/2026-06-08_discipline-fails_job-id.txt
echo "Job ID saved: content/visuals/2026-06-08_discipline-fails_job-id.txt"

# VIDEO 7 — Week 1 Protocol Log (Protocol Log)
echo "[7/7] Generating: Week 1 Protocol Log..."
npx higgsfield generate \
  --prompt "Cinematic dark desk surface, predawn, single overhead light, close-up of handwritten data log page with metrics and numbers, pen resting on page, DEXA scan report partially visible underneath, pill organizer at edge of frame, desaturated off-white paper and shadow, no faces visible, 9:16 vertical format, photorealistic, static frame" \
  --model soul \
  --aspect-ratio 9:16 \
  --duration 10 \
  --output content/visuals/2026-06-08_week-1-log/ \
  --save-job-id content/visuals/2026-06-08_week-1-log_job-id.txt
echo "Job ID saved: content/visuals/2026-06-08_week-1-log_job-id.txt"

echo ""
echo "======================================="
echo "REMNANT Week 1 Visual Batch — Complete"
echo "All job IDs saved to content/visuals/"
echo "Check status: npx higgsfield status --job-id [ID]"
