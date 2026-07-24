.ggcraft_core <- c("ggvolcano", "ggpca")
.ggcraft_development <- c(
  "ggpower",
  "ggdot",
  "ggheat",
  "ggpalettes",
  "ggmanhattan",
  "ggwaterfall",
  "ggscrna"
)

#' @importFrom ggvolcano ggvolcano
#' @importFrom ggpca ggpca
#' @noRd
core_unloaded <- function() {
  attached <- paste0("package:", .ggcraft_core)
  .ggcraft_core[!attached %in% search()]
}

same_library <- function(pkg) {
  loc <- NULL
  if (pkg %in% loadedNamespaces()) {
    loc <- dirname(getNamespaceInfo(pkg, "path"))
  }

  library(
    pkg,
    lib.loc = loc,
    character.only = TRUE,
    warn.conflicts = FALSE
  )
}

ggcraft_attach <- function() {
  to_load <- core_unloaded()

  if (length(to_load) > 0) {
    suppressPackageStartupMessages(
      lapply(to_load, same_library)
    )
  }

  invisible(to_load)
}

ggcraft_attach_message <- function(to_load) {
  if (length(to_load) == 0) {
    return(NULL)
  }

  header <- cli::rule(
    left = cli::style_bold("Attaching core ggCraft packages"),
    right = paste0("ggCraft ", package_version_h("ggcraft"))
  )

  to_load <- sort(to_load)
  versions <- vapply(to_load, package_version_h, character(1))

  packages <- paste0(
    cli::col_green(cli::symbol$tick), " ", cli::col_blue(format(to_load)), " ",
    cli::ansi_align(versions, max(cli::ansi_nchar(versions)))
  )

  if (length(packages) %% 2 == 1) {
    packages <- append(packages, "")
  }
  col1 <- seq_len(length(packages) / 2)
  info <- paste0(packages[col1], "     ", packages[-col1])

  paste0(header, "\n", paste(info, collapse = "\n"))
}

package_version_h <- function(pkg) {
  highlight_version(utils::packageVersion(pkg))
}

highlight_version <- function(x) {
  x <- as.character(x)

  is_dev <- function(x) {
    x <- suppressWarnings(as.numeric(x))
    !is.na(x) & x >= 9000
  }

  pieces <- strsplit(x, ".", fixed = TRUE)
  pieces <- lapply(pieces, function(x) ifelse(is_dev(x), cli::col_red(x), x))
  vapply(pieces, paste, collapse = ".", FUN.VALUE = character(1))
}
