# Run from the repository root after installing BayesComp and rmarkdown.
section_dirs <- list.dirs(".", full.names = FALSE, recursive = FALSE)
section_dirs <- sort(grep("^section-[0-9]+$", section_dirs, value = TRUE))
if (!length(section_dirs)) {
  stop("No section folders found. Run this script from the repository root.",
       call. = FALSE)
}
# Keep the original Laplace and variational Bayes paths for existing links.
section_dirs <- append(section_dirs, "section-abc", after = match("section-11", section_dirs))
companions <- file.path(section_dirs, paste0(section_dirs, ".Rmd"))
missing <- companions[!file.exists(companions)]
if (length(missing)) {
  stop("Missing section source: ", paste(missing, collapse = ", "), call. = FALSE)
}

homework_names <- sub("^section-", "homework-", section_dirs)
homework <- file.path(section_dirs, paste0(homework_names, ".Rmd"))
sources <- c(companions, homework[file.exists(homework)], "practice.Rmd")

render <- "rmarkdown::render(commandArgs(trailingOnly = TRUE)[1])"
for (source in sources) {
  result <- system2(file.path(R.home("bin"), "Rscript"), c(
    "--vanilla", "-e", shQuote(render), shQuote(source)
  ))
  if (result != 0L) {
    stop("Rendering failed for ", source, call. = FALSE)
  }
  # Printed R output can have padded headings and blank lines after "##".
  html <- sub("[.]Rmd$", ".html", source)
  lines <- readLines(html, warn = FALSE, encoding = "UTF-8")
  output <- grepl("^(<pre><code>)?##", lines)
  if (any(output)) {
    lines[output] <- sub("[[:blank:]]+$", "", lines[output])
    writeLines(lines, html, useBytes = TRUE)
  }
}

source("tools/bundle-companion.R")
