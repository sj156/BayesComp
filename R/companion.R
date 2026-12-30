# Course order is independent of the archive's original folder numbering.
section_dir <- function(section) {
  if (!is.numeric(section) || length(section) != 1L || !(section %in% 1:14)) {
    stop("Use a lecture section number from 1 to 14.", call. = FALSE)
  }
  c(sprintf("section-%02d", 1:11), "section-abc", "section-12", "section-13")[section]
}

companion_root <- function() {
  system.file("companion", package = "BayesComp", mustWork = TRUE)
}

companion <- function(section = NULL, open = interactive()) {
  root <- companion_root()
  if (is.null(section)) {
    path <- file.path(root, "practice.html")
  } else {
    folder <- section_dir(section)
    path <- file.path(root, folder, paste0(folder, ".html"))
  }
  path <- normalizePath(path, winslash = "/", mustWork = TRUE)
  if (isTRUE(open)) {
    prefix <- if (startsWith(path, "/")) "file://" else "file:///"
    utils::browseURL(paste0(prefix, utils::URLencode(path)))
    return(invisible(path))
  }
  path
}

copy_companion <- function(section, to = ".") {
  folder <- section_dir(section)
  if (!is.character(to) || length(to) != 1L || is.na(to) || !nzchar(to)) {
    stop("Supply a destination directory.", call. = FALSE)
  }
  if (!dir.exists(to) && !dir.create(to, recursive = TRUE)) {
    stop("Could not create the destination directory.", call. = FALSE)
  }
  to <- normalizePath(to, winslash = "/", mustWork = TRUE)
  dest <- file.path(to, sprintf("BayesComp-%02d", section))
  if (!dir.create(dest, showWarnings = FALSE)) {
    stop("Cannot create ", dest, ". Choose another destination to preserve existing work.",
         call. = FALSE)
  }
  src <- file.path(companion_root(), folder)
  files <- list.files(src, full.names = TRUE)
  files <- files[!grepl("[.]html$", files)]
  if (!length(files) || !all(file.copy(files, dest, overwrite = FALSE, copy.mode = FALSE))) {
    stop("Could not copy all the materials to ", dest, ".", call. = FALSE)
  }
  file.path(dest, paste0(folder, ".Rmd"))
}
