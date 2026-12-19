#' Run an on-board Shiny app to browse the metadata and data availability of Quality of government data
#'
#' The app needs the packages \pkg{shiny}, \pkg{bslib}, \pkg{dplyr},
#' \pkg{tidyr}, \pkg{shinycssloaders}, \pkg{shinyWidgets} and \pkg{metathis}.
#'
#' @export
#' @examples
#' \dontrun{
#' run_app()
#' }
#' @author Markus Kainu <markus.kainu(at)kapsi.fi>

run_app <- function() {
  pkgs <- c("shiny", "bslib", "dplyr", "tidyr", "shinycssloaders",
            "shinyWidgets", "metathis")
  missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing) > 0) {
    stop("The app needs the following packages: ",
         paste(missing, collapse = ", "), "\nInstall them with install.packages(c(",
         paste0('"', missing, '"', collapse = ", "), "))", call. = FALSE)
  }
  shiny::runApp(system.file("extras", "rqog_app", package = "rqog"))
}
