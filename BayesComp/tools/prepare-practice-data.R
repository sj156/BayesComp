# Run from the repository root with AmesHousing 0.0.4 installed.
# Arguments are the UCI Bike Sharing ZIP and the bayesrules hotel CSV.
# See inst/extdata/SOURCES.md for the original downloads.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) {
  stop("Usage: Rscript BayesComp/tools/prepare-practice-data.R bike.zip hotel.csv")
}

a <- as.data.frame(AmesHousing::ames_raw)
names(a) <- make.names(names(a))
a <- subset(a, Yr.Sold == 2008 & Bldg.Type == "1Fam" &
            Sale.Condition == "Normal" & Gr.Liv.Area <= 4000,
            select = c(Yr.Sold, Year.Built, Gr.Liv.Area, Lot.Area, SalePrice))

b <- read.csv(unz(args[1], "hour.csv"))
b <- subset(b, yr == 0 & hr == 8, select = c(dteday, temp, cnt))
b <- b[order(b$dteday), ]

h <- read.csv(args[2])
h <- subset(h, hotel == "City Hotel", select = c(lead_time, is_canceled))

stopifnot(nrow(a) == 442L, nrow(b) == 363L, nrow(h) == 642L,
          !anyNA(a), !anyNA(b), !anyNA(h), !anyDuplicated(b$dteday),
          all(h$is_canceled %in% 0:1))
inputs <- list(ames_sales = a, bike_mornings = b, city_bookings = h)
for (key in names(inputs)) {
  path <- file.path("BayesComp", "inst", "extdata", paste0(key, ".csv"))
  write.csv(inputs[[key]], path, row.names = FALSE)
}
