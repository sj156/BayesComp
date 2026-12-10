# Worked examples by section

Use the section numbers to move between the lecture notes, the slides and the companion. The HTML pages contain the code, figures, numerical output and downloadable source. Each R Markdown file can be run against the course package.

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
| [12](../section-12/section-12.html) | Gamma curvature, age-specific odds ratios and patient effects | Compare Gaussian fits on two scales, compute Bayes factors by Laplace and quadrature, and integrate patient effects over the scale grid. Project STAR extends the method to grouped scores. |
| [13](../section-13/section-13.html) | Mixture CAVI, gradient estimates, Gaussian schedules and prediction | Refit the five-component teaching model, score held-out points, compare parallel and sequential sweeps, and reproduce the two digit predictions across 100 masks. The palette investigation uses simulated features and the topic calculation uses the lecture's illustrative word probabilities. |

## What changed in the audit

- Sections 1–4 already had extensive worked calculations. The revisions align priors and prediction targets, bring in Minnesota radon and Eight Schools, and follow the RedPajama design through held-out prediction.
- Sections 5–8 needed the revised applications alongside the core algorithms. The timber, coal, school, pump, lake and radiocarbon examples now run against the inputs described in class. The lake exercise compares two shorter fixed-proposal chains. The slide's 256-run comparison remains the larger reference experiment.
- Sections 9–11 previously featured one main demonstration each. Each now covers all four lecture subsections. The car NUTS fit is runnable. The published applications use selected archived counts or coefficients to reconstruct specific results.
- Section 12 previously concentrated on the STAR extension. The main sequence now reproduces the transformed-rate benchmark, odds-ratio evidence and treatment-contrast density, including an independent quadrature overlay.
- Section 13 previously followed a single sequential Gaussian fit. It now moves from soft assignments and held-out mixture scores through gradient estimation and parallel sweeps to the applications. ImageCLEF is a transfer exercise and the digit figure uses the two inputs and masks from the class demonstration.
