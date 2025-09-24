

# Initialise a new git repo
git init

# Create directory structure
mkdir -p data \
         results \
         nf \
         tests/nf-test \
         tests/python \
         .github/workflows


# Create placeholder files
touch main.nf \
      nextflow.config \
      Dockerfile \
      environment.yml \
      .github/workflows/ci.yml \
      Makefile

    #   tests/python/test_vcf.py \
    #   tests/nf-test/main.nf.test \

# Populate files with boilerplate text



# Commit initial code skeleton
git add .
git commit -m "initial project skeleton with pipeline, tests, and docs"

# Show commit log - check that the commit worked
git log --oneline


# Pull docker containers
# docker pull community.wave.seqera.io/library/samtools:1.22.1--eccb42ff8fb55509
# docker pull community.wave.seqera.io/library/gatk4:4.6.2.0--295bcaadd4b2818c

# docker pull community.wave.seqera.io/library/nextflow:25.04.7--7146866a968c78d0

# docker run -it -v ./:/work community.wave.seqera.io/library/nextflow:25.04.7--7146866a968c78d0 bash

# nextflow run nextflow/main.nf



### Install nextflow and javs (for nextflow to work)

# In WSL2 Ubuntu

# Prereq: Java (Temurin/OpenJDK 17–21)
sudo apt-get update && sudo apt-get install -y openjdk-17-jre

# Install Nextflow (single file)
curl -s https://get.nextflow.io | bash
sudo mv nextflow /usr/local/bin/   # or: mv nextflow ~/.local/bin && export PATH="$HOME/.local/bin:$PATH"
nextflow -version


# Create the input file for samtools
ls -l data/bam/*.bam | cut -f9 -d' ' | awk '{print "/home/shehata/vcf-ci-pipeline/" $0}' > data/sample_bams.txt


# Run the pipeline
nextflow run main.nf




nextflow log
nextflow clean -before scruffy_nobel -n # dryrun
nextflow clean -before scruffy_nobel -f # force

rm -rf work/ .nextflow*


### nf-test ###

# Install nf-test
curl -fsSL https://get.nf-test.com | bash
# wget -qO- https://get.nf-test.com | bash

# Move executable to a directory in your PATH
sudo mv nf-test /usr/local/bin

# Initialise nf-test
nf-test init

# generate a test case for the process 
nf-test generate process modules/samtools_index.nf
nf-test generate process modules/gatk_hapcall.nf

nf-test generate pipeline main.nf


nf-test test tests/modules/samtools_index.nf.test 
nf-test test tests/modules/gatk_hapcall.nf.test 

nf-test test tests/main.nf.test

# Add a .gitignore file, open it in the editor and add all the files & directories that you do NOT want to track on GitHub
touch .gitignore
code .gitignore


# Create a new github repo called 'vcf-ci-pipeline'
# https://github.com/new

# Push your repo from the command line
git remote add origin https://github.com/saifshehata/vcf-ci-pipeline.git # add the repo to which you want to push
git branch -M main # rename master branch to main

git add .
git commit -m "Minimum working nextflow pipeline with nf-tests"

git push -u origin main # use 'git push' from now on


# Add CI/CD pipeline instructions
code .github/workflows/ci.yml

git add .
git commit -m "Added CI pipeline"
git push