# ggcraft

`ggcraft` is the entry point for a family of R packages focused on
publication-ready plots and interactive visualization tools.

The stable core currently contains:

- [`ggvolcano`](https://github.com/YaoxiangLi/ggvolcano) for volcano plots.
- [`ggpca`](https://github.com/YaoxiangLi/ggpca) for PCA, t-SNE, and UMAP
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
ggcraft_conflicts()
```

Loading `ggcraft` attaches the stable core packages and reports conflicts.
Set `options(ggcraft.quiet = TRUE)` to suppress startup output.

## Ecosystem roadmap

Packages move into the stable core after they have a documented plotting API,
tests, continuous integration, and a public release. Active projects include
`ggpower`, `ggdot`, `ggheat`, `ggmanhattan`, `ggwaterfall`, and `ggscrna`.
