#!/bin/bash
#SBATCH --job-name=trgt
#SBATCH --cpus-per-task=16
#SBATCH --nodes=2
#SBATCH --mem=128G
#SBATCH --time=4:00:00

# Load configuration
source config.sh

OUTDIR="/home/choilab_dl/pacbio_wgs_pipeline/singleton_test/outs_test" # For test

set -euo pipefail

# Start time
start_time=$(date +%s)

# Activate conda environment for Trgt
source ~/miniconda3/etc/profile.d/conda.sh
conda activate pacbio

# Define input and output files
ALIGNED_BAM="$OUTDIR/aligned-${SAMPLE_ID}.bam"
OUT_PREFIX="$OUTDIR/${SAMPLE_ID}.trgt"

# Logging
echo "[INFO] Running Trgt for sample: $SAMPLE_ID"
echo "[INFO] Conda env: $(which python)"
echo "[INFO] Trgt version: $(trgt --version)"

# Run Trgt
trgt genotype \
  --threads 32 \
  --genome "$REF" \
  --reads "$ALIGNED_BAM" \
  --repeats "$TRGT_BED" \
  --output-prefix "$OUT_PREFIX" 

# Sort and index VCF
echo "[INFO] Sorting and indexing VCF..."
bcftools --version
bcftools sort -Oz -o ${OUT_PREFIX}.sorted.vcf.gz ${OUT_PREFIX}.vcf.gz
bcftools index --tbi ${OUT_PREFIX}.sorted.vcf.gz

# Sort and index BAM
echo "[INFO] Sorting and indexing spanning BAM..."
samtools --version
samtools sort --threads 8 ${OUT_PREFIX}.spanning.bam -o ${OUT_PREFIX}.spanning.sorted.bam
samtools index ${OUT_PREFIX}.spanning.sorted.bam

# Check completion
if [[ $? -eq 0 ]]; then
  echo "[SUCCESS] Trgt completed: $SAMPLE_ID"
else
  echo "[ERROR] Trgt failed"
  exit 1
fi


# End time and duration
end_time=$(date +%s)
duration=$(( end_time - start_time ))
