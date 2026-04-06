#!/bin/bash

set -e

mkdir -p ../results

# 1. FastQC
fastqc ../data/SRR1552444.fastq.gz -o ../results/

# 2. Trimming
trim_galore ../data/SRR1552444.fastq.gz -o ../results/

# 3. FastQC post-trimming
fastqc ../results/SRR1552444_trimmed.fq.gz -o ../results/

# 4. Index genome
hisat2-build ../data/GRCm38.primary_assembly.genome.fa ../results/genome_index

# 5. Alignment
hisat2 -k 1 -U ../results/SRR1552444_trimmed.fq.gz -x ../results/genome_index -S ../results/SRR1552444_k1_hisat2.sam

# 6. SAM → BAM
samtools view -bS ../results/SRR1552444_k1_hisat2.sam > ../results/SRR1552444_k1_hisat2.bam

# 7. Sort BAM
samtools sort ../results/SRR1552444_k1_hisat2.bam -o ../results/SRR1552444_k1_hisat2.sorted.bam

# 8. Index BAM
samtools index ../results/SRR1552444_k1_hisat2.sorted.bam

# 9. Qualimap
qualimap rnaseq --bam ../results/SRR1552444_k1_hisat2.sorted.bam -gtf ../data/gencode.vM10.annotation.gtf --java-mem-size=4000M -outdir ../results/rnaseq_qc_results

# 10. HTSeq-count
htseq-count -f bam -r pos -s no -t exon -i gene_id ../results/SRR1552444_k1_hisat2.sorted.bam ../data/gencode.vM10.annotation.gtf > ../results/counts.txt



