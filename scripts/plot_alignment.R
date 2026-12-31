# scripts/plot_alignment.R
# Plot HISAT2 alignment breakdown for N61311_untreated (102,000 single-end reads)

library(ggplot2)

df <- data.frame(
  Category = c("Uniquely Aligned\n(1 time)",
               "Multi-mapped\n(>1 time)",
               "Unaligned\n(0 times)"),
  Reads = c(87533, 7149, 7318),
  Percent = c(85.82, 7.01, 7.17)
)

df$Category <- factor(df$Category, levels = df$Category)

p <- ggplot(df, aes(x = Category, y = Percent, fill = Category)) +
  geom_col(width = 0.55, show.legend = FALSE) +
  geom_text(
    aes(label = paste0(Percent, "%\n(", format(Reads, big.mark = ",", trim = TRUE), " reads)")),
    vjust = -0.3,
    size = 3.8
  ) +
  scale_fill_manual(values = c("#2b8cbe", "#7bccc4", "#d95f0e")) +
  ylim(0, 105) +
  theme_minimal(base_size = 12) +
  labs(
    title = "HISAT2 Alignment Breakdown: N61311_untreated",
    subtitle = "102,000 single-end reads (GRCh38) | Overall alignment rate: 92.83%",
    x = "",
    y = "Percentage of Reads (%)"
  )

ggsave("results/alignment_plot.png", plot = p, width = 7, height = 5, dpi = 300)
