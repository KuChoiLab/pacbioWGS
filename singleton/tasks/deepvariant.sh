#!/bin/bash
#SBATCH --job-name=deepvariant
#SBATCH --cpus-per-task=32
#SBATCH --nodes=2
#SBATCH --mem=256G
#SBATCH --time=12:00:00

# Load configuration
source config.sh

set -euo pipefail

# Start time
start_time=$(date +%s)

# Activate conda environment for DeepVariant
source ~/miniconda3/etc/profile.d/conda.sh
conda activate pacbio

# Define input and output files
ALIGNED_BAM="$OUTDIR/aligned-${SAMPLE_ID}.bam"
VCF_OUT="$OUTDIR/${SAMPLE_ID}.deepvariant.vcf.gz"
GVCF_OUT="$OUTDIR/${SAMPLE_ID}.deepvariant.g.vcf.gz"

# Logging
echo "[INFO] Running DeepVariant for sample: $SAMPLE_ID"
echo "[INFO] Using aligned BAM: $ALIGNED_BAM"
echo "[INFO] Output VCF: $VCF_OUT"
echo "[INFO] Output GVCF: $GVCF_OUT"

# Run DeepVariant
docker run \
  -v "$HOME":"$HOME" \
  -v "$OUTDIR":"$OUTDIR" \
  -v "$REF":"$REF" \
  google/deepvariant:1.6.1 \
  run_deepvariant \
  --model_type=PACBIO \
  --ref="$REF" \
  --reads="$ALIGNED_BAM" \
  --output_vcf="$VCF_OUT" \
  --output_gvcf="$GVCF_OUT" \
  --num_shards=64

# Check completion
if [[ $? -eq 0 ]]; then
  echo "[SUCCESS] DeepVariant completed: $SAMPLE_ID"
else
  echo "[ERROR] DeepVariant failed."
  exit 1
fi

# End time and duration
end_time=$(date +%s)
duration=$(( end_time - start_time ))

# Print Running time
printf "[INFO] Total runtime: %02d:%02d:%02d (hh:mm:ss)\n" \
  $((duration/3600)) $(( (duration%3600)/60 )) $((duration%60))
