\name{mh_log_acceptance}
\alias{mh_log_acceptance}
\title{Log acceptance probability for a Metropolis--Hastings proposal}
\usage{
mh_log_acceptance(log_target_current, log_target_proposed,
                  log_forward = 0, log_reverse = 0)
}
\arguments{
\item{log_target_current}{Finite scalar log target density at the current state.}
\item{log_target_proposed}{Scalar log target density at the proposed state.}
\item{log_forward}{Finite scalar log proposal density for the proposed move.}
\item{log_reverse}{Scalar log proposal density for the reverse move.}
}
\description{Computes the log of the Metropolis--Hastings acceptance probability.
The default proposal terms are suitable for a symmetric proposal.}
\value{A scalar at most zero. An impossible target state or reverse move returns negative infinity.}
\examples{
mh_log_acceptance(log(0.7), log(0.3))
}
