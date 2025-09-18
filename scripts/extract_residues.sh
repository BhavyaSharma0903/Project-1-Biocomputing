#!/bin/bash

INPUT="data/Top_5_homologous_seq.fasta"
OUTPUT="results/TP53_special_sequences.fasta"
awk '
BEGIN { seq=""; header="" }
/^>/ {
    if (seq != "" && seq ~ /[AVILMFWY][RKDEH][FWY]/) {
        print header
        print seq
    }
    header=$0
    seq=""
    next
}
{
    seq = seq $0
}
END {
    if (seq != "" && seq ~ /[AVILMFWY][RKDEH][FWY]/) {
        print header
        print seq
    }
}' "$INPUT" > "$OUTPUT"

echo "Sequences with hydrophobic-charged-aromatic residues saved to $OUTPUT"

