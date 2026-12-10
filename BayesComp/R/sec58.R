# Evaluate the Metropolis--Hastings acceptance probability on the log scale.
mh_log_acceptance <- function(log_target_current, log_target_proposed,
                              log_forward = 0, log_reverse = 0) {
  values <- list(log_target_current, log_target_proposed,
                 log_forward, log_reverse)
  valid_scalar <- function(x) is.numeric(x) && length(x) == 1L &&
    !is.na(x) && x < Inf
  if (!all(vapply(values, valid_scalar, logical(1))) ||
      !is.finite(log_target_current) || !is.finite(log_forward)) {
    stop("Supply scalar log densities and a feasible current state and proposal.")
  }
  if (log_target_proposed == -Inf || log_reverse == -Inf) return(-Inf)
  min(0, (log_target_proposed - log_target_current) + (log_reverse - log_forward))
}
