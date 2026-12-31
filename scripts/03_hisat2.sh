cd ~/airway-rnaseq-hisat2
rm -f reference/grch38_genome.tar.gz

cat << 'EOF' > ~/airway-rnaseq-hisat2/scripts/03_hisat2.sh
#!/usr/bin/env bash
set -euo pipefail

for tool in hisat2 samtools; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "$tool was not found. Activate the environment first: conda activate rnaseq-tools"
        exit 1
    fi
done

threads=4
index=reference/hisat2_grch38/genome
outdir=results/03_hisat2

cd ~/airway-rnaseq-hisat2
mkdir -p "$outdir"

for sample in $(cut -f 1 metadata/samples.tsv); do
    [[ -z "$sample" ]] && continue
    echo "HISAT2: $sample"

    hisat2 -p "$threads" --dta -x "$index" \
        -1 "results/02_trimmed/fastp/${sample}_1.fastq.gz" \
        -2 "results/02_trimmed/fastp/${sample}_2.fastq.gz" \
        --summary-file "${outdir}/${sample}.summary.txt" \
    | samtools sort -@ 2 -m 256M -o "${outdir}/${sample}.bam" -

    samtools index "${outdir}/${sample}.bam"
done

grep -H "overall" "${outdir}"/*.summary.txt
EOF

chmod +x ~/airway-rnaseq-hisat2/scripts/03_hisat2.sh