\name{batch_precision}
\alias{batch_precision}
\alias{gaussian_cavi}
\title{Monte Carlo precision and Gaussian mean-field accuracy}
\usage{
batch_precision(x, size = floor(sqrt(length(x))))
gaussian_cavi(rho, sweeps = 20, initial = c(1, -1),
  schedule = c("sequential", "parallel"))
}
\arguments{
\item{x}{Finite numeric vector of consecutive draws after warmup.}
\item{size}{Positive integer batch length allowing at least two batches.}
\item{rho}{Correlation strictly between minus one and one.}
\item{sweeps}{Positive integer number of sweeps updating both means.}
\item{schedule}{Sequential updates reuse the first updated mean. Parallel updates use both previous means.}
\item{initial}{Two starting means.}
}
\description{Estimate a stationary sample mean's Monte Carlo error with nonoverlapping batches, or follow coordinate ascent for a centered bivariate normal target with unit marginal variances.}
\details{Incomplete final batches are omitted. Compare several batch lengths long enough to capture dependence. For coordinate ascent both factor variances start and remain at one minus squared correlation. The default schedule updates the first mean before the second.}
\value{A named vector giving mean, estimated standard error, batch count and number used, or a data frame of sweep numbers, means x and y, common factor variance, ELBO gap to the product optimum and reverse KL to the target.}
\examples{
batch_precision(1:100, 10)
gaussian_cavi(0.8, 5)
}
