# ggcraft

`ggcraft` is the entry point for a family of R packages focused on
publication-ready plots and interactive visualization tools.

The stable core currently contains:

- [`ggvolcano`](https://github.com/YaoxiangLi/ggvolcano) for volcano plots.
- [`ggpca`](https://github.com/YaoxiangLi/ggpca) for PCA, t-SNE, and UMAP
  visualizations.

Official development extensions are:

- [`ggpower`](https://github.com/YaoxiangLi/ggpower) for statistical power and
  sample-size analysis.
- [`ggdot`](https://github.com/YaoxiangLi/ggdot) for dot and bubble plots.
- [`ggheat`](https://github.com/YaoxiangLi/ggheat) for heatmaps.
- [`ggpalettes`](https://github.com/YaoxiangLi/ggpalettes) for scientific colour
  palettes and scales.
- [`ggmanhattan`](https://github.com/YaoxiangLi/ggmanhattan) for Manhattan and
  GWAS Q-Q plots.
- [`ggwaterfall`](https://github.com/YaoxiangLi/ggwaterfall) for response and
  cumulative waterfall charts.
- [`ggscrna`](https://github.com/YaoxiangLi/ggscrna) for single-cell RNA-seq
  visualizations.

## Installation

Install the stable CRAN packages and the development version of `ggcraft`:

```r
install.packages(c("ggvolcano", "ggpca"))
pak::pak("YaoxiangLi/ggcraft")
```

## Usage

```r
library(ggcraft)

ggcraft_packages()
ggcraft_packages(stage = "core")
ggcraft_packages(stage = "development")
ggcraft_conflicts()
```

Loading `ggcraft` attaches the stable core packages and reports conflicts.
Set `options(ggcraft.quiet = TRUE)` to suppress startup output.

## Ecosystem roadmap

Packages move from the official development registry into the stable core after
they have a documented plotting API, tests, continuous integration, and a CRAN
release. Only stable-core packages are attached automatically.
