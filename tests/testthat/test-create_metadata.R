test_that("create_metadata() gives one row per value label", {
  d <- data.frame(id = 1:2, cname = c("A", "B"))
  d$region <- haven::labelled(c(1, 2), c(North = 1, South = 2), label = "Region")
  attr(d$id, "label") <- "Identifier"

  m <- create_metadata(d)
  expect_named(m, c("code", "name", "value", "label", "class"))
  expect_equal(m$code, c("id", "cname", "region", "region"))
  expect_equal(m$name, c("Identifier", "not applicaple", "Region", "Region"))
  expect_equal(m$value, c(NA, NA, 1, 2))
  expect_equal(m$label, c(NA, NA, "North", "South"))
  expect_equal(m$class, c("numeric", "character", "factor", "factor"))
})

test_that("value labels are not mistaken for a variable label", {
  d <- data.frame(x = 1:2)
  d$x <- haven::labelled(c(1, 2), c(Yes = 1, No = 2))
  m <- create_metadata(d)
  expect_equal(m$name, c("not applicaple", "not applicaple"))
})

test_that("character value labels and R factors are handled", {
  d <- data.frame(f = factor(c("a", "b")))
  d$s <- haven::labelled(c("x", "y"), c(Ex = "x", Why = "y"))
  m <- expect_silent(create_metadata(d))
  expect_equal(m$class, rep("factor", 4))
  expect_equal(m$value, c(1, 2, NA, NA))
  expect_equal(m$label, c("a", "b", "Ex", "Why"))
})

test_that("create_metadata() requires a data frame", {
  expect_error(create_metadata(1:3))
})
