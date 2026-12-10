# Kriged changes in straight-line distance to the nearest located coffeeshop.
# Run with render.R. Negative values mean the nearest shop became closer.
d <- read.csv(file.path(figure_dir, "coffeeshop_access_map_data.csv"))
outline <- read.csv(file.path(figure_dir, "netherlands_outline.csv"))

# Add transparent cells to keep the raster spacing regular.
grid <- expand.grid(
  x_m = seq(min(d$x_m), max(d$x_m), by = 500),
  y_m = seq(min(d$y_m), max(d$y_m), by = 500)
)
grid <- merge(grid, d, by = c("x_m", "y_m"), all.x = TRUE)

map <- ggplot(grid, aes(x_m, y_m, fill = change_km)) +
  geom_raster(interpolate = TRUE) +
  geom_path(
    data = outline, aes(x_m, y_m, group = ring),
    colour = "black", linewidth = 0.18, linejoin = "round", inherit.aes = FALSE
  ) +
  coord_fixed(expand = FALSE) +
  scale_fill_gradientn(
    colours = c("#003E80", "#007BFF", "#E5E5E5", "#FF8400", "#9C4500"),
    values = (c(-30, -2, 0, 2, 30) + 30) / 60,
    limits = c(-30, 30),
    breaks = c(-30, -15, 0, 15, 30),
    labels = c("−30 (closer)", "−15", "0", "+15", "+30 (farther)"),
    na.value = "transparent",
    name = "Km",
    guide = guide_colourbar(
      title.position = "top",
      barheight = grid::unit(9, "cm"),
      barwidth = grid::unit(0.7, "cm"),
      ticks.colour = "#EEEEEE",
      nbin = 512
    )
  ) +
  labs(title = "Change in distance to nearest coffeeshop, 1999-2024") +
  theme_void(base_family = "Lato") +
  theme(
    plot.background = element_blank(),
    plot.title.position = "plot",
    plot.title = element_text(size = 52, hjust = 0.5, margin = margin(b = 22)),
    legend.title = element_text(size = 38, margin = margin(b = 14)),
    legend.text = element_text(size = 32, margin = margin(l = 8)),
    legend.box.spacing = grid::unit(1.05, "cm"),
    plot.margin = margin(16, 20, 16, 20)
  )

# Double the text rasterization DPI to preserve its size when the PNG is displayed.
text_options <- showtext::showtext_opts(dpi = 192)
ggsave(file.path(asset_dir, "coffeeshop_access_map.png"), map,
       device = ragg::agg_png, width = 12, height = 9, dpi = 300, bg = "transparent")
showtext::showtext_opts(text_options)
