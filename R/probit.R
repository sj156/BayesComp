probit_kernel <- function(X, y) {
  stopifnot(is.matrix(X), is.numeric(X), nrow(X) > 0, ncol(X) > 0,
            all(is.finite(X)), is.numeric(y), is.null(dim(y)),
            length(y) == nrow(X), all(y %in% c(0, 1)))
  p <- ncol(X)
  s <- 2*y - 1
  V <- solve(crossprod(X) + diag(.25, p))
  R <- chol(V)
  logpost <- function(beta) {
    stopifnot(is.numeric(beta), length(beta) == p, all(is.finite(beta)))
    sum(stats::pnorm(s * drop(X %*% beta), log.p = TRUE)) - sum(beta^2)/8
  }
  walk <- function(beta) {
    current <- logpost(beta)
    proposal <- as.numeric(beta) + 1.8 * drop(crossprod(R, stats::rnorm(p)))
    log_alpha <- min(0, logpost(proposal) - current)
    accepted <- log(stats::runif(1)) < log_alpha
    list(beta = if (accepted) proposal else as.numeric(beta), accepted = accepted)
  }
  list(logpost = logpost, walk = walk, V = V, R = R)
}
