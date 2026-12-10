library(BayesComp)
stopifnot(mh_log_acceptance(0, 1) == 0,
          mh_log_acceptance(1, 0) == -1,
          mh_log_acceptance(0, 0, 0, -Inf) == -Inf,
          mh_log_acceptance(0, -Inf) == -Inf,
          abs(mh_log_acceptance(-1, -2, -3, -2.5) + .5) < 1e-12)
