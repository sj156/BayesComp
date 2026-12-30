# Run from the repository root with Rscript tools/prepare-articles.R ap.tgz
# Optional first argument ap.tgz rebuilds the bundled input CSV from Blei Lab's
# https://github.com/blei-lab/lda-c/blob/master/example/ap.tgz
# SHA-256: 92cbe192631874708540db11969211363cf2f5c0a56b2897e0229925e5d4f2a3

set_seed <- function(seed) {
  set.seed(seed, kind = "Mersenne-Twister", normal.kind = "Inversion",
           sample.kind = "Rejection")
}

prepare_counts <- function(archive, path) {
  folder <- tempfile("ap-")
  dir.create(folder)
  on.exit(unlink(folder, recursive = TRUE))
  stopifnot(untar(archive, files = c("ap/ap.dat", "ap/vocab.txt"),
                  exdir = folder) == 0)
  vocabulary <- readLines(file.path(folder, "ap", "vocab.txt"))
  rows <- strsplit(readLines(file.path(folder, "ap", "ap.dat")), " +")
  n_terms <- lengths(rows) - 1L
  pairs <- unlist(lapply(rows, function(row) row[-1L]), use.names = FALSE)
  doc <- rep(seq_along(rows), n_terms)
  term <- as.integer(sub(":.*", "", pairs)) + 1L
  count <- as.integer(sub(".*:", "", pairs))
  stopifnot(length(rows) == 2246, length(vocabulary) == 10473,
            all(count > 0), all(n_terms == vapply(rows, function(row) {
              as.integer(row[1])
            }, integer(1))))

  set_seed(13401)
  training <- sample.int(length(rows), 1920)
  df <- tabulate(term[doc %in% training], nbins = length(vocabulary))
  eligible <- which(df > 0L & df <= 0.25 * length(training))
  # The source vocabulary index resolves ties.
  selected <- head(eligible[order(-df[eligible], eligible)], 1000)
  keep <- term %in% selected
  counts <- data.frame(document = doc[keep], term = vocabulary[term[keep]],
                       count = count[keep],
                       split = ifelse(doc[keep] %in% training, "train", "test"))
  empty <- setdiff(seq_along(rows), counts$document)
  counts <- rbind(counts, data.frame(document = empty, term = NA_character_,
                                   count = 0L,
                                   split = ifelse(empty %in% training, "train", "test")))
  counts <- counts[order(counts$document, counts$term, method = "radix"), ]
  stopifnot(length(unique(counts$document)) == length(rows),
            length(unique(counts$term[!is.na(counts$term)])) == 1000L)
  out <- gzfile(path, "wt")
  on.exit(close(out), add = TRUE)
  write.csv(counts, out, row.names = FALSE)
}

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Supply the path to ap.tgz.")
prepare_counts(args[1L], "section-13/ap-counts.csv.gz")
