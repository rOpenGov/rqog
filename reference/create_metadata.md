# Create tidy metadata from a labelled data frame

Generates tidy metadata (one row per variable value) from an R data
frame read with haven — for example from the Stata (`.dta`) versions of
the QoG datasets via [`read_qog`](read_qog.md). Note that the SPSS
(`.sav`) files of the 2024 and later releases carry no labels, so use
`file_format = "dta"`. Numeric and character variables get a single row;
factor variables (those with value labels, and plain R factors) get one
row per labelled value.

## Usage

``` r
create_metadata(data)
```

## Arguments

- data:

  A data frame with variable and value labels, typically obtained from
  [`read_qog`](read_qog.md) with `file_format = "dta"`.

## Value

A `data.frame` with five columns:

- code:

  variable name in the data

- name:

  variable label; `"not applicaple"` (original spelling) when the
  variable has no label

- value:

  numeric value of a factor level; `NA` for numeric and character
  variables, and for character value labels

- label:

  value label text; `NA` for numeric and character variables

- class:

  one of `"numeric"`, `"character"` or `"factor"`

## Details

This is a base R reimplementation of `tidymetadata::create_metadata()`
by Markus Kainu (MIT licensed), rewritten without the dplyr and labelled
dependencies so that metadata generation stays part of this package. The
output is identical to `tidymetadata::create_metadata()` followed by
`select(code, name, value, label, class)`.

## Author

Markus Kainu \<markus.kainu(at)kapsi.fi\>

## Examples

``` r
if (FALSE) { # \dontrun{
d <- read_qog("basic", "time-series", year = 2026, file_format = "dta")
meta <- create_metadata(d)
} # }
```
