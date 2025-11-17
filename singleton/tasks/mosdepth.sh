#!/bin/bash
#SBATCH --job-name=mosdepth
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=2:00:00

# Load configuration
source config.sh

set -euo pipefail

# Start time
start_time=$(date +%s)

# Input/output definitions
ALIGNED_BAM="${OUTDIR}/aligned-${SAMPLE_ID}.bam"
OUT_PREFIX="${OUTDIR}/${SAMPLE_ID}.mosdepth"

# Logging
echo "[INFO] Running MosDepth for sample: $SAMPLE_ID"
echo "[INFO] Using aligned BAM: $ALIGNED_BAM"
echo "[INFO] Using fai: $REF_INDEX"
echo "[INFO] Output PREFIX: $OUT_PREFIX"

# Check input existence
[[ ! -f "$ALIGNED_BAM" ]] && echo "[ERROR] BAM not found: $ALIGNED_BAM" && exit 1
[[ ! -f "$REF_INDEX" ]] && echo "[ERROR] FAI not found: $REF_INDEX" && exit 1

# Run Mosdepth
docker run --rm \
  -v "$HOME":"$HOME" \
  quay.io/biocontainers/mosdepth:0.3.8--hd299d5a_0 \
  mosdepth \
  --threads 4 \
  "$OUT_PREFIX" \
  "$ALIGNED_BAM"

# Check completion
if [[ $? -eq 0 ]]; then
  echo "[SUCCESS] Mosdepth completed: $OUT_PREFIX.*"
else
  echo "[ERROR] Mosdepth failed."
  exit 1
fi

# End time and duration
end_time=$(date +%s)
duration=$(( end_time - start_time ))

# Print Running time
printf "[INFO] Total runtime: %02d:%02d:%02d (hh:mm:ss)\n" \
  $((duration/3600)) $(( (duration%3600)/60 )) $((duration%60))

