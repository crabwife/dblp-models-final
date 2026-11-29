# Comparable fitting experiment

Branch `comparable-fitting` starts at main commit
`f520ac3016dcfb44508a5f3bf111da97c4b9bcdb`. Main and its pushed results
remain the baseline. No manuscript paper source is edited on this branch;
its fitting/initialization prose must be reconciled before publication.
SI methods and tables describe this experimental protocol.

| Rule | Experimental protocol |
| --- | --- |
| Population | Same 510 complete careers; 10,200 age-0-to-19 transitions |
| Fits | Shared cohort for every model, including supplemental fits |
| Stages | Fixed transition-start stages 0–4, 5–7, 8–13, 14–19 |
| Initialization | Identical empirical year-zero draws for age-one simulators |
| GRW and AR(1) | Gaussian likelihood with zeros censored at the simulation floor |
| H-AR(1) | Existing distinct dropout, continuation, and reentry equations |
| HD models | Same specification with/without history; unpenalized logistic MLE |
| Prediction | Same five outer researcher folds; HD-H rho selected by five inner folds |
| Score | Zero probability plus positive density on original output, with Jacobians |
| W1 | Primary mean/slope use generated years 1–20, excluding initialization |
| AR(6,6) | Separate SI analysis with six observed starting years; common horizon 6–20 |

`c_fit/src/helper_funcs.ipynb` holds shared fitting/scoring definitions;
it is loaded by task notebooks and excluded from the pipeline execution plan.
Every notebook contains code cells only. Seed is 63. Available follow-up is
retained as `b_prepare/output/panel_available.csv` and
`transitions_available.csv`; it is not the primary fitting population.
Legacy `empirical_available` labels in diagnostic CSVs now refer to the
complete `panel.csv` on this branch, so their risk sets also match.

## Run side by side

From the existing repo root, after fetching the branch:

```bash
SOURCE_DATA="$(pwd)/dblp_models/a_import/input/adjusted_productivity.csv"
git fetch origin
git worktree add -b comparable-fitting ../shockley_paper_comparable origin/comparable-fitting
cd ../shockley_paper_comparable/dblp_models
ln -s "$SOURCE_DATA" a_import/input/adjusted_productivity.csv
```

The source-data path is captured before changing directories.
The data file may be shared; generated outputs belong to each worktree.

Install `requirements.txt` in your existing environment, then run all cells
of `run.ipynb` from `dblp_models/`, or execute:

```bash
python - <<'PYTHON'
import json
from pathlib import Path
scope = {'__name__':'__main__'}
for cell in json.loads(Path('run.ipynb').read_text())['cells']:
    exec(compile(''.join(cell['source']),'run.ipynb','exec'),scope)
PYTHON
```

After the run, `make si` from the repository root builds the experimental SI.
The checked-in generated outputs inherited from main are historical until
this full run completes; do not interpret them as reformed results.

## Inspect results

| File | Contents |
| --- | --- |
| `e_diagnose/output/prediction_summary.csv` | Activity, positive, and joint held-out scores for five models |
| `e_diagnose/output/prediction_contrasts.csv` | H-AR(1) → HD-0H → HD-H gains |
| `e_diagnose/output/prediction_fold_scores.csv` | Paired outer-fold scores |
| `e_diagnose/output/prediction_rho_scores.csv` | Training-only inner-fold decay search |
| `e_diagnose/output/history_gain.csv` | History gain, same summary schema as baseline |
| `e_diagnose/output/common_horizon_wasserstein.csv` | All-model W1 over years 6–20 |
| `h_compare/output/baseline_vs_comparable.csv` | Saved main statistics alongside experimental results |

Positive gain means lower held-out NLL for the later model, in nats per
transition. Use `\HDHistoryJointGainNats`,
`\HDArchitectureJointGainNats`, and `\HDTotalJointGainNats` for the
three joint contrasts. Margin tags replace `Joint` with `Activity` or
`Positive`. Model score tags are `\GRWCVJointNLL`, `\AROneCVJointNLL`,
`\HurdleAROneCVJointNLL`, `\HDNullHistoryCVJointNLL`, and
`\HDHurdleCVJointNLL`. Existing descriptive macros remain available.

The saved aggregate baseline manifest is imported through `a_import` and
passed along the PDP dependency chain. Baseline-versus-branch differences
reflect the whole protocol change; W1's averaging window and dropout's
empirical cohort also change, so these are not individual ablations.
Complete-career selection still limits the population to which findings apply.
ARW4's strictly positive continuous distribution is retained as a separate
supplemental benchmark; it is not given an artificial zero mass to enter
the mixed-distribution log-score comparison.

AARC notebooks and manuscript assets remain available in their existing paths.
