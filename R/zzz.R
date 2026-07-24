.onAttach <- function(...) {
  if (isTRUE(getOption("ggcraft.quiet")) || is_loading_for_tests()) {
    return(invisible())
  }

  inform_startup(paste(ggcraft_logo(), collapse = "\n"))

  attached <- ggcraft_attach()
  inform_startup(ggcraft_attach_message(attached))

  if (!is_attached("conflicted")) {
    conflicts <- ggcraft_conflicts()
    inform_startup(ggcraft_conflict_message(conflicts))
  }

  invisible()
}

is_attached <- function(x) {
  paste0("package:", x) %in% search()
}

is_loading_for_tests <- function() {
  identical(Sys.getenv("TESTTHAT"), "true") ||
    (!interactive() && identical(Sys.getenv("DEVTOOLS_LOAD"), "ggcraft"))
}
