script_arg <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
figure_dir <- dirname(normalizePath(sub("^--file=", "", script_arg), mustWork = TRUE))
asset_dir <- file.path(dirname(figure_dir), "assets")

library(ggplot2)
showtext::showtext_auto()
sysfonts::font_add("Lato", regular = file.path(figure_dir, "Lato-Regular.ttf"))

source(file.path(figure_dir, "madrid_central_no2.R"), local = new.env())
source(file.path(figure_dir, "parenting_workshop_effects.R"), local = new.env())
source(file.path(figure_dir, "replicate_coffeeshop_access_map.R"), local = new.env())
source(file.path(figure_dir, "plot_google_trends.R"), local = new.env())
