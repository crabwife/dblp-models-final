# dblp productivity models

`dblp_models/` is a notebook pipeline. Each task has `input/`, `src/`, and
`output/`, with relative symlinks connecting upstream outputs to inputs.

| Task | Purpose |
| --- | --- |
| `a_import` | Load the local source data |
| `b_prepare` | Prepare the cohorts, panels, and transitions |
| `c_fit`, `d_simulate` | Fit and simulate models, with notebooks under `src/manuscript/` and `src/supplement/` |
| `e_diagnose` | Calculate numerical diagnostics and model comparisons |
| `f_plot` | Internal figure notebooks in `src/exploratory/` write to `output/exploratory/`. `src/pnas_figures.ipynb` writes the current PNAS figures to `output/pnas/`. |
| `g_report` | Export LaTeX macros, provenance, and the primary-model comparison CSV |

Install `dblp_models/requirements.txt`, put `adjusted_productivity.csv` in
`dblp_models/a_import/input/`, and run all cells in `dblp_models/run.ipynb`
from the `dblp_models/` working directory.

The manuscript GRW uses stage-specific increments. Supplemental fits and
simulations include AR(1)-Y (year-specific coefficients).

From the repo root, `make report` refreshes the macros and comparison CSV
from the checked-in diagnostics. `make paper` and `make si` build the LaTeX
sources under `manuscript/`. Use figure paths under `f_plot/output/pnas/` and
load all generated macros from `g_report/output/results.tex`. Exploratory figures
and run logs are generated locally.

### AARC

`aarc_models/` generates the fieldwise Q–Q figure for the manuscript.
With access to the required data, run `make aarc-raw` before `make paper`.

### History ablation

HD-0H (`hd_0h_s`) refits HD-H with history coefficients fixed at zero in
both margins and every stage. It stays outside `primary_plot_models`.
The supplemental fit notebook also runs nested researcher cross-validation:
five outer test folds, five inner folds for HD-H decay selection, seed 63.
Positive gain means HD-H has lower held-out negative log score.

Run the complete notebook pipeline with the local source data to generate
`c_fit/output/hd_0h_s/history_gain.csv`, `nested_fold_scores.csv`, and
`nested_rho_scores.csv`, followed by the usual diagnostics and report.
Existing checked-in results predate this ablation; `make report` alone cannot
compute its fit or predictive comparison. The main manuscript source is unchanged.

The report generates these LaTeX reference commands (values in nats per
transition unless indicated):

| Command | Statistic |
| --- | --- |
| `\HDHistoryJointGainNats` | HD-0H minus HD-H joint held-out NLL |
| `\HDHistoryActivityGainNats` | Activity contribution to the joint gain |
| `\HDHistoryPositiveGainNats` | Positive-output contribution to the joint gain |
| `\HDHistoryJointNullNLL` | HD-0H joint held-out NLL |
| `\HDHistoryJointNLL` | HD-H joint held-out NLL |
| `\HDHistoryScholars` | Held-out researchers across outer folds |
| `\HDHistoryTransitions` | Held-out transitions across outer folds |
| `\HDHistoryOuterFolds`, `\HDHistoryInnerFolds` | Fold counts |

Margin-specific NLL commands also use `Activity` or `Positive` in place of
`Joint`. HD-0H's usual descriptive commands use the `HDNullHistory` prefix,
e.g. `\HDNullHistoryAnnualWassersteinMean` and
`\HDNullHistoryRankInitialFinal`. All new commands retain the existing
`si_` aliases and CSV provenance in `macro_manifest.csv`.
