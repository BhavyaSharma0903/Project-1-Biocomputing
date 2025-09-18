#!/bin/bash
# % of GC content in all FASTA files inside data

for f in data/*.fasta
do
    gc_percent=$(sed '/^>/d' "$f" | \
                 awk '{gc+=gsub(/[GCgc]/,""); total+=length($0)} END {print (gc/total)*100}')
    echo "$(basename $f): GC% = $gc_percent" >> results/gc_contents.txt
done

echo "GC content saved/gc_contents.txt"

