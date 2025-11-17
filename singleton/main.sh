#!/bin/bash
# main.sh

# Load config
source config.sh

# Create log directory
#timestamp=$(date '+%Y-%m-%d_%H-%M')
#log_dir="${timestamp}_logs"
mkdir -p "$LOGDIR"
mkdir -p "$OUTDIR"

set -euo pipefail

echo "[INFO] Running pipeline for sample: $SAMPLE_ID"
echo "[INFO] Reference FASTA: $REF"
echo "[INFO] Unaligned BAM: $UNALIGNED_BAM"

# Submit upstream.sh to Slurm
echo "[main] Submitting upstream.sh"
bash upstream.sh
echo "[main] Finished: upstream.sh"

# Submit downstream.sh to run after upstream completes successfully
echo "[main] Submitting downstream.sh"
#bash downstream.sh
echo "[main] Finished: downstream.sh"

# Submit tertiary.sh to run after downstream completes
echo "[main] Submitting tertiary.sh"
#bash tertiary.sh
echo "[main] Finished: tertiary.sh"

echo "[main] All jobs submitted in dependency chain."

