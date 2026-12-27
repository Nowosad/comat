
<!-- README.md is generated from README.Rmd. Please edit that file -->

# comat

<!-- badges: start -->

[![R-CMD-check](https://github.com/Nowosad/comat/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Nowosad/comat/actions/workflows/R-CMD-check.yaml)
[![Codecov test coverage](https://codecov.io/gh/Nowosad/comat/branch/master/graph/badge.svg)](https://app.codecov.io/gh/Nowosad/comat?branch=master)
[![CRAN status](https://www.r-pkg.org/badges/version/comat)](https://CRAN.R-project.org/package=comat)
[![CRAN downloads](https://cranlogs.r-pkg.org/badges/comat)](https://CRAN.R-project.org/package=comat)
<!-- badges: end -->

**comat** creates co-occurrence matrices and vectors from categorical raster data.
It supports single-layer, multi-layer and weighted analyses, as well as information-theoretic measures of spatial patterns.

## Installation

You can install the released version of **comat** from
[CRAN](https://CRAN.R-project.org) with:

``` r
install.packages("comat")
```

You can install the development version from
[GitHub](https://github.com/) with:

``` r
# install.packages("remotes")
remotes::install_github("Nowosad/comat")
```

## Examples

By default, `get_coma()` counts pairs of cells that share an edge.

``` r
library(comat)
data(raster_x)
raster_x
#>      [,1] [,2] [,3]
#> [1,]    1    1    3
#> [2,]    1    3    3
#> [3,]    2    2    3

com = get_coma(raster_x)
com
#>   1 2 3
#> 1 4 1 3
#> 2 1 2 2
#> 3 3 2 6
```

Rows represent the focal cell’s category and columns represent its neighbour’s category.
For example, `com[1, 3]` is 3 because three edges connect categories 1 and 3.

Mutual information measures how much knowing a cell’s category tells us about its neighbour’s category.

``` r
it_metric(com, metric = "mutinf")
#> [1] 0.07216139
```

To weight each pair by the mean of the two cells’ weights, use `get_wecoma()`.

``` r
data(raster_w)
raster_w
#>      [,1] [,2] [,3]
#> [1,]    2    2    9
#> [2,]    6    4    9
#> [3,]    4    8    9
get_wecoma(raster_x, raster_w)
#>      1    2    3
#> 1 12.0  5.0 13.5
#> 2  5.0 12.0 14.5
#> 3 13.5 14.5 49.0
```

## Documentation

For more examples see the package’s vignettes:

1.  [A co-occurrence matrix (coma)
    representation](https://jakubnowosad.com/comat/articles/coma.html)
2.  [A weighted co-occurrence matrix (wecoma)
    representation](https://jakubnowosad.com/comat/articles/wecoma.html)
3.  [An integrated co-occurrence matrix (incoma)
    representation](https://jakubnowosad.com/comat/articles/incoma.html)

## Contribution

Contributions to this package are welcome. The preferred method of
contribution is through a GitHub pull request. Feel free to contact me
by creating [an issue](https://github.com/Nowosad/comat/issues).

## Citation

To cite `comat` in publications, please use [this paper](https://doi.org/10.1080/13658816.2021.1893324).

Nowosad J, Stepinski TF (2021) Pattern-based identification and mapping
of landscape types using multi-thematic data, International Journal of
Geographical Information Science, DOI: 10.1080/13658816.2021.1893324

LaTeX/BibTeX version can be obtained with:

    library(comat)
    citation("comat")
