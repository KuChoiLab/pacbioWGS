#!/bin/bash
#SBATCH --job-name=sawfish_call
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=6:00:00

# Load configuration
source config.sh

OUTDIR="/home/choilab_dl/pacbio_wgs_pipeline/singleton_test/outs_test" # For test

set -euo pipefail

# Start time
start_time=$(date +%s)

# Activate conda environment for Sawfish
source ~/miniconda3/etc/profile.d/conda.sh
conda activate sawfish

# Input and output definition
DISCOVER_DIR="$OUTDIR/${SAMPLE_ID}.sawfish_discover"
OUT_PREFIX="$OUTDIR/${SAMPLE_ID}.sawfish_call"

# Logging
echo "[INFO] Running Sawfish call for sample: $SAMPLE_ID"

# Run Sawfish joint call
sawfish --version
sawfish joint-call \
  --threads 16 \
  --report-supporting-reads \
  --sample "$DISCOVER_DIR" \
  --output-dir "$OUT_PREFIX"

# sawshark annotation
sawshark --threads 8 \
  --vcf "$OUT_PREFIX/genotyped.sv.vcf.gz" | \
  bcftools view - --threads 7 --output-type z --output "${OUT_PREFIX}.vcf.gz"

bcftools index --tbi "${OUT_PREFIX}.vcf.gz"

# Check completion
if [[ $? -eq 0 ]]; then
  echo "[SUCCESS] Sawfish call completed: $SAMPLE_ID"
else
  echo "[ERROR] Sawfish call failed"
  exit 1
fi


# End time and duration
end_time=$(date +%s)
duration=$(( end_time - start_time ))

# Print Running time
printf "[INFO] Total runtime: %02d:%02d:%02d (hh:mm:ss)\n" \
  $((duration/3600)) $(( (duration%3600)/60 )) $((duration%60))
