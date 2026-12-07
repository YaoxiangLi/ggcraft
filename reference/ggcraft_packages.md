# List all packages in ggCraft

List all packages in ggCraft

## Usage

``` r
ggcraft_packages(include_self = TRUE, stage = c("all", "core", "development"))
```

## Arguments

- include_self:

  Include ggcraft in the list?

- stage:

  Which release stage to return: \`"all"\`, \`"core"\`, or
  \`"development"\`.

## Value

A character vector of package names.

## Examples

``` r
ggcraft_packages()
#> [1] "ggvolcano"  "ggpca"      "ggpower"    "ggheat"     "ggpalettes"
#> [6] "ggsp"       "ggcraft"   
```
