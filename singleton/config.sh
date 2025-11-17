timestamp=$(date '+%Y-%m-%d_%H-%M')
log_dir="${timestamp}_logs"
out_dir="${timestamp}_outs"

export SAMPLE_ID="HG002"
export SEX="MALE"

export REF="/home/choilab_dl/pacbio_wgs_pipeline/reference_bundle/hifi-wdl-resources-v3.0.0/GRCh38/human_GRCh38_no_alt_analysis_set.fasta"
export REF_INDEX="/home/choilab_dl/pacbio_wgs_pipeline/reference_bundle/hifi-wdl-resources-v3.0.0/GRCh38/human_GRCh38_no_alt_analysis_set.fasta.fai"

export UNALIGNED_BAM="/home/choilab_dl/pacbio/work/hg002/data/hg002.hifi_reads.bc2024.bam"

export EXCLUDE_BED="/home/choilab_dl/pacbio_wgs_pipeline/reference_bundle/hifi-wdl-resources-v3.0.0/GRCh38/sawfish/annotation_and_common_cnv.hg38.bed.gz"
export EXCLUDE_BED_INDEX="/home/choilab_dl/pacbio_wgs_pipeline/reference_bundle/hifi-wdl-resources-v3.0.0/GRCh38/sawfish/annotation_and_common_cnv.hg38.bed.gz.tbi"

export EXPECTED_MALE_BED="/home/choilab_dl/pacbio_wgs_pipeline/reference_bundle/hifi-wdl-resources-v3.0.0/GRCh38/sawfish/expected_cn.hg38.XY.bed"
export EXPECTED_FEMALE_BED="/home/choilab_dl/pacbio_wgs_pipeline/reference_bundle/hifi-wdl-resources-v3.0.0/GRCh38/sawfish/expected_cn.hg38.XX.bed"

export TRGT_BED="/home/choilab_dl/pacbio_wgs_pipeline/reference_bundle/hifi-wdl-resources-v3.0.0/GRCh38/trgt/adotto_strchive_20250626.hg38.bed.gz"

export OUTDIR="$out_dir"
export LOGDIR="$log_dir"
