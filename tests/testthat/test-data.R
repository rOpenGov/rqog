test_that("every shipped metadata set has the expected structure", {
  items <- data(package = "rqog")$results[, "Item"]
  expect_true(length(items) > 0)
  latest <- rqog:::.qog_latest_year
  for (ds in c("basic", "std", "oecd")) for (tp in c("ts", "cs")) {
    expect_true(paste0("meta_", ds, "_", tp, "_", latest) %in% items)
  }
  for (item in items) {
    m <- get(item, envir = asNamespace("rqog"))
    expect_named(m, c("code", "name", "value", "label", "class"), info = item)
    expect_true(all(m$class %in% c("numeric", "character", "factor")), info = item)
    expect_type(m$value, "double")
  }
})
