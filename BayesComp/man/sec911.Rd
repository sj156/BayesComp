\name{slice_nuts_step}
\alias{slice_nuts_step}
\alias{finite_chain_precision}
\title{Hamiltonian transitions and finite-state Monte Carlo precision}
\usage{
slice_nuts_step(position, potential, step_size, max_depth = 7L)
finite_chain_precision(transition, stationary, h, n)
}
\arguments{
\item{position}{Finite numeric position vector.}
\item{potential}{Function returning a list with scalar negative log density U
and its numeric gradient g, in the coordinates supplied.}
\item{step_size}{Positive leapfrog step size.}
\item{max_depth}{Positive integer limit on tree doubling.}
\item{transition}{Transition matrix of a finite irreducible, aperiodic Markov chain.}
\item{stationary}{Positive invariant probability vector, in the matrix's state order.}
\item{h}{Numeric values of the estimand in that state order.}
\item{n}{Positive integer number of iterations.}
}
\description{One slice-based No-U-Turn transition with identity mass and fixed
step size, or asymptotic precision of a finite-chain sample average found by
solving the Poisson equation.}
\value{The transition returns position, number of new leapfrog steps, and
stopping reason (outer turn, subtree turn, energy threshold, or depth cap).
The precision calculation returns the target mean, marginal variance,
long-run variance, asymptotic MCSE and effective sample size. ESS is undefined
for a constant function.}
\references{Hoffman, M. D. and Gelman, A. (2014). The No-U-Turn sampler.
Journal of Machine Learning Research 15, 1593--1623.}
\examples{
set.seed(12)
slice_nuts_step(0, function(q) list(U = sum(q^2)/2, g = q), 0.4)
finite_chain_precision(matrix(0.5, 2, 2), c(0.5, 0.5), c(0, 1), 100)
}
