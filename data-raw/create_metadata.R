# Generate the metadata datasets in data/ from the QoG data files.
#
# Run from the package root after updating .qog_latest_year in R/read_qog.R:
#   source("data-raw/create_metadata.R")
#
# Metadata is created from the Stata (.dta) files: the SPSS (.sav) files of
# the 2024 and later releases have no variable or value labels.
#
# Releases up to 2023 were generated with tidymetadata::create_metadata()
# from .sav (and some .dta) files; see the git history of
# inst/extras/create_metadata.R for the exact calls. The output format is
# identical.

devtools::load_all()

years <- 2024:.qog_latest_year
datasets <- c(basic = "basic", std = "standard", oecd = "oecd")
types <- c(ts = "time-series", cs = "cross-sectional")

for (year in years) {
  for (ds in names(datasets)) {
    for (tp in names(types)) {
      obj <- glue::glue("meta_{ds}_{tp}_{year}")
      message("Creating ", obj)
      d <- read_qog(which_data = datasets[[ds]], data_type = types[[tp]],
                    year = year, file_format = "dta")
      assign(obj, create_metadata(d))
      save(list = obj, file = file.path("data", paste0(obj, ".rda")),
           compress = "bzip2")
    }
  }
}

# Then regenerate the documentation in R/data.R:
#   source("data-raw/document_data.R")
