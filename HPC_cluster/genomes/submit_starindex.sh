#!/bin/bash

# Set a name for the job (-J or --job-name).
#SBATCH --job-name=STAR_INDEX

# Set the file to write the stdout and stderr to (if -e is not set; -o or --output).
#SBATCH --output=logs/%x-%j.log

# Set the number of cores (-n or --ntasks).
#SBATCH --ntasks=16

# Force allocation of the two cores on ONE node.
#SBATCH --nodes=1

# Set the total memory. Units can be given in T|G|M|K.
#SBATCH --mem=40G

# Optionally, set the partition to be used (-p or --partition).
#SBATCH --partition=medium

# Set the expected running time of your job (-t or --time).
# Formats are MM:SS, HH:MM:SS, Days-HH, Days-HH:MM, Days-HH:MM:SS
#SBATCH --time=04:00:00

export TMPDIR=/data/cephfs-1/home/users/${USER}/work/tmp
mkdir -p ${TMPDIR}

# Initialize and activate conda
source ~/.bashrc
conda activate RNAseq2

# Decompress genome FASTA file if it's gzipped
GENOME_DIR=/data/cephfs-1/home/users/falo10_c/work/genomes/Rat/ftp.ensembl.org/pub/release-115
GENOME_FA=${GENOME_DIR}/fasta/rattus_norvegicus/dna/Rattus_norvegicus.GRCr8.dna.primary_assembly.1.fa
GTF=${GENOME_DIR}/gtf/rattus_norvegicus/Rattus_norvegicus.GRCr8.115.gtf
STAR_INDEX=${GENOME_DIR}/rat_star_index

mkdir -p ${STAR_INDEX}

STAR \
  --runThreadN 16 \
  --runMode genomeGenerate \
  --genomeDir ${STAR_INDEX} \
  --genomeFastaFiles ${GENOME_FA} \
  --sjdbGTFfile ${GTF} \
  --sjdbOverhang 99

echo "Finished!"
date
