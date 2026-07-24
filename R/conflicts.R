#' Conflicts between ggCraft and other packages
#'
#' This function lists all the conflicts between packages in the ggCraft collection
#' (`ggvolcano` and `ggpca`) and other loaded packages.
#'
#' There are no deliberate conflicts ignored, and any conflict will be reported.
#'
#' @export
#' @param only Set this to a character vector to restrict to conflicts only
#'   with these packages.
#' @examples
#' ggcraft_conflicts()
ggcraft_conflicts <- function(only = NULL) {
  envs <- grep("^package:", search(), value = TRUE)
  names(envs) <- envs

  if (!is.null(only)) {
    only <- union(only, ggcraft_packages(include_self = FALSE))
    envs <- envs[names(envs) %in% paste0("package:", only)]
  }

  objs <- invert(lapply(envs, ls_env))
  if (is.null(objs)) {
    return(structure(list(), class = "ggcraft_conflicts"))
  }

  conflicts <- Filter(function(x) length(x) > 1, objs)

  ggcraft_names <- paste0(
    "package:",
    ggcraft_packages(include_self = FALSE)
  )
  conflicts <- Filter(
    function(x) any(x %in% ggcraft_names),
    conflicts
  )

  conflict_funs <- Map(
    confirm_conflict,
    conflicts,
    names(conflicts)
  )
  conflict_funs <- Filter(Negate(is.null), conflict_funs)

  structure(conflict_funs, class = "ggcraft_conflicts")
}

#' Format conflicts involving 'ggcraft' packages
#'
#' @param x A `ggcraft_conflicts` object.
#' @return A character scalar, or `NULL` when no conflicts are present.
#' @keywords internal
ggcraft_conflict_message <- function(x) {
  if (length(x) == 0) {
    return(NULL)
  }

  header <- cli::rule(
    left = cli::style_bold("Conflicts"),
    right = "ggcraft_conflicts()"
  )

  pkgs <- lapply(x, sub, pattern = "^package:", replacement = "")
  others <- lapply(pkgs, function(pkg) pkg[-1])
  other_calls <- vapply(
    seq_along(others),
    function(i) {
      paste0(
        cli::col_blue(others[[i]]),
        "::",
        names(others)[[i]],
        "()",
        collapse = ", "
      )
    },
    character(1)
  )

  winner <- vapply(pkgs, `[[`, character(1), 1)
  funs <- format(
    paste0(
      cli::col_blue(winner),
      "::",
      cli::col_green(paste0(names(x), "()"))
    )
  )
  bullets <- paste0(
    cli::col_red(cli::symbol$cross), " ", funs, " masks ", other_calls,
    collapse = "\n"
  )

  conflicted <- paste0(
    cli::col_cyan(cli::symbol$info), " ",
    cli::format_inline("Use the {.href [conflicted package](http://conflicted.r-lib.org/)} to force all conflicts to become errors")
  )

  paste0(
    header, "\n",
    bullets, "\n",
    conflicted
  )
}

#' @export
print.ggcraft_conflicts <- function(x, ..., startup = FALSE) {
  message <- ggcraft_conflict_message(x)
  if (is.null(message)) {
    cli::cli_inform("No conflicts involving 'ggcraft' packages.")
  } else {
    cli::cat_line(message)
  }
  invisible(x)
}

confirm_conflict <- function(packages, name) {
  objs <- lapply(packages, function(pkg) get(name, pos = pkg))
  is_fun <- vapply(objs, is.function, logical(1))
  objs <- objs[is_fun]
  packages <- packages[is_fun]

  if (length(objs) <= 1) {
    return(NULL)
  }

  unique_obj <- !duplicated(objs)
  objs <- objs[unique_obj]
  packages <- packages[unique_obj]
  if (length(objs) == 1) {
    return(NULL)
  }

  packages
}

ls_env <- function(env) {
  ls(pos = env)
}
