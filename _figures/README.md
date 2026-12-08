# Rebuild the website figures

From the repository root, run:

```sh
Rscript _figures/render.R
```

The script needs R and the `ggplot2`, `ragg`, `readxl`, `showtext`, and `sysfonts` packages. It uses the bundled Lato font and writes transparent 12 × 9 inch PNGs to `assets/` at 300 dpi for the coffeeshop map and Google Trends chart and 150 dpi for the other figures.

| Figure | Input | Output |
| --- | --- | --- |
| Madrid Central and NO₂ at Plaza del Carmen | `madrid_central_no2.csv` contains monthly estimates and 90% conformal confidence sets. Month 0 is December 2018. | `assets/madrid_central_no2.png` |
| Parenting workshop effects | `Table 11.xlsx` contains treatment estimates and standard errors for observed and self-reported outcomes. The plot draws 95% normal confidence intervals. | `assets/parenting_workshop_effects.png` |
| Change in coffeeshop access, 1999–2024 | `coffeeshop_access_map_data.csv` contains kriged changes in distance to the nearest located coffeeshop on a 500 m grid. Blue indicates shorter distances and orange indicates longer distances. | `assets/coffeeshop_access_map.png` |
| Google search interest in the Netherlands | `google_trends.csv` contains monthly indices for Cocaine, Hashish, Heroin, and MDMA from 2004 to 2024. The dashed vertical line marks October 2016. | `assets/google_trends.png` |

These inputs contain the estimates used to draw the figures and support reproducing the plots from those estimates.

`netherlands_outline.csv` contains boundary coordinates in EPSG:28992 from the dissolved CBS 2022 generalized municipal boundaries used to mask the coffeeshop access grid.
