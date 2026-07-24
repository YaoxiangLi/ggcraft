#' ggCraft logo, using ASCII or Unicode characters
#'
#' Use [cli::ansi_strip()] to get rid of the colors.
#'
#' @param unicode Whether to use Unicode symbols. Default is `TRUE`
#'   on UTF-8 platforms.
#'
#' @md
#' @export
#' @examples
#' ggcraft_logo()

ggcraft_logo <- function(unicode = cli::is_utf8_output()) {
  # The main logo text
  logo <- c(
    "                  _________                    _____   __   ",
    "   ____     ____  \\_   ___ \\ _______ _____   _/ ____\\_/  |_ ",
    "  / ___\\   / ___\\ /    \\  \\/ \\_  __ \\\\__  \\  \\   __\\ \\   __\\",
    " / /_/  > / /_/  >\\     \\____ |  | \\/ / __ \\_ |  |    |  |  ",
    " \\___  /  \\___  /  \\______  / |__|   (____  / |__|    |__|  ",
    "/_____/  /_____/          \\/              \\/                "
  )


  # Adding a colorful tagline
  tagline <- cli::col_green("         Craftsmanship of Building Beautiful Plots")

  # Structure of the logo with dynamic decorations
  structure(c(cli::col_blue(logo), cli::col_white(tagline)), class = "ggcraft_logo")
}

#' @export
print.ggcraft_logo <- function(x, ...) {
  cat(x, ..., sep = "\n")
  invisible(x)
}
