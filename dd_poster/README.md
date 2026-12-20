# The dynamics of scientific productivity

Dynamics Days 2027 · A0 landscape · [methods preview](poster.pdf)

The TeX source has two layouts. A fresh checkout shows the questions, definitions and two TikZ illustrations. The full build replaces the methods prompts with four vector figures and data-derived captions. The decorative header, three seven-year sequences and memory weights are illustrations. No example outcomes enter the data pipeline.

## Build from this directory

Use XeLaTeX, latexmk, Raleway and Lato with the included [Gemini theme](https://github.com/anishathalye/gemini). Optional `uvm-logo` and `vcsi-logo` files can be PDF or PNG. In a fresh checkout, `make` builds the methods preview.

For the full version, run `make setup` once in this directory. It creates `.venv` and installs the plotting and modeling dependencies there. Subsequent builds select that environment automatically. No shell activation is needed. To reuse an existing environment, skip setup and run `make full PYTHON=/path/to/python`.

Use the **global AARC wide panel** exported by the trajectory notebook, with one row per `dblp_id` and nonnegative integer publication counts in columns `0` through `11`. Keep trailing missing follow-up blank. The 13-field roster and DBLP panels have different definitions.

```bash
cd dd_poster
make setup && make full
```

The importer checks `AARC_PANEL`, then `a_import/input/secret_scientist_trajectories.csv`, then `~/Desktop/NSF_GRFP/NSF_EDA/data/trajectories/secret_scientist_trajectories.csv`. To use a different path, run `AARC_PANEL=/absolute/path/to/secret_scientist_trajectories.csv make full`. Set `PYTHON` to select another interpreter.

- `make full` runs the pipeline and builds the ignored `poster-results.pdf`.
- `make figures` or Run All in `run.ipynb` from this directory runs the same four notebooks in order. Input symlinks resolve relative to the checkout. Each stage receives its own namespace.
- The last notebook writes `d_plot/output/ready.tex` after all plots. Recompile `poster.tex` in the editor to use those results. The runner clears that marker on startup. Removing only that marker restores the methods layout.
- Keep inputs, intermediate cohorts and outputs local. The original template tracks `poster.pdf` and some TeX build products. Review staged files before publishing a local build.

## Analyses

The seed is 63. The run settings live in `config.json`. Check the sample counts in `a_import/output/cohorts.csv` and the model diagnostics before interpreting a new build.

| Stage | What it produces |
| --- | --- |
| `a_import` | A seven-year cohort with a positive total and a separate complete 12-year cohort including zero totals. No identifier is exported. |
| `b_dynamics` | Burst concentration, fixed-total timing test, rank correlations, Chapman–Kolmogorov residuals and simulation references. |
| `c_models` | Four new AARC fits and simulated 12-year histories summarized by Q–Q coordinates, rank, reentry, zero mass and moments. |
| `d_plot` | `totals.pdf`, `timing.pdf`, `dynamics.pdf`, `comparison.pdf`, RMS gaps and the caption macros. |

### Timing and dynamics

- For each positive seven-year history, maximize the fraction of output in three consecutive years. Recompute the maximum after each within-person permutation. Plot the cumulative distributions at 2.5 percentage point intervals. The statistic uses unbinned shares.
- The fixed-factor benchmark adds an explicit independent Poisson observation process to [Shockley (1957)](https://doi.org/10.1109/JRPROC.1957.278364). For the timing test only, estimate relative age weights on 80% of complete histories. Reallocate each held-out positive total using those multinomial probabilities. Compare mean adjacent products of standardized residuals to their simulated distribution. This one-sided plug-in test treats the estimated profile as fixed.
- Rank correlations use average ties. Reentry is the probability of positive output next year for a gap of exactly 1–5 consecutive zeros following publication. Omit gaps without an observed next year. Suppress estimates with fewer than 30 observations at risk. The pooled age and duration composition may vary with gap length.
- The poster uses a new age-specific Chapman–Kolmogorov test. For each starting age, compose transitions through **exact** middle-year counts. Bin only the endpoints into 0, 1, 2–3, 4–7, 8–15 and 16+. Pool observed and expected counts over ages, normalize by start-bin support, and display the signed difference in percentage points. The test statistic is the start-frequency-weighted sum of squared row residuals. Reassign successors within exact counts independently at each age, preserving every adjacent transition table. A discrepancy can also arise from unobserved heterogeneity. Agreement alone cannot establish the Markov property.
- All three upper-tail Monte Carlo tests include ties and use (exceedances + 1)/(draws + 1) with 999 draws by default.

### Model comparison

The poster refits the manuscript's temporal specifications on the same complete 12-year AARC histories. It imports the estimator notebook under `../dblp_models/c_fit/src/` and uses the manuscript offset and stages truncated to transition starts 0–4, 5–7 and 8–10. A longer optimizer line search preserves the likelihoods. These are descriptive simulation checks. The original manuscript scores and the conference abstract's earlier tests are separate analyses.

- The persistent benchmark uses a unit-mean lognormal factor. Estimate the common age profile by column means and the factor variance by the nonnegative excess variance of totals divided by the squared mean total. Generate every year from that shared latent factor.
- The censored GRW, first-order hurdle and HD-H models share the same resampled starting counts within a replicate. Later years are simulated recursively. H-AR(1) uses exponential restart draws. HD-H excludes the current count from the historical average. Its positive equation uses the equivalent active-indicator coding in the display instead of the restart indicator in the implementation. Select decay on 51 values from 0 to 0.98 by fivefold researcher cross-validation, then refit on the complete cohort.
- Curves average 20 independent ensembles of 10,000 paths each. Q–Q curves standardize log positive totals within each ensemble. See `c_models/output/moments.csv` for location, spread and zero mass. A standardized Q–Q match alone cannot establish agreement in inequality or scale. RMS gaps compare the averaged curves to observations on common supported points, excluding the rank at initialization.
