#!/bin/bash
TRANSLATION="results/TP53_CDS_translation.txt"
UNIPROT="data/TP53_uniprot.fasta"
OUTPUT="results/TP53_comparison.txt"

cds_seq=$(sed -n '3p' "$TRANSLATION")
uniprot_seq=$(grep -v "^>" "$UNIPROT" | tr -d '\n' | cut -c1-10)
{
    echo "Translation_of_CDS: $cds_seq"
    echo "UniProt (first 10): $uniprot_seq"
} > "$OUTPUT"

echo "Comparison saved to $OUTPUT"

