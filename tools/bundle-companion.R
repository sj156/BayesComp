# The published lecture PDF links to the source paths at repository root.
# Stage an identical tree under inst for install.packages() and install_github().
# Run with --check to detect drift without changing any files.
stopifnot(file.exists("DESCRIPTION"), file.exists("practice.html"))
folders <- c(sprintf("section-%02d", 1:13), "section-abc")
files <- c("practice.Rmd", "practice.html", unlist(lapply(folders, function(d) {
  list.files(d, pattern = "^(section-.*|homework-.*)[.](Rmd|html)$", full.names = TRUE)
})), "section-04/PRSA_Data_Wanshouxigong_20130301-20170228.csv",
"section-abc/autumn.csv", file.path("section-13", c("ap-counts.csv.gz",
"ap-fit.rds", "train-topics.R", "fit-digits.py", "digits-hidden.csv",
"digits-output.csv", "digits-test.csv")))
stopifnot(sum(grepl("[.]Rmd$", files)) == 21L,
          sum(grepl("[.]html$", files)) == 21L, all(file.exists(files)))
root <- "inst/companion"
if (!("--check" %in% commandArgs(trailingOnly = TRUE))) {
  for (d in unique(dirname(files))) {
    dir.create(file.path(root, d), showWarnings = FALSE, recursive = TRUE)
  }
  stopifnot(all(file.copy(files, file.path(root, files), overwrite = TRUE)))
}
if (!setequal(files, list.files(root, recursive = TRUE))) {
  stop("Unexpected or missing files in the installed companion.")
}
different <- unname(tools::md5sum(files)) != unname(tools::md5sum(file.path(root, files)))
if (any(different)) stop("Refresh the package copies of ", paste(files[different], collapse = ", "))
message("Verified ", length(files), " companion files.")
