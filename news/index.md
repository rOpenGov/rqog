# Changelog

## rqog 0.5.2026

- 2024, 2025 and 2026 data added. Default `year` in
  [`read_qog()`](../reference/read_qog.md) is now 2026.
- New function [`create_metadata()`](../reference/create_metadata.md)
  creates tidy metadata from labelled data (replaces the dependency on
  `tidymetadata`). Use `file_format = "dta"`: the SPSS files of the 2024
  and later releases carry no labels.
- [`read_qog()`](../reference/read_qog.md):
  - downloads files in binary mode, so `.dta` and `.sav` files are no
    longer corrupted on Windows
  - `cache = FALSE` works
  - arguments are validated with
    [`match.arg()`](https://rdrr.io/r/base/match.arg.html)
  - `download_only = TRUE` returns the path of the downloaded file
  - data is downloaded over https
  - `"social_policy"` data removed (no longer published by QoG)
- `ggplot2` and `tidyr` moved from Imports to Suggests, Shiny app
  dependencies added to Suggests.
- Shiny app defaults to the latest release.
- Unit tests added.

## rqog 0.4.2023

- 2023 data added

## rqog 0.4.2022

- 2022 data added
