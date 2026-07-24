# Conflicts between ggCraft and other packages

This function lists all the conflicts between packages in the ggCraft
collection (\`ggvolcano\` and \`ggpca\`) and other loaded packages.

## Usage

``` r
ggcraft_conflicts(only = NULL)
```

## Arguments

- only:

  Set this to a character vector to restrict to conflicts only with
  these packages.

## Details

There are no deliberate conflicts ignored, and any conflict will be
reported.

## Examples

``` r
ggcraft_conflicts()
#> No conflicts involving 'ggcraft' packages.
```
