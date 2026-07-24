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
#' @param include_self Include ggCraft in the list?
#' @export
#' @examples
#' ggcraft_packages()
ggcraft_packages <- function(include_self = TRUE) {
  packages <- .ggcraft_core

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
