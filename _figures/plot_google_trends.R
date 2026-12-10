# Monthly Google Trends indices for the Netherlands. Run with render.R.
trends <- read.csv(
    file.path(figure_dir, "google_trends.csv"),
    colClasses = c("Date", "character", "integer")
)

colors <- c(MDMA = "#007BFF", Cocaine = "#D66B00", Hashish = "#008579", Heroin = "#88449A")
line_types <- c(Cocaine = "solid", Hashish = "62", Heroin = "23", MDMA = "4131")
series_order <- names(colors)

axis_dates <- seq(as.Date("2004-01-01"), max(trends$date), by = "4 years")
reference_date <- as.Date("2016-10-01")

plot <- ggplot(trends, aes(date, trend_index, color = series)) +
    geom_vline(xintercept = reference_date, color = "grey30", linetype = "dashed", linewidth = 0.75) +
    geom_line(aes(linetype = series), linewidth = 2.5, alpha = 0.78, lineend = "round") +
    scale_color_manual(
        values = colors, breaks = series_order,
        guide = guide_legend(override.aes = list(alpha = 1))
    ) +
    scale_linetype_manual(values = line_types, breaks = series_order) +
    scale_x_date(breaks = axis_dates, date_labels = "%Y", expand = expansion(mult = c(0.045, 0.025))) +
    scale_y_continuous(breaks = seq(0, 100, 20), limits = c(0, 100), expand = expansion(mult = 0.025)) +
    labs(x = NULL, y = "Google trend index", color = NULL, linetype = NULL) +
    theme_minimal(base_family = "Lato") +
    theme(
        plot.background = element_blank(),
        axis.title.y = element_text(size = 56, margin = margin(r = 14)),
        axis.text = element_text(size = 52),
        axis.text.x = element_text(margin = margin(t = 10)),
        axis.text.y = element_text(margin = margin(r = 8)),
        panel.grid.major = element_line(color = "grey80"),
        panel.grid.minor = element_blank(),
        legend.position = "bottom",
        legend.box.spacing = grid::unit(20, "pt"),
        legend.text = element_text(size = 42),
        legend.key.width = grid::unit(2.4, "cm"),
        legend.key.spacing.x = grid::unit(0.35, "cm"),
        plot.margin = margin(16, 20, 12, 20)
    )

# Match the website map's 300 dpi export and on-page text scale.
text_options <- showtext::showtext_opts(dpi = 192)
ggsave(file.path(asset_dir, "google_trends.png"), plot,
       device = ragg::agg_png, width = 12, height = 9, dpi = 300, bg = "transparent")
showtext::showtext_opts(text_options)
