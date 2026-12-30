batch_precision <- function(x, size = floor(sqrt(length(x)))) {
  stopifnot(is.numeric(x), is.null(dim(x)), all(is.finite(x)),
            length(size) == 1L, is.finite(size), size >= 1,
            size == floor(size), length(x) >= 2 * size)
  b <- floor(length(x) / size)
  z <- matrix(x[seq_len(b * size)], nrow = size)
  c(mean = mean(z), mcse = stats::sd(colMeans(z)) / sqrt(b),
    batches = b, used = length(z))
}

gaussian_cavi <- function(rho, sweeps = 20, initial = c(1, -1),
                          schedule = c("sequential", "parallel")) {
  schedule <- match.arg(schedule)
  stopifnot(length(rho) == 1L, is.finite(rho), abs(rho) < 1,
            length(sweeps) == 1L, is.finite(sweeps), sweeps >= 1,
            sweeps == floor(sweeps), is.numeric(initial), length(initial) == 2L,
            all(is.finite(initial)))
  x <- y <- numeric(sweeps + 1L)
  x[1] <- initial[1]
  y[1] <- initial[2]
  for (i in seq_len(sweeps)) {
    x[i + 1L] <- rho * y[i]
    y[i + 1L] <- rho * if (schedule == "parallel") x[i] else x[i + 1L]
  }
  v <- 1 - rho^2
  gap <- (x^2 + (y - rho*x)^2/v)/2
  data.frame(sweep = 0:sweeps, x = x, y = y, variance = v,
             gap = gap, kl = gap - log(v)/2)
}
