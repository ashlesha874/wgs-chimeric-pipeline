# WGS chimeric read detection pipeline

![BWA](https://img.shields.io/badge/BWA-0.7.18-grey)
![SAMtools](https://img.shields.io/badge/SAMtools-1.21-blue)
![Platform](https://img.shields.io/badge/Platform-HPC_PBSPro-purple)
![Genome](https://img.shields.io/badge/Reference-GRCh38+GRCm39-green)

## Overview
End-to-end WGS pipeline for identifying cross-species chimeric reads
in cfDNA samples from cancer studies. Aligns paired-end Illumina reads
to a combined human (GRCh38) + mouse (GRCm39) reference genome and
extracts reads spanning both species using SA:Z tag analysis.

Developed at ACTREC, Tata Memorial Centre for cfDNA genomic
instability studies across metastasis and heterogeneity models.

## Biological context
cfDNA samples from tumour and cell-line models (MDA-MB-231, A375,
Keratinocytes) can contain chimeric reads spanning human and mouse
genomes. This pipeline identifies, classifies, and extracts those
reads for downstream phylogenetic and instability analysis.

## Pipeline steps
Raw FASTQ
↓
FastQC (raw QC)
↓
fastp (adapter trimming, Q25, min length 75bp)
↓
FastQC (post-trim QC)
↓
BWA-MEM (align to combined hu38+mo39 reference)
↓
SAMtools sort + index + flagstat
↓
MAPQ > 20 filter (exclude secondary/supplementary)
↓
idxstats + awk (count human vs mouse mapped reads)
↓
SA:Z tag extraction (chimeric read identification)
↓
Human/mouse classification by NCBI accession pattern
↓
SAMtools fasta (extract chimeric sequences)
## Sample types analysed
- MDA-MB-231 lung metastasis (metastasis study)
- A375 melanoma cells and clones
- Mixed 4T1 + MDA-MB-231 (heterogeneity study)
- Keratinocytes nuclear vs extracellular DNA
- C-PCF-P100 nuclear vs extracellular DNA

## Usage

```bash
# 1. Edit paths and parameters
nano config/pipeline_config.sh

# 2. Submit to HPC queue
qsub scripts/01_wgs_chimeric_pipeline.sh

# 3. Monitor job
qstat -u $USER
```

## Requirements
fastqc/0.12.1
fastp/0.24
bwa/0.7.18
samtools/1.21
java/17
Trimmomatic/0.39
## Key output files
- `*.bam` — aligned reads (human+mouse combined reference)
- `*_MAPQ20.bam` — high-confidence filtered alignments
- `*_MAPQ20.map` — per-chromosome read count summary
- `human_human_SA_classified.bed` — chimeric read coordinates
- `human_reads.fa` — extracted chimeric sequences for BLAST

## Reference genome
Combined reference: human GRCh38 (hg38) + mouse GRCm39 (mm39)
concatenated into a single FASTA for simultaneous alignment.

## Author
Ashlesha Pande — Senior Research Fellow  
ACTREC, Tata Memorial Centre, Mumbai  
ashlesha543@gmail.com
