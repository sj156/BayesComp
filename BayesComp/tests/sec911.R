library(BayesComp)
P <- matrix(c(5/8,1/8,1/4,0, 1/2,0,0,1/2, 1/2,0,0,1/2, 0,1/6,1/3,1/2), 4, byrow=TRUE)
z <- finite_chain_precision(P, c(.4,.1,.2,.3), c(1,0,0,1), 400)
stopifnot(abs(z['long_run_variance'] - .09) < 1e-12)
set.seed(1009)
normal <- function(q) list(U = sum(q^2)/2, g = q)
draw <- numeric(3000)
for (i in 2:length(draw)) draw[i] <- slice_nuts_step(draw[i-1], normal, .4)$position
stopifnot(abs(mean(draw)) < .12, abs(mean(draw^2)-1) < .16)
