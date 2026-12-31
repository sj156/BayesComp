# Inputs for the computational companion

| Files | Origin and transformations |
|---|---|
| radon_counties.csv | Gelman and Hill's home radon survey, distributed with the Stan ARM examples. Retain Minnesota basement records, take the natural logarithm of activity in pCi/L with a floor of 0.1, and calculate the count and mean by county. The 85 rows summarize 766 observations. [Survey file](https://sites.stat.columbia.edu/gelman/arm/examples/radon/srrs2.dat) |
| scaling_runs.csv | RedPajama model runs from Gadre et al. Each row retains the parameter count, training tokens, checkpoint, training identifier and C4 validation loss used in the lecture extract. The Section 4 notebook identifies the fitting and held-out rows. [Versioned run records](https://github.com/mlfoundations/scaling/tree/a003c4913793ac2ae7ef87b28ecb562955d026d5/exp_data/models) |
| rg-lake-acidity.csv | Eastern Lake Survey observations from 155 Wisconsin lakes. The analysis uses log(ANC + 50) on the supplied scale and gives equal weight to each observation. [Mixture data collection](https://people.maths.bris.ac.uk/~mapjg/mixdata) |
| white-sands-samples.csv and intcal20-19-27ka.csv | Two seed and two pollen radiocarbon determinations in the STA5001 White Sands example (Springer et al., Table S4). The calibration extract contains the IntCal20 grid used over 19–27 thousand calendar years BP (Reimer et al., 2020). |
| epilepsy_patients.csv | MASS 7.3-65, epil data. Each row retains treatment, one eight-week baseline, and the sum of four two-week follow-ups for one trial participant. Subject 8's third follow-up is 23 in this release. |
| digit_images.csv, digit_contributions.csv and digit_masks.csv | Two selected held-out eights from the scikit-learn optical digits dataset. Each image has 64 pixels. The other files store trained hidden-unit contributions, output bias and 100 inverted-dropout masks. The course experiment has 267 training cases and 90 test cases. Reproduce these files with tools/generate-digit-example.py in the source package. |

## Fall 2026 practice problems

These files use comma separators. The first three contain only the columns needed to construct the designs, responses and prediction targets. The practice chunks perform the transformations on those rows.

| Input | Source and selection |
|---|---|
| [ames_sales.csv](ames_sales.csv) | De Cock (2011), [AmesHousing](https://cran.r-project.org/package=AmesHousing) 0.0.4, `ames_raw`. Keep the 442 single-family sales in 2008 with sale condition Normal and above-ground living area at most 4,000 square feet. Preserve source order. |
| [bike_mornings.csv](bike_mornings.csv) | Fanaee-T (2013), [Bike Sharing](https://doi.org/10.24432/C5W894), UCI Machine Learning Repository, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Select the 363 records with `yr == 0` and `hr == 8` in `hour.csv` from the [ZIP](https://archive.ics.uci.edu/static/public/275/bike+sharing+dataset.zip) and sort by date. Retain the recorded normalized temperature and rental count. |
| [city_bookings.csv](city_bookings.csv) | António, de Almeida and Nunes (2019), [Hotel booking demand data](https://doi.org/10.1016/j.dib.2018.11.126). From the [bayesrules sample](https://vincentarelbundock.github.io/Rdatasets/doc/bayesrules/hotel_bookings.html) of 1,000 bookings ([CSV](https://vincentarelbundock.github.io/Rdatasets/csv/bayesrules/hotel_bookings.csv)), keep the 642 City Hotel rows in source order, with lead time in days and the binary cancellation indicator. |
| [cifar_features.csv](cifar_features.csv) and [cifar_examples.png](../figures/cifar_examples.png) | Original STA5001 Homework 10 files from the [CIFAR-10](https://www.cs.toronto.edu/~kriz/cifar.html) classification example in Section 10.4.1. The table contains hidden-unit responses for 320 clean training images and 400 test images at each of two contrast settings. The chart uses only the paired feature vectors for test images 90 and 114. Recreate it with `Rscript tools/plot-cifar-features.R`. |

To rebuild the first three extracts, install AmesHousing and save the linked
UCI ZIP and hotel CSV locally. From the repository root, run
`Rscript --vanilla tools/prepare-practice-data.R bike.zip hotel.csv`.
The course feature table and example image are included unchanged.

## Inputs accompanying individual notebooks

These files are copied with their notebooks by `copy_companion()`. Third-party
data retain their respective terms.

* **Section 4.** Chen (2017), [Beijing Multi-Site Air Quality](https://doi.org/10.24432/C5RK5G),
  UCI Machine Learning Repository, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  The Wanshouxigong station CSV retains all 35,064 records with normalized line endings.
* **Section 12.** `autumn.csv` contains the 45 Kilpisjärvi autumn indices from
  Matteo Fasiolo's [volesModel data](https://github.com/mfasiolo/volesModel/tree/master/data).
* **Section 14.** `ap-counts.csv.gz` contains document-level term counts from
  the [Blei Lab Associated Press example](https://github.com/blei-lab/lda-c/tree/master/example).
  The training sample determines the vocabulary. Rebuild with
  `Rscript tools/prepare-articles.R ap.tgz` and fit the topics with
  `Rscript train-topics.R` in `section-13`.
* **Section 14.** The encoder summaries, binarized test images and decoder
  parameters come from a course fit to the [UCI optical digits](https://archive.ics.uci.edu/dataset/80/optical+recognition+of+handwritten+digits)
  bundled in scikit-learn. Run `python3 fit-digits.py` in `section-13` to repeat the split and fit.
