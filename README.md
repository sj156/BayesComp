# BayesComp

The R package for STA5001 Bayesian & Computational Statistics includes 14
lecture notebooks, 61 investigations, 30 worked homework questions and six
additional handouts. You can read them offline, then edit and run the code
on your own copy of the data.

## Installation

Run this in R 4.1 or later.

```r
install.packages("remotes")  # once
remotes::install_github("sj156/BayesComp")
library(BayesComp)
companion()
```

The index opens in your browser. It gives a starting exercise or worked
example and page number for each of the 54 subsections in the 602-page
edition of *Bayesian and Computational Statistics*.
Use a lecture number to go directly to a notebook.

```r
companion(12)  # approximate Bayesian computation
companion(13)  # Laplace approximation
companion(14)  # variational Bayes
```

## Work on an investigation

For example, start with the two queue records in Exercise 12.1.1.
Predict when the second customer could have waited. Then compare the
two likelihoods and change the matching rule in a working copy.

```r
install.packages(c("rmarkdown", "knitr", "BayesLogit", "posterior"))  # once
path <- copy_companion(12)
file.edit(path)
# After saving your edits, render with Pandoc available, for example in RStudio.
rmarkdown::render(path)
```

`copy_companion()` creates a fresh folder inside the current working
directory and returns the path of the R Markdown file. It includes the
section's local inputs and any handout. Use `to` to choose a different
parent directory. The function preserves existing work. Run the chunks
from the beginning and use `companion()` to follow links between sections.
For a list of computations and datasets, run `help(package = "BayesComp")`.

## Worked examples from Fall 2026

Open the [worked example index](practice.html) in a local checkout.
The [index source](practice.Rmd) lists the 30 original homework questions
by topic. Each link goes to the relevant calculation in the companion.
Read the derivation, run the code and compare the output with its numerical
reference or diagnostic. Knit from the beginning so earlier definitions
are available. Monte Carlo runs use fixed seeds. Timings can vary.

- Homework 2 splits between posterior inference in Section 2 and the AR(1)
  precision calculation in Section 11.
- Start Homework 9 with the random walk in Section 8 and continue in
  Section 9 for augmentation and the comparison on both datasets.
- The Laplace notebook adds a worked check of the Homework 6 taste study.

## Notebooks and separate handouts

The six standalone handouts and their synthetic datasets are numbered by
**section**. They offer additional exercises. For example, the Section 6
handout estimates a latency tail probability from 12 batches, while Fall
Homework 7 estimates mean overhead from eight batches.

| Section | Computational companion | Separate handout | Handout data |
| --- | --- | --- | --- |
| 1. Introduction | [R Markdown](section-01/section-01.Rmd) · [HTML](section-01/section-01.html) | [R Markdown](section-01/homework-01.Rmd) · [HTML](section-01/homework-01.html) | [CSV](data/hw01_admissions.csv) |
| 2. One-parameter Models | [R Markdown](section-02/section-02.Rmd) · [HTML](section-02/section-02.html) | [R Markdown](section-02/homework-02.Rmd) · [HTML](section-02/homework-02.html) | [CSV](data/hw02_incidents.csv) |
| 3. Univariate and Multivariate Normal Models | [R Markdown](section-03/section-03.Rmd) · [HTML](section-03/section-03.html) | [R Markdown](section-03/homework-03.Rmd) · [HTML](section-03/homework-03.html) | [CSV](data/hw03_labs.csv) |
| 4. Gaussian Linear Regression | [R Markdown](section-04/section-04.Rmd) · [HTML](section-04/section-04.html) | [R Markdown](section-04/homework-04.Rmd) · [HTML](section-04/homework-04.html) | [CSV](data/hw04_braking.csv) |
| 5. Bayesian Model Uncertainty | [R Markdown](section-05/section-05.Rmd) · [HTML](section-05/section-05.html) | [R Markdown](section-05/homework-05.Rmd) · [HTML](section-05/homework-05.html) | [CSV](data/hw05_process_loss.csv) |
| 6. Direct Simulation and Importance Sampling | [R Markdown](section-06/section-06.Rmd) · [HTML](section-06/section-06.html) | [R Markdown](section-06/homework-06.Rmd) · [HTML](section-06/homework-06.html) | [CSV](data/hw06_latency.csv) |
| 7. Gibbs Sampling Investigations | [R Markdown](section-07/section-07.Rmd) · [HTML](section-07/section-07.html) | — | — |
| 8. Metropolis–Hastings Sampling | [R Markdown](section-08/section-08.Rmd) · [HTML](section-08/section-08.html) | — | — |
| 9. Data Augmentation | [R Markdown](section-09/section-09.Rmd) · [HTML](section-09/section-09.html) | — | — |
| 10. Hamiltonian Monte Carlo | [R Markdown](section-10/section-10.Rmd) · [HTML](section-10/section-10.html) | — | — |
| 11. Markov Chain Monte Carlo Foundations | [R Markdown](section-11/section-11.Rmd) · [HTML](section-11/section-11.html) | — | — |
| 12. Approximate Bayesian Computation | [R Markdown](section-abc/section-abc.Rmd) · [HTML](section-abc/section-abc.html) | — | — |
| 13. Laplace Approximation | [R Markdown](section-12/section-12.Rmd) · [HTML](section-12/section-12.html) | — | — |
| 14. Variational Bayes | [R Markdown](section-13/section-13.Rmd) · [HTML](section-13/section-13.html) | — | — |

