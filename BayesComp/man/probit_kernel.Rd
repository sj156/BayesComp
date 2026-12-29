\name{probit_kernel}
\alias{probit_kernel}
\title{Probit posterior and random-walk update}
\description{
Construct the log posterior and Metropolis step used in the booking example
in Sections 8 and 9. Coefficients have independent zero-mean normal priors
with variance four.
}
\usage{
probit_kernel(X, y)
}
\arguments{
  \item{X}{A finite numeric design matrix, including an intercept if desired.}
  \item{y}{A numeric vector of zeros and ones, one response for each row.}
}
\details{
The response probability is the standard normal distribution function at
the linear predictor. The Gaussian proposal has covariance \eqn{1.8^2 V},
where \eqn{V=(X^T X + I/4)^{-1}} is the conditional covariance of the
coefficients in the latent normal formulation. The same matrix can be
reused across chains for a fixed dataset.
}
\value{
A list with functions \code{logpost(beta)} (log posterior up to a constant)
and \code{walk(beta)} (one Metropolis step), the matrix \code{V} and its
upper Cholesky factor \code{R}. Each function takes a numeric coefficient
vector of length \code{ncol(X)}. A step returns \code{beta}, the stored
coefficients including repeats, and \code{accepted}, a logical flag.
}
\examples{
model <- probit_kernel(cbind(1, c(-1, 0, 1)), c(0, 1, 1))
model$logpost(c(0, 0))
set.seed(9)
model$walk(c(0, 0))
}
