# Use micromamba base image (lightweight, with conda/mamba preinstalled)
FROM mambaorg/micromamba:1.5.10

# Create a conda environment ("vcf-pipeline") with required tools
# -c conda-forge and -c bioconda are channels where bioinformatics packages live
# Versions pinned to the latest stable releases (as of Sep 2025)
RUN micromamba create -y -n vcf-pipeline -c conda-forge -c bioconda \
    python=3.12.6 \        # Latest stable Python
    pytest=8.3.3 \         # Python testing framework
    openjdk=21.0.4 \       # Java runtime for Nextflow / FastQC
    nextflow=24.04.4 \     # Workflow manager
    nf-test=0.9.2 \        # Testing framework for Nextflow
    bwa=0.7.18 \           # Classic BWA (includes bwa mem)
    bwa-mem2=2.2.1 \       # Faster BWA-MEM2
    samtools=1.21 \        # For BAM/CRAM manipulation
    bcftools=1.21 \        # For VCF/BCF manipulation
    fastqc=0.12.1 \        # Read quality control
    && micromamba clean -a -y   # Clean up package caches

# # Tell Docker to run all following shell commands inside bash with micromamba env activated
# SHELL ["/bin/bash", "-lc"]

# # Add conda environment binaries to PATH
# ENV PATH=/opt/conda/envs/bio/bin:$PATH

# # Set default working directory inside container
# WORKDIR /work