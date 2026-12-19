#' Create tidy metadata from a labelled data frame
#'
#' Generates tidy metadata (one row per variable value) from an R data frame
#' read with \pkg{haven} — for example from the Stata (\code{.dta}) versions
#' of the QoG datasets via \code{\link{read_qog}}. Note that the SPSS
#' (\code{.sav}) files of the 2024 and later releases carry no labels, so use
#' \code{file_format = "dta"}.
#' Numeric and character variables get a single row; factor variables (those
#' with value labels, and plain R factors) get one row per labelled value.
#'
#' This is a base R reimplementation of \code{tidymetadata::create_metadata()}
#' by Markus Kainu (MIT licensed), rewritten without the \pkg{dplyr} and
#' \pkg{labelled} dependencies so that metadata generation stays part of this
#' package. The output is identical to \code{tidymetadata::create_metadata()}
#' followed by \code{select(code, name, value, label, class)}.
#'
#' @param data A data frame with variable and value labels, typically obtained
#'   from \code{\link{read_qog}} with \code{file_format = "dta"}.
#'
#' @return A \code{data.frame} with five columns:
#'   \describe{
#'     \item{code}{variable name in the data}
#'     \item{name}{variable label; \code{"not applicaple"} (original spelling)
#'       when the variable has no label}
#'     \item{value}{numeric value of a factor level; \code{NA} for numeric and
#'       character variables, and for character value labels}
#'     \item{label}{value label text; \code{NA} for numeric and character
#'       variables}
#'     \item{class}{one of \code{"numeric"}, \code{"character"} or
#'       \code{"factor"}}
#'   }
#'
#' @export
#' @examples
#' \dontrun{
#' d <- read_qog("basic", "time-series", year = 2026, file_format = "dta")
#' meta <- create_metadata(d)
#' }
#' @author Markus Kainu <markus.kainu(at)kapsi.fi>

create_metadata <- function(data) {
  stopifnot(is.data.frame(data))
  nms <- names(data)
  labs <- lapply(data, function(x) {
    # Plain R factors: levels act as value labels with their integer codes
    if (is.factor(x)) structure(seq_along(levels(x)), names = levels(x))
    else attr(x, "labels", exact = TRUE)
  })
  has_lab <- !vapply(labs, is.null, logical(1))
  nrows <- vapply(seq_along(labs), function(i) {
    if (has_lab[i]) length(labs[[i]]) else 1L
  }, integer(1))

  code <- character(sum(nrows))
  name <- character(sum(nrows))
  value <- numeric(sum(nrows))
  label <- character(sum(nrows))
  class <- character(sum(nrows))

  pos <- 0L
  for (i in seq_along(data)) {
    x <- data[[i]]
    idx <- (pos + 1L):(pos + nrows[i])
    pos <- pos + nrows[i]

    code[idx] <- nms[i]
    # Original spelling kept for consistency with metadata shipped in earlier
    # releases of this package.
    var_label <- attr(x, "label", exact = TRUE)
    name[idx] <- if (is.null(var_label)) "not applicaple" else var_label

    if (has_lab[i]) {
      # Character value labels have no numeric value
      value[idx] <- if (is.numeric(labs[[i]])) as.numeric(unname(labs[[i]])) else NA_real_
      label[idx] <- names(labs[[i]])
      class[idx] <- "factor"
    } else {
      value[idx] <- NA_real_
      label[idx] <- NA_character_
      class[idx] <- if (is.numeric(x)) {
        "numeric"
      } else if (is.character(x)) {
        "character"
      } else {
        # Labelled column without value labels: fall back to the underlying
        # storage type.
        u <- unclass(x)
        if (is.numeric(u)) "numeric" else "character"
      }
    }
  }

  data.frame(code = code, name = name, value = value, label = label,
             class = class, stringsAsFactors = FALSE)
}