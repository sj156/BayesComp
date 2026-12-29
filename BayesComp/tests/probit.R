library(BayesComp)
X <- cbind(1, c(-2, 0, 1))
y <- c(0, 1, 1)
m <- probit_kernel(X, y)
b <- c(.1, -.5)
stopifnot(abs(m$logpost(c(0, 0)) + 3*log(2)) < 1e-12,
          is.finite(m$logpost(c(-100, 0))),
          max(abs(crossprod(m$R) - m$V)) < 1e-12,
          max(abs((crossprod(X) + diag(.25, 2)) %*% m$V - diag(2))) < 1e-12,
          abs(m$logpost(b) - sum(dbinom(y, 1, pnorm(drop(X %*% b)),
                                        log = TRUE)) + sum(b^2)/8) < 1e-12)
set.seed(100)
for (i in 1:50) {
  state <- .Random.seed
  proposal <- b + 1.8 * drop(t(m$R) %*% rnorm(2))
  accept <- log(runif(1)) < mh_log_acceptance(m$logpost(b), m$logpost(proposal))
  .Random.seed <- state
  step <- m$walk(b)
  stopifnot(step$accepted == accept, isTRUE(all.equal(
    unname(step$beta), unname(if (accept) proposal else b))))
  b <- step$beta
}
stopifnot(inherits(try(probit_kernel(X, c(0, 1, 2)), silent = TRUE), "try-error"),
          inherits(try(probit_kernel(X, y[-1]), silent = TRUE), "try-error"))
