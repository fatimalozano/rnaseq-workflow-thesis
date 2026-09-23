# RNA-seq Differential Expression Pipeline

## Overview
This repository contains a reproducible RNA-seq analysis workflow for performing differential gene expression analysis and downstream biological interpretation. 

The pipeline is built using **Snakemake** and integrates common RNA-seq analysis tools for quality control, statistical modeling, visualization, and exploratory data analysis.

### Key Features
- Reproducible workflow management with Snakemake (FROM https://evodify.com/rna-seq-star-snakemake/)
- STAR alignment & HTseq for counts 
- Differential expression analysis using DESeq2    
- Principal Component Analysis (PCA) for sample clustering  
- Volcano plots for differential expression visualization  
- Heatmaps of selected genes
- Incorporation of BRETIGEA to flag glial derived genes

---

## Workflow Summary

1. **Raw data input**
   - FASTQ files organized per sample
   - Sample metadata defined in config.yaml file

2. **Quality Control**
   - Read quality assessment (e.g., FastQC/MultiQC)
   - Aggregated QC reporting across samples

3. **Preprocessing**
   - Used trimmed reads
   - Alignment to reference genome from gencode
   - Mouse (GRCm39) and Rat (GRCr8)

5. **Differential Expression Analysis**
   - DESeq2 normalization
   - Statistical testing for differential expression
   - Log2 fold change estimation

6. **Downstream Analysis & Visualization**
   - PCA plots for sample clustering
   - Volcano plots for differential expression results
   - Heatmaps of selected genes
   - EnrichGO from significant genes
   - BRETIGEA
      McKenzie, A.T., Wang, M., Hauberg, M.E. et al. Brain Cell Type Specific Gene Expression and Co-expression Network Architectures. Sci Rep 8, 8868 (2018). https://doi.org/10.1038/s41598-018-27293-5

---
