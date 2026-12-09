# Stochastic dynamics of scientific productivity

Why do some researchers publish so much more than others? We investigate whether differences in cumulative scientific productivity can arise from stochastic temporal dynamics without imposing persistent differences in individual ability. This repository contains the DBLP analyses for our manuscript in preparation. We compare models of annual publication output against the observed distribution of career totals, temporal rank persistence, and the dynamics of inactivity and reentry.

## Fitting and simulation protocol

`seed-averaging` adds simulation averaging to the matched fitting protocol.
Its starting commit, `9abc404994247b0464839d36d81e6c564afbfc7d`, is
preserved on `single-seed`. The older fitting protocol remains on
`legacy-fitting`. Main manuscript source is unchanged; edit its methods
and captions locally. The SI is updated on this branch.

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

## Simulation averaging experiment

Branch `seed-averaging` starts from promoted main commit
`9abc404994247b0464839d36d81e6c564afbfc7d`. The same commit is preserved
on `single-seed`. The fitting protocol above is unchanged.

The normal pipeline now computes simulation diagnostics separately for
seeds 0–199, then feeds their averages into the same report tags and
figure filenames. It streams one seed at a time through the existing
diagnostic notebooks and discards temporary trajectories. This takes
substantially longer than the reference run because all simulation
diagnostics are evaluated for every model and seed. It does not refit
the models for each simulation seed. Cross-validation is unchanged.

Run all cells of `run.ipynb` from `dblp_models/`, using the existing source
CSV and environment. The runner orders `09_seed_comparison.ipynb` after
`11_seed_averages.ipynb`; the former consumes the same seed diagnostics
rather than replaying another set of simulations. `seed_helpers.ipynb`
is loaded by the averaging task and is not an independent pipeline task.

```bash
python -u - <<'PYTHON'
import json
from pathlib import Path
scope = {'__name__':'__main__'}
for cell in json.loads(Path('run.ipynb').read_text())['cells']:
    exec(compile(''.join(cell['source']),'run.ipynb','exec'),scope)
PYTHON
```

From a second terminal in `dblp_models`, inspect
`e_diagnose/output/simulation_ensemble_progress.csv` to see completed
seeds. Report generation follows only after averaging finishes.
Generated results inherited from `single-seed` remain historical until
the new full pipeline run completes. No empirical averages are claimed
by the source-only branch update.

| Ensemble output in `e_diagnose/output/` | Purpose |
| --- | --- |
| `simulation_metric_runs.csv` | Full-sample diagnostics for each model and seed |
| `simulation_metric_summary.csv` | Means, medians, SDs, MCSEs and central simulation intervals |
| `simulation_curve_intervals.csv` | Mean annual/rank/residual curves and pointwise seed intervals |
| `simulation_convergence.csv` | Running means and MCSEs at increasing seed counts |
| `seed_residual_rankings.csv` | Per-seed QQ/RMS ordering, including HD-0H |
| `seed_coverage.csv` | Undefined or missing per-seed diagnostics |
| `single_seed_vs_ensemble.csv` | Seed-63 values alongside ensemble summaries |
| `reference_seed/` | Archived seed-63 diagnostic CSVs |
| `simulation_aggregation.csv` | Averaging and interval definitions |

Existing scalar tags and figure paths are retained. New tags include
`\SimulationSeedCount`, `\SimulationTrajectoriesPerSeed`, and the
`QQResidualRMSGap` suffix for every model prefix. Scalar suffixes
`MCSE`, `SimulationLower`, and `SimulationUpper` give numerical standard
errors and central seed intervals, e.g.
`\HDHurdleAnnualWassersteinMeanMCSE` and
`\HDNullHistoryQQResidualRMSGapSimulationUpper`.
Undefined ensemble statistics produce an em dash rather than silently
averaging only the seeds where the metric exists.

The main manuscript source is untouched; update its captions and methods
locally to identify ensemble summaries. The SI describes averaging and
includes generated simulation-variability and convergence figures.
Empirical plots and cross-validation scores are not averaged. Only
illustrative individual paths remain explicitly labeled seed-63 examples.
The historical `early_cumulative_violin` filename now contains mean ECDFs
so that its content can be averaged without pooling researchers across seeds.

Reference-seed knots fix plotting grids; ECDFs and histogram densities
are evaluated at those coordinates within each seed before averaging.
Mean residual curves and mean per-seed RMS gaps remain separate quantities.
Simulation intervals condition on fitted parameters and are not confidence
intervals from resampling/refitting the empirical researchers.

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

## Initial heterogeneity sensitivity

The primary analysis samples year-zero output from the empirical cohort.
The sensitivity analysis gives every researcher the empirical year-zero
mean instead, holding fitted parameters fixed. It runs the five primary
models under three starting conditions with the same 200 seeds and 10,000
trajectories per condition, model and seed: empirical resampling, identical
mean starts, and activity-preserving equal-positive starts.

After the primary pipeline has produced the fitted inputs and diagnostics,
run the focused pipeline from `dblp_models`:

```bash
python -u - <<'PY'
import json
from pathlib import Path

path = Path("run_initial_heterogeneity.ipynb")
scope = {"__name__": "__main__"}
for cell in json.loads(path.read_text())["cells"]:
    exec(compile("".join(cell["source"]), str(path), "exec"), scope)
PY
```

