library(BayesComp)
index <- companion(open = FALSE)
stopifnot(file.exists(index), basename(index) == "practice.html")
cases <- vapply(1:14, function(k) companion(k, open = FALSE), character(1))
stopifnot(all(file.exists(cases)), !anyDuplicated(cases),
          all(basename(cases[12:14]) == c("section-abc.html", "section-12.html",
                                         "section-13.html")))
test_dir <- tempfile("student files ")
paths <- vapply(1:14, copy_companion, character(1), to = test_dir)
stopifnot(all(file.exists(paths)), all(file.exists(file.path(dirname(paths[1:6]),
          sprintf("homework-%02d.Rmd", 1:6)))),
          file.exists(file.path(dirname(paths[12]), "autumn.csv")),
          file.exists(file.path(dirname(paths[14]), "ap-fit.rds")),
          length(list.files(dirname(paths[4]), pattern = "^PRSA.*csv$")) == 1L)
for (value in list(0, 15, 3.5, c(1, 2), NA_real_, "1")) {
  stopifnot(inherits(try(companion(value, open = FALSE), silent = TRUE), "try-error"))
}
cat("\nMy edits\n", file = paths[12], append = TRUE)
stopifnot(inherits(try(copy_companion(12, test_dir), silent = TRUE), "try-error"),
          "My edits" %in% readLines(paths[12]))
