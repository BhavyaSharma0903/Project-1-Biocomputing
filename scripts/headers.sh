#!/bin/bash
# Extract headers from all FASTA files in data folder

for f in data/*.fasta
do
    grep "^>" "$f" >> results/header.txt
done

echo "Headers are saved"
