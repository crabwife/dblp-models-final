# The dynamics of scientific productivity

Dynamics Days 2027 · 48 × 36 in landscape (121.92 × 91.44 cm) · [methods preview](poster.pdf)

The poster starts with Shockley's fixed traits and asks when the papers appear. Each model's equations sit beside the check that motivates the next model. The tracked PDF shows the most recent poster results. Compiling without local outputs gives the methods preview. The full build adds three empirical plots, two model figures, fitted values and a comparison table. The Chapman–Kolmogorov test appears as an equation and a permutation p-value. The three permutations of twelve papers, the header and the memory diagram are illustrations.

## Build from this directory

Use XeLaTeX, latexmk, Raleway and Lato with the included [Gemini theme](https://github.com/anishathalye/gemini). Optional `uvm-logo` and `vcsi-logo` files can be PDF or PNG. In a fresh checkout, `make` builds the methods preview.

For the full version, run `make setup` once in this directory. It creates `.venv` and installs the plotting and modeling dependencies there. Subsequent builds select that environment automatically. No shell activation is needed. To reuse an existing environment, skip setup and run `make full PYTHON=/path/to/python`.

For the full build, point `AARC_PANEL` to the local wide panel used by the import notebook. Keep all inputs and generated estimates local. The default search order is unchanged. Set `PYTHON` to select another interpreter.

```bash
cd dd_poster
make setup
AARC_PANEL=/path/to/panel.csv make full
```

- `make full` runs the pipeline and builds the ignored `poster-results.pdf`.
- `make figures` or Run All in `run.ipynb` from this directory runs the same four notebooks in order. Input symlinks resolve relative to the checkout. Each stage receives its own namespace.
- The last notebook writes `d_plot/output/ready.tex` after all plots and the comparison table. If you have figures from an earlier checkout, run `make full` to regenerate them. Older markers without Q–Q residuals select the preview. Recompile `poster.tex` in the editor to use those results. The runner clears that marker on startup. Removing the marker restores the preview.
- For a local preview with only the three empirical plots, extract the supplied preview bundle inside `dd_poster`. It places three PDFs and `empirical.tex` in `d_plot/output/preview/`. Run `make` with no current results marker. This preview includes eligible gaps from shorter careers. The full build takes precedence and restricts reentry to complete careers for comparison with the simulations.
- Keep inputs, intermediate cohorts and outputs local. The original template tracks `poster.pdf` and some TeX build products. Review staged files before publishing a local build.

## Analyses

The seed is 63. The run settings live in `config.json`. Check the sample counts in `a_import/output/cohorts.csv` and the model diagnostics before interpreting a new build.

| Stage | What it produces |
| --- | --- |
| `a_import` | A seven-year cohort with a positive total and a separate complete 12-year cohort including zero totals. No identifier is exported. |
| `b_dynamics` | Burst concentration, fixed-total timing test, rank correlations, Chapman–Kolmogorov residuals and simulation references. |
| `c_models` | Four new AARC fits and simulated 12-year histories summarized by Q–Q coordinates, rank, reentry, zero mass and moments. |
| `d_plot` | `burstiness.pdf`, `rank_persistence.pdf`, `reentry.pdf`, `totals.pdf`, `comparison.pdf`, `qq_residuals.csv`, RMS gaps and the caption macros. |

### Reading the figures

1. `burstiness.pdf` shows the share of faculty whose busiest three consecutive years account for at least the indicated fraction of their first seven years' publications. The comparison shuffles annual counts within each career.
2. `rank_persistence.pdf` shows Spearman correlations with entry and with ranks three and five years earlier.
3. `reentry.pdf` shows the probability of publishing next year after one to five consecutive inactive years following publication.
4. `totals.pdf` pairs the normal Q–Q plot with signed departures from the diagonal for observed, fixed-rate and GRW totals. The caption contrasts the median and 99th percentile. Mean and standard deviation ratios use all totals, including zeros.
5. `comparison.pdf` overlays all four models and the data. The table reports the simulated-to-observed mean ratio and three root mean square gaps from the empirical curves.

### Q–Q residuals

For each source and simulation replicate, take the log of positive 12-year totals and standardize using the sample standard deviation. At each percentile from 1 to 99, subtract the standard normal quantile from the corresponding standardized log quantile. A positive residual places that quantile above the reference line. The steps in the empirical lower tail reflect tied publication counts.

`d_plot/output/qq_residuals.csv` contains the observed and ensemble-averaged model residuals. The table's Q–Q column measures the root mean square difference between each model's mean residual curve and the observed curve. Subtracting the same normal quantile from both curves leaves the original gap unchanged. A model with a smaller gap better reproduces the empirical departures, even if a different model is closer to the diagonal. The poster uses AARC years 0–11 throughout this comparison. The manuscript's DBLP analysis uses years 17–20 separately.

### Timing and dynamics

- For each positive seven-year history, maximize the fraction of output in three consecutive years. Recompute the maximum after each within-person permutation. Plot the fraction at or above each lower bin edge at 2.5 percentage point intervals. The statistic uses unbinned shares.
- The fixed-factor benchmark adds an explicit independent Poisson observation process to [Shockley (1957)](https://doi.org/10.1109/JRPROC.1957.278364). For the timing test only, estimate relative age weights on 80% of complete histories. Reallocate each held-out positive total using those multinomial probabilities. Compare mean adjacent products of standardized residuals to their simulated distribution. This one-sided plug-in test treats the estimated profile as fixed.
- Rank correlations use average ties. Reentry is the probability of positive output next year for a gap of exactly 1–5 consecutive zeros following publication. Omit gaps without an observed next year. Suppress estimates with fewer than 30 observations at risk. The pooled age and duration composition may vary with gap length.
- The poster uses a new age-specific Chapman–Kolmogorov test. For each starting age, compose transitions through **exact** middle-year counts. Bin only the endpoints into 0, 1, 2–3, 4–7, 8–15 and 16+. Pool observed and expected counts over ages, normalize by start-bin support, and save the signed differences as proportions in `b_dynamics/output/ck.csv`. No heatmap is generated. The test statistic is the start-frequency-weighted sum of squared row residuals. Reassign successors within exact counts independently at each age, preserving every adjacent transition table. A discrepancy can also arise from unobserved heterogeneity. Agreement alone cannot establish the Markov property.
- All three upper-tail Monte Carlo tests include ties and use (exceedances + 1)/(draws + 1) with 999 draws by default.

### Model comparison

The poster refits the manuscript's temporal specifications on the same complete 12-year AARC histories. It imports the estimator notebook under `../dblp_models/c_fit/src/` and uses the manuscript offset and stages truncated to transition starts 0–4, 5–7 and 8–10. A longer optimizer line search preserves the likelihoods. These are descriptive simulation checks. The original manuscript scores and the conference abstract's earlier tests are separate analyses.

- The persistent benchmark uses a unit-mean lognormal factor. Estimate the common age profile by column means and the factor variance by the nonnegative excess variance of totals divided by the squared mean total. Generate every year from that shared latent factor.
- The poster uses the [original SE-Hurdle-S name](https://github.com/crabwife/dblp-models-final/blob/1768651bbbccd969b2ec4aa1a90b12ba475e264e/dblp_models/c_fit/src/manuscript/06_se_hurdle_s.ipynb) for the stagewise hurdle with geometrically weighted history and nonnegative history coefficients on both margins. The current estimator and intermediate CSVs retain the manuscript label `HD-H`. We use the current fitting procedure throughout. The comparison with H-AR(1) changes both the history terms and the specification of the hurdle, so the difference in errors cannot be attributed to memory alone.
- The censored GRW, first-order hurdle and SE-Hurdle-S models share the same resampled starting counts within a replicate. Later years are simulated recursively. H-AR(1) uses exponential restart draws. SE-Hurdle-S excludes the current count from the historical average. Its positive equation uses the equivalent active-indicator coding in the display instead of the restart indicator in the implementation. Select decay on 51 values from 0 to 0.98 by fivefold researcher cross-validation, then refit on the complete cohort.
- Curves average 20 independent ensembles of 10,000 paths each. Q–Q curves standardize log positive totals within each ensemble. See `c_models/output/moments.csv` for location, spread and zero mass. A standardized Q–Q match alone cannot establish agreement in inequality or scale. RMS gaps compare the averaged curves to observations on common supported points, excluding the rank at initialization.
