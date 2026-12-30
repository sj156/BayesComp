library(BayesComp)
a <- batch_precision(1:11, 5)
stopifnot(a["used"] == 10, a["mean"] == 5.5, abs(a["mcse"] - 2.5) < 1e-10)
for (r in c(-.8, 0, .9)) {
  d <- gaussian_cavi(r)
  stopifnot(all(diff(d$kl) <= 1e-12), d$x[2] == -r,
            all(abs(d$kl - d$gap + log(1-r^2)/2) < 1e-12))
}

parallel <- gaussian_cavi(.5, 2, c(1, 2), "parallel")
stopifnot(isTRUE(all.equal(parallel$x, c(1, 1, .25))),
          isTRUE(all.equal(parallel$y, c(2, .5, .5))))
