# This file is part of the rqog package (https://github.com/rOpenGov/rqog)

# Copyright (C) 2012-2026 Markus Kainu <markus.kainu@kapsi.fi>.
# Released under the MIT licence, see the LICENSE.md file.

# Publication year of the latest QoG data release. Update this, the
# metadata in data/ and R/data.R when a new release comes out.
.qog_latest_year <- 2026

#' Retrieve and Read Quality of Government Institute data in R
#'
#' Download data from the Quality of Government Institute at
#' \url{https://www.qogdata.pol.gu.se/data/}
#'
#' @param which_data A string. Specify the name of the QoG data set to retrieve. Currently available \code{"basic"}, \code{"standard"} (or \code{"std"}) or \code{"oecd"}.
#' @param data_type A string. Specify whether you want cross-sectional or time-series QoG data set to retrieve. Currently available \code{"time-series"} or \code{"cross-sectional"}.
#' @param year numeric. Specify the year of the dataset. Year refers to the publication year of the dataset not the year of a particular data point. Defaults to the latest release year (currently \code{2026}).
#' @param data_dir a path to a cache directory. The directory have to exist.
#'        The \code{NULL} (default) uses and creates
#'        'rqog' directory in the temporary directory from
#'        \code{\link{tempdir}}.
#' @param file_format A string. Specify the file format you want to download and import. Currently available \code{"csv"}, \code{"dta"}, \code{"sav"} or \code{"xlsx"}. Note that only \code{"dta"} files of recent releases contain variable and value labels.
#' @param download_only a logical whether to only download and save the dataset and skip importing in R.  Default is \code{FALSE}.
#' @param cache a logical whether to do caching. Default is \code{TRUE}.
#' @param update_cache a logical whether to update cache. Default is \code{FALSE}.
#'
#' @return A \code{data.frame} for \code{"csv"}, a tibble for \code{"dta"},
#'   \code{"sav"} and \code{"xlsx"}. With \code{download_only = TRUE} the
#'   path of the downloaded file, invisibly.
#'
#' @export
#' @examples
#' \dontrun{
#' dat <- read_qog(which_data = "basic", year = 2026)
#' }
#' @author Markus Kainu <markus.kainu(at)kapsi.fi>

read_qog <- function(which_data = c("basic", "standard", "std", "oecd"),
                     data_type = c("time-series", "cross-sectional"),
                     year = .qog_latest_year,
                     data_dir = NULL,
                     file_format = c("csv", "dta", "sav", "xlsx"),
                     download_only = FALSE,
                     cache = TRUE,
                     update_cache = FALSE) {
  which_data <- match.arg(which_data)
  data_type <- match.arg(data_type)
  file_format <- match.arg(file_format)

  file.name <- qog_file_name(which_data, data_type, year, file_format)
  data.url <- qog_url(file.name, year)

  if (cache) {
    cache_dir <- data_dir
    if (is.null(cache_dir)) {
      cache_dir <- file.path(tempdir(), "rqog")
      if (!dir.exists(cache_dir)) dir.create(cache_dir)
    } else if (!dir.exists(cache_dir)) {
      stop("The folder ", cache_dir, " does not exist")
    }
    local_file <- file.path(cache_dir, file.name)
  } else {
    local_file <- tempfile(fileext = paste0(".", file_format))
    if (!download_only) on.exit(unlink(local_file), add = TRUE)
  }

  if (!cache || update_cache || !file.exists(local_file)) {
    message(glue("Downloading QoG {file.name} data\n from {data.url}\n to file: {local_file}\n"))
    download.file(data.url, destfile = local_file, mode = "wb")
  }

  if (download_only) return(invisible(local_file))

  message(glue("Reading file {path.expand(local_file)}"))
  switch(file_format,
         csv  = read.csv(local_file, sep = ",", stringsAsFactors = FALSE),
         dta  = read_dta(local_file),
         sav  = read_sav(local_file),
         xlsx = read_excel(local_file))
}

# Build the QoG file name, e.g. "qog_bas_ts_jan26.csv", after checking that
# the requested release exists.
qog_file_name <- function(which_data, data_type, year, file_format) {
  latest_year <- .qog_latest_year
  if (!is.numeric(year) || length(year) != 1 || !year %in% 2008:latest_year) {
    stop(glue("Data has been published between 2008 and {latest_year}"))
  }
  if (year == 2014) stop("No data was published in 2014")
  if (year != latest_year && file_format == "xlsx") {
    stop("Only the latest data is available in .xlsx-format. Archived data only in .dta, .sav or .csv format")
  }

  month <- "jan"
  if (which_data == "basic") {
    if (year %in% 2008:2011) stop("Basic Data was not published in 2008 - 2011")
    if (year == 2012) month <- "21may"
    if (year == 2013) month <- "30aug"
  }
  if (which_data %in% c("standard", "std")) {
    if (year == 2008) month <- "15may"
    if (year == 2009) month <- "17jun"
    if (year == 2010) month <- "27may"
    if (year == 2011) month <- "6apr"
    if (year == 2012) stop("Standard Data was not published in 2012")
    if (year == 2013) month <- "20dec"
  }
  if (which_data == "oecd") {
    if (year %in% 2008:2013) stop("OECD Data was not published in 2008-2013")
  }

  dname <- switch(which_data, basic = "bas", standard = "std", std = "std", oecd = "oecd")
  dtype <- switch(data_type, `time-series` = "ts", `cross-sectional` = "cs")

  glue("qog_{dname}_{dtype}_{month}{substr(year, 3, 4)}.{file_format}")
}

# The latest release lives under /data/, older ones under /dataarchive/.
qog_url <- function(file.name, year) {
  folder <- if (year == .qog_latest_year) "data" else "dataarchive"
  glue("https://www.qogdata.pol.gu.se/{folder}/{file.name}")
}
