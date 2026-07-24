# Handle startup messages
inform_startup <- function(msg, ...) {
  if (is.null(msg)) {
    return()
  }
  if (isTRUE(getOption("ggcraft.quiet"))) {
    return()
  }

  rlang::inform(msg, ..., class = "packageStartupMessage")
}

#' List all packages in ggCraft
#'
#' @param include_self Include ggcraft in the list?
#' @param stage Which release stage to return: `"all"`, `"core"`, or
#'   `"development"`.
#' @return A character vector of package names.
#' @export
#' @examples
#' ggcraft_packages()
ggcraft_packages <- function(include_self = TRUE,
                             stage = c("all", "core", "development")) {
  stage <- match.arg(stage)
  packages <- switch(
    stage,
    all = c(.ggcraft_core, .ggcraft_development),
    core = .ggcraft_core,
    development = .ggcraft_development
  )

  if (include_self) {
    packages <- c(packages, "ggcraft")
  }

  packages
}

#' Invert a list
#'
#' This utility function swaps the keys and values of a list.
#'
#' @param x A named list.
#' @return A list with keys and values inverted.
invert <- function(x) {
  if (length(x) == 0) {
    return(NULL)
  }
  stacked <- utils::stack(x)
  tapply(as.character(stacked$ind), stacked$values, list)
}
