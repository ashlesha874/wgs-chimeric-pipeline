#!/bin/bash
#PBS -q hmq                                     
#PBS -N kerat_Nu_vs_exct                                            
#PBS -l select=1:ncpus=48:mem=500gb
#PBS -l walltime=98:00:00
                          



cd $PBS_O_WORKDIR

threads=25 

module load fastqc/0.12.1 Trimmomatic/0.39 bedtools bwa/0.7.18 samtools/1.21 fastp/0.24 java/17 


#mkdir -p ${outdir_raw_qc} ${trimmed_fastq} ${outdir_trim_qc} 

outdir_raw_qc="Raw_fastqc/" 
trimmed_fastq="Trimmed_fastq" 
outdir_trim_qc="Trimmed_fastqc/" 
#picard="/home/compbio/ethnicity/picard/build/libs/picard.jar"
#outdir="output/"
#gatk="/soft/gatk-4.6.0.0/gatk-package-4.6.1.0-1-g3fe011a-SNAPSHOT-local.jar"

mkdir -p ${outdir_raw_qc} ${trimmed_fastq} ${outdir_trim_qc}

date 

SAMPLE="Keratinocytes_extracellular" 
r1=${SAMPLE}_R1.fastq.gz 
r2=${SAMPLE}_R2.fastq.gz 


# Step 1: Run FastQC on raw reads 
#echo "Running FastQC on raw reads" 
#time fastqc -t 16 ${r1} ${r2} -o ${outdir_raw_qc} 
#zcat C_PCF_P_100_extracellular_R2.fastq.gz | wc -l


# Step 2: TrimmingKeratinocytes_extracellular.bam raw reads 
#echo "Trimming adapters" 
#time fastp -i ${r1} -I ${r2} --thread 16 -q 25 --length_required 75 --cut_right --cut_right_window_size 4 --cut_right_mean_quality 25 --detect_adapter_for_pe --trim_poly_g --trim_poly_x -o ${trimmed_fastq}/${SAMPLE}_R1_paired.fastq.gz -O ${trimmed_fastq}/${SAMPLE}_R2_paired.fastq.gz --unpaired1 ${trimmed_fastq}/${SAMPLE}_R1_unpaired.fastq.gz --unpaired2 ${trimmed_fastq}/${SAMPLE}_R2_unpaired.fastq.gz 

# Step 3: Run FastQC on trimmed reads 
#echo "Running FastQC on trimmed reads" 
#time fastqc -t 16 ${trimmed_fastq}/${SAMPLE}_R1_paired.fastq.gz ${trimmed_fastq}/${SAMPLE}_R2_paired.fastq.gz -o ${outdir_trim_qc} 

# Step 4: Indexing reference genome 
#echo "Indexing reference genome" 
#time bwa index -a bwtsw /home/trllab/Ashlesha/WGS/ref/hu38mo39_genomic.fna -p /home/trllab/Ashlesha/WGS/ref/bwa_combined/bwa_combined 
 

# Step 5:Aligning the genome
#echo "Aliging the genome"

#time bwa mem -M -t 25 -v 3 /home/trllab/Ashlesha/WGS/ref/bwa_combined/bwa_combined /home/trllab/Ashlesha/WGS/Nuclear_vs_extracellular/Keratinocytes/Trimmed_fastq/Keratinocytes_extracellular_R1_paired.fastq.gz /home/trllab/Ashlesha/WGS/Nuclear_vs_extracellular/Keratinocytes/Trimmed_fastq/Keratinocytes_extracellular_R2_paired.fastq.gz | samtools sort -@ 8 -o Keratinocytes_extracellular.bam

#samtools flagstat Keratinocytes_extracellular.bam

#Step 6: samtools indexing
#samtools index Keratinocytes_extracellular.bam

#Step7: getting the mapped reads information
#samtools idxstats Keratinocytes_extracellular.bam

#Step 8: Extracting reads that pass filter of MAPQ>20
#samtools view -b -q 20 -F 2304 Keratinocytes_extracellular.bam > Kera_extracellular_hu_mo_MAPQ20.bam


#Step 9: Reference species percentage 
#samtools idxstats Kera_extracellular_hu_mo_MAPQ20.bam > Kera_extracellular_hu_mo_MAPQ20.map

#Step 10: Counting Total number of mapped reads
#awk '{total+=$3} END {print "Total mapped reads:", total}' Kera_extracellular_hu_mo_MAPQ20.map


#Step 11: Counting total number of human reads
#awk '($1 ~ /^NC_0000(0[1-9]|1[0-9]|2[0-4])\./) || ($1 ~ /^NT_/) {human+=$3} END {print "Human mapped reads:", human}' Kera_extracellular_hu_mo_MAPQ20.map

#Step 12: Counting total number of mouse reads
#awk '$1 ~ /^NC_0000(6[7-9]|[7-9][0-9])\./ || $1 ~ /^NW_/ {mouse+=$3} END {print "Mouse mapped reads:", mouse} ' Kera_extracellular_hu_mo_MAPQ20.map


#STEP 13: Calculating the number of unmapped reads
#samtools view -c -f 4 Keratinocytes_extracellular.bam

#samtools view Kera_extracellular_hu_mo_MAPQ20.bam \
#| awk 'BEGIN{OFS="\t"}
#{
#  primary_chr=$3
#  start=$4-1
#  mapq=$5
#  strand = and($2,16) ? "-" : "+"

  # calculate alignment length from CIGAR
#  cigar=$6
#  len=0
#  while (match(cigar, /[0-9]+[MIDNSHP=X]/)) {
#   op=substr(cigar, RSTART+RLENGTH-1, 1)
#    val=substr(cigar, RSTART, RLENGTH-1)
#    if (op ~ /[M=XDN]/) len+=val
#    cigar=substr(cigar, RSTART+RLENGTH)
#  }
#  end=start+len
#
#  # parse SA tag
#  for (i=12; i<=NF; i++) {
#    if ($i ~ /^SA:Z:/) {
#      split($i,a,":")
#      split(a[3],b,",")
#      sa_chr=b[1]
#
#      # restrict to HUMAN + HUMAN
#      if (primary_chr ~ /^NC_0000(0[1-9]|1[0-9]|2[0-4])\.|^NT_/ &&
#          sa_chr      ~ /^NC_0000(0[1-9]|1[0-9]|2[0-4])\.|^NT_/) {
#
#        if (primary_chr == sa_chr)
#          class="SAME_CHR"
#        else
#          class="DIFF_CHR"
#
#        print primary_chr, start, end, \
#              $1"|SA:"sa_chr"|"class, mapq, strand
#      }
#    }
#  }
#}' > human_human_SA_classified.bed

#awk '{split($4,a,"|"); print a[1]}' human_human_SA_classified.bed \
#| sort -u > human_human_readIDs.txt


#samtools view -b \
#  -N human_human_readIDs.txt \
#  Kera_extracellular_hu_mo_MAPQ20.bam \
#  > human_human_chimeric.bam

#samtools fasta human_human_chimeric.bam > human_human_chimeric_reads.fa

samtools fasta Kera_extracellular_hu_mo_MAPQ20.bam > human_reads.fa



##Step 22:Converting the read.tsv file to fasta file

#awk '{print ">"$1"\n"$2}' read_id_sequence.tsv > human.fasta
