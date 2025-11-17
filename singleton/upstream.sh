#!/bin/bash

# Load configuration
source config.sh

set -euo pipefail

wait_for_job() {
  local jobid=$1
  echo "[wait] Waiting for job $jobid to finish..."

  while true; do
    if squeue -j "$jobid" | grep -q "$jobid"; then
      sleep 10
    else
      echo "[INFO] Job $jobid is no longer in queue (assumed completed)"
      break
    fi
  done
}

#--- Pbmm2 ---
echo "[upstream] Submitting pbmm2 task for sample: $SAMPLE_ID"
#jid_pbmm2=$(sbatch --parsable --output=${LOGDIR}/pbmm2_%j.out --error=${LOGDIR}/pbmm2_%j.err tasks/pbmm2.sh)
#wait_for_job $jid_pbmm2
echo "[upstream] Finished pbmm2 task for sample: $SAMPLE_ID"

#--- MosDepth ---
echo "[upstream] Submitting mosdepth task for sample: $SAMPLE_ID"
#jid_mosdepth=$(sbatch --parsable --dependency=afterok:$jid_pbmm2 --output=${LOGDIR}/mosdepth_%j.out --error=${LOGDIR}/mosdepth_%j.err tasks/mosdepth.sh)
#wait_for_job $jid_mosdepth
echo "[upstream] Finished mosdepth task for sample: $SAMPLE_ID"

#--- DeepVariant ---
echo "[upstream] Submitting deepvariant task for sample: $SAMPLE_ID"
#jid_deepvariant=$(sbatch --parsable --dependency=afterok:$jid_mosdepth --output=${LOGDIR}/deepvariant_%j.out --error=${LOGDIR}/deepvariant_%j.err tasks/deepvariant.sh)
#wait_for_job $jid_deepvariant
echo "[upstream] Finished deepvariants task for sample: $SAMPLE_ID"

#--- Sawfish discover ---
echo "[upstream] Submitting Sawfish discover task for sample: $SAMPLE_ID"
#jid_sawfish_discover=$(sbatch --parsable --dependency=afterok:$jid_deepvariant --output=${LOGDIR}/sawfish_discover_%j.out --error=${LOGDIR}/sawfish_discover_%j.err tasks/sawfish_discover.sh)
#wait_for_job $jid_sawfish_discover
echo "[upstream] Finished Sawfish discover task for sample: $SAMPLE_ID"

#--- Sawfish call ---
echo "[upstream] Submitting Sawfish call task for sample: $SAMPLE_ID"
#jid_sawfish_call=$(sbatch --parsable --dependency=afterok:$jid_sawfish_discover --output=${LOGDIR}/sawfish_call_%j.out --error=${LOGDIR}/sawfish_call_%j.err tasks/sawfish_call.sh)
#wait_for_job $jid_sawfish_call
echo "[upstream] Finished Sawfish call task for sample: $SAMPLE_ID"

#--- Trgt ---
echo "[upstream] Submitting Trgt task for sample: $SAMPLE_ID"
jid_trgt=$(sbatch --parsable --output=${LOGDIR}/trgt_%j.out --error=${LOGDIR}/trgt_%j.err tasks/trgt.sh) # --dependency=afterok:$jid_mosdepth
wait_for_job $jid_trgt
echo "[upstream] Finished Trgt task for sample: $SAMPLE_ID"
