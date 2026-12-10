# Madrid Central and NO2 at Plaza del Carmen, month by month.
#
# Effect of the low-emission zone on the daily mean of NO2 at Plaza del Carmen,
# the station inside the zone, against the other Madrid-city stations, with 90%
# conformal confidence sets. Month 0 = December 2018, the first month of the
# zone; the dotted line marks July 2019, the moratorium on fines.
#
# Run with render.R. The input columns are:
#   month, k     calendar month and months since the launch
#   effect       estimated effect on NO2 (µg/m³)
#   lo90, hi90   90% confidence set

d <- read.csv(file.path(figure_dir, "madrid_central_no2.csv"))
col <- "#007bff"
label <- function(x, text) {
  annotate("text", x = x, y = 18.5, label = text, angle = 90, hjust = 1, vjust = 0,
           family = "Lato", size = 13, color = "grey25")
}

p <- ggplot(d, aes(x = k, y = effect)) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "black", linewidth = 1.5) +
  geom_vline(xintercept = -0.5, linetype = "solid", color = "grey35", linewidth = 1.2) +
  geom_vline(xintercept = 6.5, linetype = "dotted", color = "grey35", linewidth = 1.2) +
  label(-1.9, "Launch") +
  label(5.1, "Moratorium") +
  geom_errorbar(aes(ymin = lo90, ymax = hi90), color = col, width = 0.5, linewidth = 1.1) +
  geom_point(color = col, size = 4.5) +
  scale_x_continuous(breaks = seq(-48, 12, 12), limits = c(-48.5, 15.5), expand = c(0, 0)) +
  scale_y_continuous(breaks = seq(-30, 20, 10), limits = c(-30, 20), expand = c(0, 0)) +
  labs(x = "Months since launch", y = "Effect on NO₂ (µg/m³)") +
  theme_minimal() +
  theme(
    text = element_text(size = 18, family = "Lato"),
    axis.title.x = element_text(size = 56, margin = margin(t = 18)),
    axis.title.y = element_text(size = 56, margin = margin(r = 20)),
    axis.text = element_text(size = 52),
    axis.ticks = element_line(colour = NA),
    axis.ticks.length = unit(0.5, "cm"),
    panel.grid.major = element_line(color = "grey80"),
    panel.grid.minor = element_blank(),
    plot.background = element_blank(),
    plot.margin = margin(t = 55, r = 15, b = 10, l = 10)
  )

ggsave(file.path(asset_dir, "madrid_central_no2.png"), p,
       device = ragg::agg_png, width = 12, height = 9, dpi = 150, bg = "transparent")
