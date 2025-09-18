INPUT="results/alanine_info.pdb"
OUTPUT="results/alanine_pairwise_dist.txt"
printf "%-10s | %-10s | %-10s\n" "Residue_i" "Residue_j" "Distance" > $OUTPUT

awk '
{
    res[NR]=$3; x[NR]=$5; y[NR]=$6; z[NR]=$7
}
END{
    for(i=1;i<=NR;i++){
        for(j=i+1;j<=NR;j++){
            dx=x[i]-x[j]; dy=y[i]-y[j]; dz=z[i]-z[j];
            dist=sqrt(dx*dx + dy*dy + dz*dz);
            # Pipe-separated, fixed-width columns
            printf "%-10s | %-10s | %10.3f\n", res[i], res[j], dist
        }
    }
}
' $INPUT >> $OUTPUT

echo "Pairwise distances saved in $OUTPUT"





