#!/bin/bash

FASTA="data/Top_5_homologous_seq.fasta"
OUTPUT="results/cysteine_percentage.txt"

awk '
/^>/ {
  if (seq) {
    c=gsub(/C/, "", seq)
    percentage=(length(seq) > 0 ? c/length(seq)*100 : 0)
    printf("%s  %.2f%%\n", header, percentage)
  }
  header=$0
  seq=""
  next
}
{ seq=seq $0 }
END {
  if (seq) {
    c=gsub(/C/, "", seq)
    percentage=(length(seq) > 0 ? c/length(seq)*100 : 0)
    printf("%s  %.2f%%\n", header, percentage)
  }
}' "$FASTA" > "$OUTPUT"

echo "Cysteine percentages saved to $OUTPUT"

