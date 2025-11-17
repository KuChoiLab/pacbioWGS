#!/bin/bash
# tasks/pbmm2.sh
#SBATCH --job-name=pbmm2
#SBATCH --cpus-per-task=16
#SBATCH --nodes=2
#SBATCH --mem=128G
#SBATCH --time=6:00:00

#Load configuration
source config.sh

set -euo pipefail

# Start time
start_time=$(date +%s)

# (Optional) Activate conda environment
source ~/miniconda3/etc/profile.d/conda.sh
conda activate pacbio

# Output definition
OUT_BAM="$OUTDIR/aligned-${SAMPLE_ID}.bam"

# Logging
echo "[INFO] Running Pbmm2 for sample: $SAMPLE_ID"
echo "[INFO] Conda env: $(which python)"
echo "[INFO] Pbmm2 version: $(pbmm2 --version)"

# Run pbmm2
pbmm2 align $REF $UNALIGNED_BAM $OUT_BAM --preset CCS --sort --sort-memory 4G --num-threads 32

# Check completion
if [[ $? -eq 0 ]]; then
  echo "[SUCCESS] Pbmm2 Alignment completed: $OUT_BAM"
else
  echo "[ERROR] Pbmm2 Alignment failed."
  exit 1
fi

# End time and duration
end_time=$(date +%s)
duration=$((end_time - start_time))

# Print Running time
printf "[INFO] Total runtime: %02d:%02d:%02d (hh:mm:ss)\n" \
  $((duration/3600)) $(( (duration%3600)/60 )) $((duration%60))
