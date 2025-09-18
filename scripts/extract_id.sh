#!/bin/bash

INPUT="data/Top_5_homologous_seq.fasta"

OUTPUT="results/TP53_homolog_IDs.txt"

grep "^>" "$INPUT" | awk '{print $1}' | sed 's/^>//' > "$OUTPUT"

echo "Sequence IDs saved to $OUTPUT"

