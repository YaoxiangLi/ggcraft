# ggCraft logo, using ASCII or Unicode characters

Use
[`cli::ansi_strip()`](https://cli.r-lib.org/reference/ansi_strip.html)
to get rid of the colors.

## Usage

``` r
ggcraft_logo(unicode = cli::is_utf8_output())
```

## Arguments

- unicode:

  Whether to use Unicode symbols. Default is `TRUE` on UTF-8 platforms.

## Examples

``` r
ggcraft_logo()
#>                   _________                    _____   __   
#>    ____     ____  \_   ___ \ _______ _____   _/ ____\_/  |_ 
#>   / ___\   / ___\ /    \  \/ \_  __ \\__  \  \   __\ \   __\
#>  / /_/  > / /_/  >\     \____ |  | \/ / __ \_ |  |    |  |  
#>  \___  /  \___  /  \______  / |__|   (____  / |__|    |__|  
#> /_____/  /_____/          \/              \/                
#>          Craftsmanship of Building Beautiful Plots
```
