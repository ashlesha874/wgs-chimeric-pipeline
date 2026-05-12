#!/bin/bash
# WGS Chimeric Pipeline Configuration
# Edit these paths before running

# Reference genome (combined human GRCh38 + mouse GRCm39)
REF="/path/to/ref/hu38mo39_genomic.fna"
BWA_INDEX="/path/to/ref/bwa_combined/bwa_combined"

# Input
SAMPLE="your_sample_name"
INPUT_DIR="/path/to/fastq/"

# Output directories
OUTDIR_RAW_QC="Raw_fastqc/"
TRIMMED_FASTQ="Trimmed_fastq/"
OUTDIR_TRIM_QC="Trimmed_fastqc/"

# Parameters
THREADS=25
MAPQ_THRESHOLD=20
MIN_LENGTH=75
QUALITY=25

# HPC settings (PBSPro)
QUEUE="hmq"
NCPUS=48
MEM="500gb"
WALLTIME="98:00:00"
