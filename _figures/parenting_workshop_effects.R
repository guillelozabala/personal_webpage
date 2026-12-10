# Parenting workshop effects from Table 11. Run with render.R.
table_11 <- readxl::read_excel(
    file.path(figure_dir, "Table 11.xlsx"),
    range = "B3:I5", col_names = FALSE, col_types = "text",
    .name_repair = "minimal"
)

# Columns B:E contain observed measures and F:I contain self-reported measures.
# The three rows contain outcome labels, treatment estimates, and standard errors.
tidy_table_11 <- data.frame(
    indicator = unlist(table_11[1, ], use.names = FALSE),
    coef = as.numeric(sub("\\*+$", "", unlist(table_11[2, ], use.names = FALSE))),
    se = as.numeric(unlist(table_11[3, ], use.names = FALSE)),
    dimension = rep(c("Observed", "Self-reported"), each = 4)
)

colors <- c("Observed" = "#007BFF", "Self-reported" = "#FF8400")
dodge <- position_dodge(width = 0.8)

plot_11 <- ggplot(tidy_table_11, aes(x = indicator, y = coef, color = dimension)) +
    geom_hline(yintercept = 0, linetype = "dashed", color = "black", linewidth = 1.5) +
    geom_errorbar(
        aes(ymin = coef - qnorm(0.975) * se, ymax = coef + qnorm(0.975) * se),
        position = dodge, width = 0.5, linewidth = 1.7
    ) +
    geom_point(position = dodge, size = 6) +
    scale_color_manual(values = colors, breaks = names(colors)) +
    scale_x_discrete(limits = c("Affection", "Encouragement", "Education", "Responsiveness")) +
    scale_y_continuous(breaks = seq(-0.2, 1, by = 0.2), limits = c(-0.2, 1), expand = c(0, 0)) +
    labs(x = NULL, y = "Coefficients", color = NULL) +
    theme_minimal() +
    theme(
        text = element_text(size = 18, family = "Lato"),
        axis.title.y = element_text(size = 56, margin = margin(r = 20)),
        axis.text = element_text(size = 52),
        axis.text.x = element_text(size = 40),
        axis.ticks = element_line(colour = NA),
        axis.ticks.length = unit(0.5, "cm"),
        panel.grid.major = element_line(color = "grey80"),
        panel.grid.minor = element_blank(),
        plot.background = element_blank(),
        legend.position = "bottom",
        legend.box.spacing = unit(20, "pt"),
        legend.text = element_text(size = 42),
        legend.key.spacing.x = unit(0.35, "cm"),
        plot.margin = margin(t = 55, r = 15, b = 10, l = 10)
    )

ggsave(file.path(asset_dir, "parenting_workshop_effects.png"), plot_11,
       device = ragg::agg_png, width = 12, height = 9, dpi = 150, bg = "transparent")
