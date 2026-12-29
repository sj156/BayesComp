# Worked examples by section

The table uses current lecture numbers. After the addition of Section 12 on approximate Bayesian computation, the original folders section-12 and section-13 correspond to lecture Sections 13 and 14. The HTML pages contain the code, figures, numerical output and downloadable source. Each R Markdown file can be run against the course package.

| Section | Worked example from class | What to reproduce or investigate |
|---:|---|---|
| [1](../section-01/section-01.html) | Two-coin updating and the ten-trial posterior | Update the odds, then compare midpoint quadrature, rejection sampling and Gaussian approximation on the same posterior tail. |
| [2](../section-02/section-02.html) | Binary test outcomes and incident counts | Enumerate interval coverage and compare predictive variance for 50 future tests. Vary exposure in the Gamma–Poisson update. |
| [3](../section-03/section-03.html) | Minnesota basement radon, Eight Schools and Gaussian geometry | Distinguish a county mean from a new home measurement. Compare school effects in paired posterior draws and generate correlated Gaussian samples. |
| [4](../section-04/section-04.html) | RedPajama loss by parameter count and training tokens | Reconstruct the 32-run regression, estimate the effect of doubling tokens, vary the prior, and compare predictions on three withheld runs. |
| [5](../section-05/section-05.html) | Evidence, model priors and timber prediction | Enumerate model weights. Average predictive exceedance probabilities and compare prior sensitivity with the BIC approximation. |
| [6](../section-06/section-06.html) | Inverse CDF, rejection and weighted simulation | Inspect transformed quantiles and rejection envelopes, compare Eight Schools proposals against quadrature, and estimate the coal-disaster tail probability. |
| [7](../section-07/section-07.html) | Local image updates, Eight Schools, Iris, pumps and Project STAR | Preserve within-sweep pairing for contrasts, check the effect of dependence on precision, and distinguish classroom from pupil variation. |
| [8](../section-08/section-08.html) | School-scale proposals, lake acidity, bioassay and White Sands | Compute forward and reverse acceptance terms, compare proposal geometry on one predictive target, and investigate the chronology under a shared seed offset. |
| [9](../section-09/section-09.html) | Missing measurements, exposure groups and Old Faithful | Compare fixed and random imputation, check exact Pólya–Gamma updates against quadrature, and assess mixture predictions under relabeling. |
| [10](../section-10/section-10.html) | Gaussian ridge, car transmission and published HMC examples | Check leapfrog dynamics, run a slice-based NUTS chain and reconstruct selected image, plant and graph summaries from the lecture inputs. |
| [11](../section-11/section-11.html) | Four-state posterior for two unknown bits | Construct transition matrices, follow convergence from each state, compare precision by estimand and simulate coupled estimators. |
| [13](../section-12/section-12.html) | Gamma curvature, age-specific odds ratios and patient effects | Compare Gaussian fits on two scales, compute Bayes factors by Laplace and quadrature, and integrate patient effects over the scale grid. Project STAR extends the method to grouped scores. |
| [14](../section-13/section-13.html) | Mixture CAVI, gradient estimates, Gaussian schedules and prediction | Refit the five-component teaching model, score held-out points, compare parallel and sequential sweeps, and reproduce the two digit predictions across 100 masks. The palette investigation uses simulated features and the topic calculation uses the lecture's illustrative word probabilities. |

## Fall 2026 worked examples by assignment

The [question index](../practice.html) opens the worked examples in their
notebooks. Use the [R Markdown index](../practice.Rmd) to browse the links in
the repository. Question labels follow the Fall assignments. The six
standalone handouts use section numbers.

| Fall homework | Worked examples | Main computational check |
|---|---|---|
| 1 | [Section 1](../section-01/section-01.html#practice-01) | Compare filtering, running averages, interval coverage and rare-event precision with exact benchmarks. |
| 2 | [Section 2](../section-02/section-02.html#practice-02) and [Section 11](../section-11/section-11.html#practice-11) | Compare iid and dependent draws, make a decision under asymmetric loss and predict a request count. Derive the AR(1) long-run variance in Section 11. |
| 3 | [Section 3](../section-03/section-03.html#hw03-q1) | Check predictive moments for known and unknown variance by simulation. |
| 4 | [Section 3](../section-03/section-03.html#hw04-q1) | Check pooling, inverse-CDF draws, within-school dependence and the covariance update. |
| 5 | [Section 4](../section-04/section-04.html#practice-04) | Use 442 Ames sales to compare error laws, intervals and prior choices. |
| 6 | [Section 5](../section-05/section-05.html#practice-05) | Compare taste-test evidence and enumerate plant models. [Section 13](../section-12/section-12.html#practice-12) adds a worked check of Laplace error. |
| 7 | [Section 6](../section-06/section-06.html#practice-06) | Compare latency samplers with the exact target and diagnose a faulty envelope. |
| 8 | [Section 7](../section-07/section-07.html#practice-07) | Fit two lines, relabel draws, check mixing and predict quiet mornings. |
| 9 | [Section 8](../section-08/section-08.html#practice-08) then [Section 9](../section-09/section-09.html#practice-09) | Compare Metropolis and augmented Gibbs on the same simulated and observed booking contrasts. |
| 10 | [Section 10](../section-10/section-10.html#practice-10) | Check two samplers against quadrature and compare paired predictions under contrast loss. |
| 11 | [Section 14](../section-13/section-13.html#practice-13) | Derive the assignment and mean updates and follow the two means for 30 sweeps. |

## What changed in the audit

- Sections 1–4 already had extensive worked calculations. The revisions align priors and prediction targets, bring in Minnesota radon and Eight Schools, and follow the RedPajama design through held-out prediction.
- Sections 5–8 needed the revised applications alongside the core algorithms. The timber, coal, school, pump, lake and radiocarbon examples now run against the inputs described in class. The lake exercise compares two shorter fixed-proposal chains. The slide's 256-run comparison remains the larger reference experiment.
- Sections 9–11 previously featured one main demonstration each. Each now covers all four lecture subsections. The car NUTS fit is runnable. The published applications use selected archived counts or coefficients to reconstruct specific results.
- The Laplace notebook previously concentrated on the STAR extension. The main sequence now reproduces the transformed-rate benchmark, odds-ratio evidence and treatment-contrast density, including an independent quadrature overlay.
- The variational Bayes notebook previously followed a single sequential Gaussian fit. It now moves from soft assignments and held-out mixture scores through gradient estimation and parallel sweeps to the applications. ImageCLEF is a transfer exercise and the digit figure uses the two inputs and masks from the class demonstration.
