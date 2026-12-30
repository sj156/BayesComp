# Check the installed extracts against the samples used in the practice problems.
practice_input <- function(name) {
  x <- read.csv(system.file("extdata", name, package = "BayesComp", mustWork = TRUE))
  stopifnot(!anyNA(x))
  x
}
a <- practice_input("ames_sales.csv")
stopifnot(nrow(a) == 442L, all(a$Yr.Sold == 2008), all(a$Gr.Liv.Area <= 4000),
          sum(a$SalePrice) == 78668937, sum(a$Lot.Area) == 4685289,
          sum(a$Year.Built) == 869047, sum(a$Gr.Liv.Area) == 667566)
b <- practice_input("bike_mornings.csv")
stopifnot(nrow(b) == 363L, !is.unsorted(b$dteday, strictly = TRUE),
          all(startsWith(b$dteday, "2011-")), sum(b$cnt) == 95467,
          abs(sum(b$temp) - 164.36) < 1e-8)
h <- practice_input("city_bookings.csv")
stopifnot(nrow(h) == 642L, sum(h$lead_time) == 70766,
          all(h$is_canceled %in% 0:1), sum(h$is_canceled) == 279)
x <- practice_input("cifar_features.csv")
train <- subset(x, split == "train")
test <- subset(x, split == "test")
stopifnot(nrow(x) == 1120, nrow(train) == 320, nrow(test) == 800,
          all(train$severity == 0), sum(train$y) == 160,
          all(is.finite(as.matrix(x[c("h1", "h2", "h3")]))),
          all(table(test$image_id, test$severity) == 1),
          all(c(90, 114) %in% test$image_id),
          setequal(test$severity, c(0, 5)),
          all(tapply(test$y, test$image_id, function(y) y[1] == y[2])),
          nzchar(system.file("figures", "cifar_examples.png", package = "BayesComp")))