The [section guide](docs/companion-alignment.md) pairs each topic with its
computational investigation. Use the lecture numbers in R. To preserve links
from the lecture notes, the Section 12 files use `section-abc`, Section 13
uses `section-12` and Section 14 uses `section-13`.

## Worked example and handout data

The worked examples load the Ames sales, bike mornings, city bookings
and image features from the installed package. The [input notes](inst/extdata/SOURCES.md#fall-2026-practice-problems)
record sources, filters and reproduction steps. Other questions use base R
datasets, printed summaries or simulations. No dataset download is needed
to knit the notebooks.

Keep each notebook with its local inputs. The Beijing station series in
`section-04` supports the chronological holdout. The autumn indices in
`section-abc` support the reversal check. In `section-13`, use the article
counts and saved topic and digit fits to reproduce the prediction experiments.
The training scripts are optional. Each notebook identifies its data sources.

The separate handouts use fixed synthetic datasets. Load them with the provided
`data()` calls after installing or reinstalling BayesComp. The CSV links in
the table lead to the same inputs as semicolon-delimited files. Each assignment
links to the documentation for a related public dataset.

The [data generator](tools/generate-homework-data.R) records the seeds
and generating models. To reproduce the CSVs from the repository root, run
`Rscript --vanilla tools/generate-homework-data.R`.

## Worked examples and package functions

The [section-by-section guide](docs/companion-alignment.md) pairs the classroom example with a computational investigation in each notebook.

- Sections 3 and 6 use the Eight Schools data and the school-means conditional and quadrature functions. The package also includes the six-school teaching dataset.
- Sections 8–11 use log Metropolis–Hastings acceptance probabilities, batch-means standard errors, a slice-based NUTS transition and exact finite-chain calculations.
- Section 12 compares ordered and summary matches, weekly risk decisions, held-out mornings and replicated time series.
- Section 14 separates optimization from posterior accuracy and tests word prediction, latent codes and ranked recommendations.

See the [input provenance](inst/extdata/SOURCES.md) for the classroom datasets and saved network quantities.

## Rebuild from a checkout

The repository root is the R package. The notebook sources at the top level
are the targets of links in the lecture notes. Edit those files, then render.
The script also refreshes the installed copy in `inst/companion`.
From a clean checkout with the rendering dependencies and Pandoc installed,
run the following commands in a terminal.

```sh
R CMD INSTALL .
Rscript --vanilla tools/render-sections.R
Rscript --vanilla tools/bundle-companion.R --check
R CMD build .
R CMD check --no-manual BayesComp_0.6.0.tar.gz
R CMD INSTALL BayesComp_0.6.0.tar.gz
```

Each notebook, handout and the index runs in a separate R session. The
bundle check compares the installed materials with the source files and
their rendered HTML. Include the refreshed copies with any notebook change.
