test_that("file names follow the QoG naming scheme", {
  expect_equal(as.character(qog_file_name("basic", "time-series", 2026, "csv")),
               "qog_bas_ts_jan26.csv")
  expect_equal(as.character(qog_file_name("standard", "cross-sectional", 2025, "dta")),
               "qog_std_cs_jan25.dta")
  expect_equal(as.character(qog_file_name("std", "time-series", 2024, "sav")),
               "qog_std_ts_jan24.sav")
  expect_equal(as.character(qog_file_name("oecd", "cross-sectional", 2016, "csv")),
               "qog_oecd_cs_jan16.csv")
})

test_that("early releases use their own publication dates", {
  expect_equal(as.character(qog_file_name("basic", "time-series", 2012, "csv")),
               "qog_bas_ts_21may12.csv")
  expect_equal(as.character(qog_file_name("standard", "cross-sectional", 2013, "csv")),
               "qog_std_cs_20dec13.csv")
  expect_equal(as.character(qog_file_name("std", "time-series", 2008, "csv")),
               "qog_std_ts_15may08.csv")
})

test_that("latest release comes from /data/, older from /dataarchive/", {
  latest <- rqog:::.qog_latest_year
  expect_match(qog_url("x.csv", latest), "^https://www.qogdata.pol.gu.se/data/x.csv$")
  expect_match(qog_url("x.csv", latest - 1), "^https://www.qogdata.pol.gu.se/dataarchive/x.csv$")
})

test_that("non-existent releases are rejected", {
  expect_error(qog_file_name("basic", "time-series", 2007, "csv"), "between 2008")
  expect_error(qog_file_name("basic", "time-series", 2014, "csv"), "2014")
  expect_error(qog_file_name("basic", "time-series", 2010, "csv"), "Basic Data")
  expect_error(qog_file_name("std", "time-series", 2012, "csv"), "Standard Data")
  expect_error(qog_file_name("oecd", "time-series", 2013, "csv"), "OECD Data")
  expect_error(qog_file_name("basic", "time-series", 2020, "xlsx"), "xlsx")
  expect_error(qog_file_name("basic", "time-series", c(2020, 2021), "csv"))
})

test_that("invalid arguments give clear errors before downloading", {
  expect_error(read_qog(which_data = "social_policy"), "should be one of")
  expect_error(read_qog(data_type = "panel"), "should be one of")
  expect_error(read_qog(file_format = "zip"), "should be one of")
  expect_error(read_qog(data_dir = file.path(tempdir(), "no-such-dir")), "does not exist")
})
