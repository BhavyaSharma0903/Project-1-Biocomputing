#!/bin/bash
INPUT="data/TP53_2OCJ.pdb"
OUTPUT="results/alanine_info.pdb"

awk '$1=="ATOM" && $3=="CA" && $4=="ALA" && $5=="A" {
    printf "%-4s %-4s %-5s %-2s %8.3f %8.3f %8.3f\n", $3, $4, $6, $5, $7, $8, $9
}' "$INPUT" > "$OUTPUT"

echo "Saved extracted info to $OUTPUT"