This does not repeat fitting or the primary ensemble. A full `run.ipynb`
also includes the check. Completed seeds are cached by code and input
identity; rerunning the focused pipeline resumes the same experiment.
Changes to inputs or code select a new cache.

Inspect `e_diagnose/output/initial_heterogeneity/`:

| File | Contents |
| --- | --- |
| `progress.csv` | Completed seeds and elapsed time |
| `protocol.csv` | Common starting value, simulation size and fixed-fit design |
| `metric_summary.csv` | Per-condition mean, MCSE and central 95% simulation interval |
| `paired_changes.csv` | Common-start minus empirical-start differences, paired by seed |
| `paired_activity_changes.csv` | Activity-preserving minus empirical-start differences |
| `paired_common_vs_activity.csv` | Common-start minus activity-preserving differences |
| `initialization_checks.csv` | Starting means, zero fractions and distinct positive values by seed |
| `metric_runs.csv` | Individual seed diagnostics |
| `annual_curves.csv` | Annual Gini and zero-output percentage, including simulation intervals |
| `empirical_metrics.csv` | Empirical targets using the same diagnostic definitions |

Figures are saved to
`f_plot/output/initial_heterogeneity/annual_sensitivity.pdf` and `.png`.
Shading shows central 95% simulation intervals conditional on fixed fits.

Year-zero rank correlations are undefined when everyone starts tied and
are omitted. Five-year-lag slopes use endpoint years 6–20 in both
conditions, so they differ from the main table's years 5–20 summary.
The paired empirical-start condition is recomputed for this comparison.
Undefined diagnostics remain undefined rather than dropping unsupported
bins, durations or seeds. Positive paired changes mean a larger statistic,
not necessarily a worse fit.

This checks sensitivity to initial dispersion, not whether real careers
began identically. Parameters were fitted to heterogeneous careers.
Primary outputs and manuscript reference tags are unchanged.

The activity-preserving condition retains the exact sampled zero/nonzero
assignments from the empirical-start condition within each seed. Every
positive value is replaced by the complete cohort's mean positive year-zero
output. Starting means agree in expectation, rather than necessarily in
each finite sample. This separates initial activity composition from
heterogeneity among active researchers; it does not assume that either is
independent of ability. Paired comparisons use the same fixed fits and seeds.
The annual figure includes all three conditions.

The runner requires the empirical dropout bins and rates to reproduce the
saved primary target and records the matching cohort in
`dropout_reference_audit.csv`. After aggregation,
`primary_equivalence_audit.csv` checks all 55 shared empirical-start
diagnostic means against the primary ensemble; the deliberately different
rank-slope window is excluded. Any failed audit stops the focused pipeline
before plotting. Rerun the same focused pipeline after pulling this update.

## December manuscript figures

Run `run.ipynb` from `dblp_models/` with `DBLP_PIPELINE=december-figures` to
render the figures from the checked-in diagnostic tables. The full
pipeline also renders them and recomputes the Gaussian rank reference from the
prepared DBLP panel and fitted GRW innovation variances.

The PDF and PNG files go to `f_plot/output/pnas/` with the prefix
`pnas_dblp_dec_`.

| Figure | Layouts |
| --- | --- |
| `qq_rms_gap` | `onecol`, `twocol` |
| `average_{log_main,linear_main}` | `onecol`, `twocol` |
| `average_rank_{log_main,linear_main}` | `twocol`, `sidecaption` |
| `annual_qq_{2x2,1x4,annual_stack,cumulative_stack}` | `twocol` |

The QQ curves use positive totals in career years 17–20. The inset shows
the mean of the per-seed RMS gaps from DBLP. Annual trajectories plot the
arithmetic mean of adjusted publications per researcher, including zeros.
`log_main` plots all three series on a log axis, with DBLP and HD-H on a
linear axis in the inset. `linear_main` puts the linear comparison in the
main panel and the three-series log view in the inset.

Rank persistence compares each year's annual output rank to year zero. The
dotted Gaussian GRW reference uses a Gaussian log start with the empirical
year-zero log-offset variance, the fitted stage-specific innovation variances,
and no zero floor. It converts the resulting Pearson correlation to Spearman
correlation using the bivariate Gaussian formula.

The combined annual and QQ figures show DBLP and HD-H on linear main axes
for annual mean and spread, with all three series in the semilog insets.
Annual variance is computed across researchers within each cohort and year,
then averaged across simulation seeds for each model. Both QQ panels use
the same theoretical normal quantiles for standardized log positive totals.

`2x2` stacks annual moments on the left and QQ panels on the right.
`annual_stack` stacks annual mean over variance in a 2:1 grid, with QQ and
residuals occupying the other two columns. `cumulative_stack` gives mean
and variance separate columns and stacks the QQ panels in the last column.

`1x4` places annual mean, annual SD, QQ and QQ residuals in a single row.
It uses the mean of the per-seed cohort standard deviations for each model.

## Q–Q residual gap and model fidelity

The [Q–Q fidelity analysis](dblp_models/i_qq_fidelity/README.md) compares
the four-year residual RMS gap with Q–Q R², KS, and Wasserstein distances
against independent empirical criteria. Run `run.ipynb` from
`dblp_models/` with `DBLP_PIPELINE=qq-fidelity` to use the saved benchmark
and standard DBLP source CSV. The full pipeline also runs this analysis.
Tables, figures, and LaTeX macros are in `dblp_models/i_qq_fidelity/output/`.
