# Airway RNA-Seq Read Alignment with HISAT2

Simple, memory-safe RNA-seq alignment pipeline built on WSL2 (Ubuntu 24.04, 16 GB RAM laptop, ~7 GB allocated to WSL2) using **HISAT2 v2.2.3** and **samtools v1.25**.

## Workflow
1. Downloaded the prebuilt GRCh38 Ensembl index (`4.2 GB`, 8 `.ht2` files, `194` sequences).
2. Piped `hisat2 --dta` directly into `samtools sort -@ 2 -m 256M` (no intermediate SAM file written to disk).
3. Indexed the sorted BAM with `samtools index`.
4. Verified header sequence count (`194`) and counted spliced reads (`N` in CIGAR).
5. Plotted the alignment breakdown in R (`ggplot2`).

## Results (Test Run: `N61311_untreated`)
Subsampled to **102,000 complete raw single-end reads** (`SRR1039508`, mate 1):
- **Overall alignment rate:** `92.83%`
- **Uniquely aligned:** `87,533` (`85.82%`)
- **Multi-mapped:** `7,149` (`7.01%`)
- **Unaligned:** `7,318` (`7.17%`)
- **Primary mapped reads:** `94,682`
- **Spliced (intron-spanning) reads:** `13,099` (`13.83%` of primary mapped reads)

![HISAT2 Alignment Breakdown](results/alignment_plot.png)

## Reproducibility
- `scripts/03_hisat2.sh` - full paired-end loop script for all 8 samples in `metadata/samples.tsv`
- `scripts/plot_alignment.R` - generates the alignment summary chart
- `results/summaries/` - alignment summary text outputs
