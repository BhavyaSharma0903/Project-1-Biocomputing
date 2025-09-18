#!/bin/bash

FASTA="data/Top_5_homologous_seq.fasta"
OUTPUT="results/longest_seq_id_length_freq.txt"

awk '
BEGIN { header=""; seq="" }
/^>/ {
  if (seq != "") {
    len=length(seq)
    if (len > maxlen) {
      maxlen=len
      maxheader=header
      maxseq=seq
    }
  }
  header=$0
  seq=""
  next
}
{ seq=seq $0 }
END {
  if (seq != "") {
    len=length(seq)
    if (len > maxlen) {
      maxlen=len
      maxheader=header
      maxseq=seq
    }
  }

  print "Longest sequence ID:", maxheader > "'"$OUTPUT"'"
  print "Length:", maxlen >> "'"$OUTPUT"'"
  print "\nAmino Acid Frequencies:" >> "'"$OUTPUT"'"
  split(maxseq, aa, "")
  for (i in aa) {
    count[aa[i]]++
  }
  for (a in count) {
    printf("%s\t%d\n", a, count[a]) >> "'"$OUTPUT"'"
  }
}' "$FASTA"

echo "Report saved to $OUTPUT"

