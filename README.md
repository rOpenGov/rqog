
<!-- README.md is generated from README.Rmd. Please edit that file -->

# rqog-package: download data from the Quality of Government Institute data <a href='https://ropengov.github.io/rqog/'><img src='man/figures/logo.png' align="right" height="139" /></a>

<!-- badges: start -->

[![rOG-badge](https://ropengov.github.io/rogtemplate/reference/figures/ropengov-badge.svg)](http://ropengov.org/)
[![Lifecycle:
maturing](https://img.shields.io/badge/lifecycle-maturing-blue.svg)](https://www.tidyverse.org/lifecycle/#maturing)
[![CRAN
status](https://www.r-pkg.org/badges/version/rqog)](https://CRAN.R-project.org/package=rqog)
<!-- badges: end -->

Download the latest and archived datasets from the [Quality of
Government Institute](https://www.gu.se/en/quality-government/qog-data)
using the function `read_qog()`. See
[`?read_qog`](http://ropengov.github.io/rqog/reference/read_qog.html)
for help and [package
vignette](http://ropengov.github.io/rqog/articles/rqog_tutorial.html)
for more examples.

The package also contains a Shiny app (`run_app()`) for browsing
metadata and data locally. A separate web app for displaying the data,
maintained by the package author, is available at
[app.vaphana.com/rqog](https://app.vaphana.com/rqog/). For a selection
of web apps provided by the Quality of Government Institute itself, see
[the QoG data page](https://www.gu.se/en/quality-government/qog-data).

## Installation

``` r
remotes::install_github("ropengov/rqog")
```

## Use

**Download data**

``` r
library(rqog)
dat <- read_qog(which_data = "standard", data_type = "time-series")
```

**Browse metadata**

``` r
library(rqog)
meta_std_ts_2026[grepl("human development", meta_std_ts_2026$name, ignore.case = TRUE),]
#>          code                    name value label   class
#> 1341  iiag_hd Human Development Score    NA  <NA> numeric
#> 1645 undp_hdi Human Development Index    NA  <NA> numeric
```

**Create metadata from labelled data**

``` r
d <- read_qog(which_data = "basic", data_type = "cross-sectional", file_format = "dta")
meta <- create_metadata(d)
```

**Plot an indicator**

``` r
library(ggplot2)
ggplot(dat[!is.na(dat$undp_hdi),], 
       aes(x = year, y = undp_hdi, color = cname)) + 
  geom_line() + 
  theme(legend.position = "none")
```

<img src="man/figures/README-unnamed-chunk-6-1.png" alt="" width="100%" />

## AI assistance

Parts of the 2026 update (version 0.5.2026) were developed with assistance
from AI models, including Anthropic's Claude, QWEN4 35B-A3B, and DeepSeek
V4.1 Flash 1214. The package is maintained by its human authors and remains
released under the MIT licence.

Copyright (C) 2012-2026 Markus Kainu <markus.kainu@kapsi.fi>.
MIT-licence.

## Disclaimer

This package is in no way officially related to or endorsed by Quality
of Government Institute.
