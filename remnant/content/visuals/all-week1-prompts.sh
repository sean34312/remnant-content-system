#!/bin/bash
# REMNANT Week 1 — All Higgsfield Visual Prompts
# Run this script from your LOCAL MACHINE (not the cloud container)
#
# SETUP (one time):
#   npm install -g @higgsfield/cli
#   mkdir -p ~/.config/higgsfield
#   echo '{"access_token":"c6add1ed-e7fc-42a9-80ab-2545bfaabe23","refresh_token":"8e9717404536e4c9c28561576d5c62196f7a9119813c6a5b7788080587a5720e"}' \
#     > ~/.config/higgsfield/credentials.json
#
# VERIFY AUTH:
#   higgsfield auth token        # should print your client ID
#   higgsfield model list --video  # should list available video models
#
# THEN RUN:
#   bash content/visuals/all-week1-prompts.sh
#
# NOTE: Replace MODEL_NAME below with the correct model ID from `higgsfield model list --video`
#       Soul-equivalent model is likely: soul_v2 or similar. Verify before running.

set -e

MODEL_VIDEO="soul_v2"        # UPDATE after running: higgsfield model list --video
MODEL_MOTION="cinema_studio" # UPDATE after running: higgsfield model list --video

mkdir -p content/visuals

save_job_id() {
  local slug=$1
  local output=$2
  local job_id=$(echo "$output" | grep -oP '"id"\s*:\s*"\K[^"]+' | head -1)
  if [ -z "$job_id" ]; then
    job_id=$(echo "$output" | grep -oP 'job_[a-zA-Z0-9_-]+' | head -1)
  fi
  echo "$job_id" > "content/visuals/${slug}_job-id.txt"
  echo "  → Job ID: $job_id"
}

echo "REMNANT Week 1 Visual Batch — Starting"
echo "======================================="
echo "Using models: $MODEL_VIDEO (photo), $MODEL_MOTION (motion)"
echo ""

# VIDEO 1 — TRT at 25 (Protocol Science)
echo "[1/7] TRT at 25..."
OUTPUT=$(higgsfield generate create $MODEL_VIDEO \
  --prompt "Cinematic dark clinic interior, predawn, single overhead fluorescent light, close-up of a medical vial and syringe on a stainless steel surface, testosterone label partially visible, desaturated color palette, no faces visible, cool blue-grey tones, condensation on glass, 9:16 vertical format, photorealistic, slow dolly in" \
  --aspect-ratio "9:16" \
  --duration 10 \
  --json 2>&1)
save_job_id "2026-06-08_trt-at-25" "$OUTPUT"

# VIDEO 2 — Testosterone 90 Days (Protocol Science)
echo "[2/7] Testosterone 90 Days..."
OUTPUT=$(higgsfield generate create $MODEL_VIDEO \
  --prompt "Cinematic dark home office, 5am, single desk lamp, close-up of a bloodwork report printout with testosterone values circled in red pen, hands holding the paper, desaturated off-white and shadow tones, no faces visible, paper slightly crumpled, 9:16 vertical format, photorealistic, static frame with shallow depth of field" \
  --aspect-ratio "9:16" \
  --duration 10 \
  --json 2>&1)
save_job_id "2026-06-08_testosterone-90-days" "$OUTPUT"

# VIDEO 3 — BPC-157 (Protocol Science)
echo "[3/7] BPC-157..."
OUTPUT=$(higgsfield generate create $MODEL_VIDEO \
  --prompt "Cinematic dark laboratory counter, predawn, single overhead light source, close-up of research peptide vial next to printed study pages with highlighted text, hands beside vial not touching, desaturated cool grey tones, no faces visible, scientific notation visible on paper, 9:16 vertical format, photorealistic, static frame" \
  --aspect-ratio "9:16" \
  --duration 10 \
  --json 2>&1)
save_job_id "2026-06-08_bpc157" "$OUTPUT"

# VIDEO 4 — Stopped Supplement (Supplement Truth)
echo "[4/7] Stopped Supplement..."
OUTPUT=$(higgsfield generate create $MODEL_MOTION \
  --prompt "Cinematic dark kitchen counter, night, single under-cabinet light, close-up of supplement bottle being set down on dark marble surface, label facing camera slightly blurred, lid off, capsules spilling slightly, desaturated muted tones, no faces visible, 9:16 vertical format, physics-based motion as bottle settles" \
  --aspect-ratio "9:16" \
  --duration 10 \
  --json 2>&1)
save_job_id "2026-06-08_stopped-supplement" "$OUTPUT"

# VIDEO 5 — Protein Deficient (Body Recomp)
echo "[5/7] Protein Deficient..."
OUTPUT=$(higgsfield generate create $MODEL_VIDEO \
  --prompt "Cinematic dark kitchen, 5am, single overhead pendant light, close-up of digital food scale displaying grams, raw chicken breast on scale, hands adjusting, stainless steel bowl, desaturated blue-grey and steel tones, no faces visible, steam barely visible, 9:16 vertical format, photorealistic, slow zoom out" \
  --aspect-ratio "9:16" \
  --duration 10 \
  --json 2>&1)
save_job_id "2026-06-08_protein-deficient" "$OUTPUT"

# VIDEO 6 — Discipline Fails (Mental Architecture)
echo "[6/7] Discipline Fails..."
OUTPUT=$(higgsfield generate create $MODEL_VIDEO \
  --prompt "Cinematic dark home office interior, 3am, single desk lamp casting warm cone of light on surface, close-up of hands resting on an open notebook with handwritten notes, pen between fingers, desaturated color palette, no faces visible, muted amber and shadow tones, slight paper texture visible, dust particles in lamp light, 9:16 vertical format, photorealistic, static frame with subtle depth of field" \
  --aspect-ratio "9:16" \
  --duration 10 \
  --json 2>&1)
save_job_id "2026-06-08_discipline-fails" "$OUTPUT"

# VIDEO 7 — Week 1 Protocol Log
echo "[7/7] Week 1 Protocol Log..."
OUTPUT=$(higgsfield generate create $MODEL_VIDEO \
  --prompt "Cinematic dark desk surface, predawn, single overhead light, close-up of handwritten data log page with metrics and numbers, pen resting on page, DEXA scan report partially visible underneath, pill organizer at edge of frame, desaturated off-white paper and shadow, no faces visible, 9:16 vertical format, photorealistic, static frame" \
  --aspect-ratio "9:16" \
  --duration 10 \
  --json 2>&1)
save_job_id "2026-06-08_week-1-log" "$OUTPUT"

echo ""
echo "======================================="
echo "REMNANT Week 1 Visual Batch — Submitted"
echo ""
echo "Check job status:"
for f in content/visuals/*_job-id.txt; do
  id=$(cat "$f" 2>/dev/null)
  name=$(basename "$f" _job-id.txt)
  echo "  $name: higgsfield generate wait $id"
done
echo ""
echo "Download when complete:"
echo "  higgsfield generate get <job_id> --json"
