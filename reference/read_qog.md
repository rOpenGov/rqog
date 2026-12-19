# Retrieve and Read Quality of Government Institute data in R

Download data from the Quality of Government Institute at
<https://www.qogdata.pol.gu.se/data/>

## Usage

``` r
read_qog(
  which_data = c("basic", "standard", "std", "oecd"),
  data_type = c("time-series", "cross-sectional"),
  year = .qog_latest_year,
  data_dir = NULL,
  file_format = c("csv", "dta", "sav", "xlsx"),
  download_only = FALSE,
  cache = TRUE,
  update_cache = FALSE
)
```

## Arguments

- which_data:

  A string. Specify the name of the QoG data set to retrieve. Currently
  available `"basic"`, `"standard"` (or `"std"`) or `"oecd"`.

- data_type:

  A string. Specify whether you want cross-sectional or time-series QoG
  data set to retrieve. Currently available `"time-series"` or
  `"cross-sectional"`.

- year:

  numeric. Specify the year of the dataset. Year refers to the
  publication year of the dataset not the year of a particular data
  point. Defaults to the latest release year (currently `2026`).

- data_dir:

  a path to a cache directory. The directory have to exist. The `NULL`
  (default) uses and creates 'rqog' directory in the temporary directory
  from [`tempdir`](https://rdrr.io/r/base/tempfile.html).

- file_format:

  A string. Specify the file format you want to download and import.
  Currently available `"csv"`, `"dta"`, `"sav"` or `"xlsx"`. Note that
  only `"dta"` files of recent releases contain variable and value
  labels.

- download_only:

  a logical whether to only download and save the dataset and skip
  importing in R. Default is `FALSE`.

- cache:

  a logical whether to do caching. Default is `TRUE`.

- update_cache:

  a logical whether to update cache. Default is `FALSE`.

## Value

A `data.frame` for `"csv"`, a tibble for `"dta"`, `"sav"` and `"xlsx"`.
With `download_only = TRUE` the path of the downloaded file, invisibly.

## Author

Markus Kainu \<markus.kainu(at)kapsi.fi\>

## Examples

``` r
if (FALSE) { # \dontrun{
dat <- read_qog(which_data = "basic", year = 2026)
} # }
```
