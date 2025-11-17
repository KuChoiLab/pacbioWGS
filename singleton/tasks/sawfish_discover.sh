#!/bin/bash
#SBATCH --job-name=sawfish_discover
#SBATCH --cpus-per-task=16
#SBATCH --mem=128G
#SBATCH --time=4:00:00

# Load configuration
source config.sh

OUTDIR="/home/choilab_dl/pacbio_wgs_pipeline/singleton_test/outs_test" # For test

set -euo pipefail

# Start time
start_time=$(date +%s)

# Activate conda environment for Sawfish
source ~/miniconda3/etc/profile.d/conda.sh
conda activate sawfish

# Define input and output files
ALIGNED_BAM="$OUTDIR/aligned-${SAMPLE_ID}.bam"
OUT_PREFIX="$OUTDIR/${SAMPLE_ID}.sawfish_discover"
SMALL_VCF="$OUTDIR/${SAMPLE_ID}.deepvariant.vcf.gz"

# Sex determination
if [[ -z "${SEX:-}" ]]; then
  echo "Sex is not defined for $SAMPLE_ID. Defaulting to karyotype XX for sawfish."
  EXPECTED_BED="$EXPECTED_FEMALE_BED"
elif [[ "$SEX" == "MALE" ]]; then
  EXPECTED_BED="$EXPECTED_MALE_BED"
else
  EXPECTED_BED="$EXPECTED_FEMALE_BED"
fi

# Logging
echo "[INFO] Running Sawfish disvover for sample: $SAMPLE_ID"
echo "[INFO] Conda env: $(which python)"
echo "[INFO] sawfish version: $(sawfish --version)"

# Run sawfish discover
sawfish discover \
  --threads 16 \
  --disable-path-canonicalization \
  --ref "$REF" \
  --bam "$ALIGNED_BAM" \
  --expected-cn "$EXPECTED_BED" \
  --cnv-excluded-regions "$EXCLUDE_BED" \
  --maf "$SMALL_VCF" \
  --output-dir "$OUT_PREFIX"

# Check completion
if [[ $? -eq 0 ]]; then
  echo "[SUCCESS] Sawfish discover completed: $SAMPLE_ID"
else
  echo "[ERROR] Sawfish discover failed"
  exit 1
fi


# End time and duration
end_time=$(date +%s)
duration=$(( end_time - start_time ))

# Print Running time
printf "[INFO] Total runtime: %02d:%02d:%02d (hh:mm:ss)\n" \
  $((duration/3600)) $(( (duration%3600)/60 )) $((duration%60))


