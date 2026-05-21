#!/bin/bash

# Set a name for the job (-J or --job-name).
#SBATCH --job-name=May14th_RNaseq_stringentSTAR3

# Set the file to write the stdout and stderr to (if -e is not set; -o or --output).
#SBATCH --output=logs/%x-%j.log

# Set the number of cores (-c or --cpus-per-task).
#SBATCH --cpus-per-task=2

# Force allocation of the two cores on ONE node.
#SBATCH --nodes=1

# Set the total memory. Units can be given in T|G|M|K.
#SBATCH --mem=8G

# Optionally, set the partition to be used (-p or --partition).
#SBATCH --partition=medium

# Set the expected running time of your job (-t or --time).
# Formats are MM:SS, HH:MM:SS, Days-HH, Days-HH:MM, Days-HH:MM:SS
#SBATCH --time=08:00:00

export TMPDIR=/data/cephfs-1/home/users/${USER}/scratch/tmp
export LOGDIR=logs/${SLURM_JOB_NAME}-${SLURM_JOB_ID}
mkdir -p $LOGDIR

eval "$($(which conda) shell.bash hook)"
conda activate RNAseq2

set -x

snakemake --profile=cubi-v1 -j 50 -k -p --restart-times=2
