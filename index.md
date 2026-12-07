# ggcraft

`ggcraft` is the entry point for a family of R packages focused on
publication-ready plots and interactive visualization tools.

The stable core currently contains:

- [`ggvolcano`](https://github.com/YaoxiangLi/ggvolcano) for volcano
  plots.
- [`ggpca`](https://github.com/YaoxiangLi/ggpca) for PCA, t-SNE, and
  UMAP visualizations.

Official development extensions are:

- [`ggpower`](https://github.com/YaoxiangLi/ggpower) for statistical
  power and sample-size analysis.
- [`ggheat`](https://github.com/YaoxiangLi/ggheat) for heatmaps.
- [`ggpalettes`](https://github.com/YaoxiangLi/ggpalettes) for
  scientific colour palettes and scales.
- [`ggsp`](https://yaoxiangli.github.io/ggsp/) for spatial plots,
  including spatial proteomics.

## Installation

Install the package from GitHub.

``` r

# install.packages("pak")
pak::pak("YaoxiangLi/ggcraft")
```

## Quick start

``` r

library(ggcraft)

ggcraft_packages()
ggcraft_packages(stage = "core")
ggcraft_packages(stage = "development")
ggcraft_conflicts()
```

Loading `ggcraft` attaches the stable core packages and reports
conflicts. Set `options(ggcraft.quiet = TRUE)` to suppress startup
output.

## Ecosystem roadmap

Packages move from the official development registry into the stable
core after they have a documented plotting API, tests, continuous
integration, and a CRAN release. Only stable-core packages are attached
automatically.
