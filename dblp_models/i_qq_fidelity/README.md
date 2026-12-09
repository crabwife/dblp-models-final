# Four-year Q–Q residual gaps and empirical fidelity

## Findings

The benchmark compares seven model specifications on 510 complete careers and 10,200 transitions. The primary comparison uses five specifications with the same age-one initialization and complete criterion support. The expanded comparison adds ARW4 and AR(6,6), using the criteria shared by all seven specifications. Each full-cohort result uses 200 simulation seeds and 10,000 trajectories per model and seed.

### Full-cohort concordance

Agreement is oriented so that a positive Kendall tau-b means the diagnostic ranks the models in the same direction as the fidelity score.

| Diagnostic | Overall tau-b | Temporal tau-b | Non-temporal tau-b |
| --- | ---: | ---: | ---: |
| Q–Q residual RMS gap | 0.60 | 0.40 | 0.80 |
| Lognormal Q–Q R² | −0.20 | 0.00 | 0.00 |
| Discrepancy from observed Q–Q R² | 0.40 | 0.60 | 0.20 |
| Fitted lognormal KS | −0.20 | 0.00 | 0.00 |
| Four-year totals KS | 0.80 | 0.60 | 1.00 |
| Four-year totals Wasserstein | 0.80 | 0.60 | 1.00 |
| Annual Wasserstein | 0.60 | 0.40 | 0.80 |

The gap orders 8 of 10 model pairs correctly for total fidelity, 7 of 10 for temporal fidelity, and 9 of 10 for non-temporal fidelity. The corresponding counts for raw R² are 4, 5, and 5. Neither series has ties in these comparisons. Their Spearman correlations are (0.70, 0.60, 0.90) and (−0.20, −0.10, 0.10), respectively.

The three temporal disagreements are AR(1) versus H-AR(1), GRW versus AR(1), and GRW versus H-AR(1). The residual gaps for AR(1) and H-AR(1) are close (about 0.098 and 0.099). GRW has the largest gap and ranks third on the temporal composite. Activity spells and reentry account for some of the temporal association. The gap has tau-b 1.00 against the longest inactive spell, 0.80 against reentry, and 0.00–0.40 against the rank-persistence criteria. The partial Spearman association with temporal fidelity controlling for the non-temporal score is −0.10 in the five-model comparison.

Omitting GRW gives tau-b 0.67 for all three composites. The gap orders all three pairs within the age-one hurdle models in the full sample. Omitting either HD variant gives temporal tau-b 0.00. Adding the supplemental models gives temporal tau-b 0.05, compared with 0.53 for the five primary models under the same reduced criterion set. The primary gap's temporal tau-b ranges from 0.00 to 0.40 across the seven diagnostic windows. Across 2,000 uniform family-weight draws its central 95% range is 0.20–0.80. Across 1,000 paired seed bootstrap draws its central range is about 0.32–0.60. These ranges address weighting and finite simulation variability conditional on the cohort and fits.

### Separate held-out researchers

Each of the original outer fits uses 408 researchers for fitting. The 102 held-out researchers are split into disjoint 51-person validation and test blocks. Both directions are evaluated with separate simulation seed banks. The mean across five outer splits is:

| Validation diagnostic | Overall tau-b | Temporal tau-b | Non-temporal tau-b |
| --- | ---: | ---: | ---: |
| Q–Q residual RMS gap | 0.300 | −0.078 | 0.389 |
| Lognormal Q–Q R² | −0.120 | −0.041 | 0.008 |
| Discrepancy from observed Q–Q R² | 0.140 | 0.303 | −0.109 |
| Four-year totals Wasserstein | 0.600 | 0.159 | 0.693 |
| Annual Wasserstein | 0.660 | 0.181 | 0.754 |
| Non-temporal fidelity alone | 0.654 | 0.233 | 0.828 |
| Equal blend of non-temporal fidelity rank and gap rank | 0.555 | 0.148 | 0.706 |

For the RMS gap, selecting the validation winner incurs mean regret of 0.323 on the overall test composite and 0.371 on the temporal composite. Regret is the difference between the best observed test score for the roster and the selected model's score. Annual Wasserstein regret is 0.081 and 0.131. Omitting GRW leaves RMS gap tau-b 0.10 overall and 0.075 for temporal fit. Among the three age-one hurdle specifications the held-out temporal result is 0.333. Architecture comparisons are descriptive. The folds overlap in training data and the two directions share a fit.

### Manuscript interpretation

> Across five fitted models, the four-year Q–Q residual gap agreed with overall empirical fidelity for eight of ten model pairs, compared with four of ten for lognormal Q–Q R². The association was strongest for marginal fidelity and weakened for temporal outcomes on separate researchers.

The empirical residual curve provides a constraint on distributional shape. In this benchmark, raw four-year KS and Wasserstein distances agree with broader fidelity at least as often as the gap. Annual Wasserstein performs best of these three distributional distances across the independent blocks. The results warrant a claim about the models compared and the resulting shape diagnostic. Identifying temporal dynamics requires observations beyond a cumulative-output distribution, and generalization to unseen architectures would require a separate benchmark.

## Scoring and evaluation

Families were fixed from the existing benchmark definitions before comparing their concordance with Q–Q diagnostics.

| Family | Domain | Criteria |
| --- | --- | --- |
| Four-year totals | Non-temporal | Mean and median share a location component. SD and zero fraction get one component each. |
| Annual moments | Non-temporal | Raw annual mean and median NRMSE share a location component. Annual variance NRMSE is separate. Generated years 6–20. |
| Inequality | Non-temporal | Four-year Gini error. |
| Activity dynamics | Temporal | Dropout and duration-specific reentry share a transition component. Longest inactive-spell KS gets the other. |
| Rank persistence | Temporal | Year-zero anchored rank error gets one component. Lag-three and lag-five errors share the other. Endpoints 11–20. |
| Annual changes | Temporal | NRMSE of the SD of adjacent-year offset-log changes. Destination ages 7–20. |

Signed scalar criteria use the absolute deviation of the simulation mean from the empirical target. Built-in distances are averaged over seeds. Criterion ranks run from 1 to 0, with midranks for ties. Ranks are averaged within components and families, then equally across families. All candidate diagnostics are excluded from all composites. The expanded comparison drops pooled dropout, reentry, and fixed-origin rank error for every model because of differences in initialization or support. A five-model comparison using the reduced criterion set isolates the change in metrics from the change in roster.

The original RMS gap compares standardized log positive totals at the 1st–99th percentiles. Raw Q–Q R² compares linearity, and the R² discrepancy compares agreement with the empirical value. The original one-sample fitted lognormal KS, raw two-sample distances on four-year totals, and mean annual Wasserstein on the common generated horizon provide additional diagnostics. Alternate windows reuse the same definition and fitted paths. Pair fractions report concordance among all and among untied pairs separately. Simulation seeds and overlapping pairs provide numerical sensitivity checks within the benchmark.

The held-out evaluation refits on the original outer training samples, with HD-H decay recovered from the archived inner folds. It checks the fits against the original outer-fold log scores and uses training-only initialization. Within each 51-person block, the usual minimum empirical reentry risk of 20 retains one or two durations. All temporal and distributional tests use held-out scholars. The optional larger-block protocol evaluates two 102-person blocks with nested tuning on 306 separate researchers and can be enabled with `DBLP_QQ_LARGER_BLOCKS=1`. Its completion could not be verified after the execution environment went offline.

## Run and inspect

Supply the standard `a_import/input/adjusted_productivity.csv`, then run `../run.ipynb` from `dblp_models/` with `DBLP_PIPELINE=qq-fidelity`. The focused mode uses the saved fitting parameters and ensemble statistics. The default full pipeline also runs the notebooks. Inputs follow the upstream diagnose, simulation, fit, and data symlinks.

- [Benchmark results](output/associations.csv), [model scores](output/composite_scores.csv), [criterion definitions](output/criterion_definitions.csv), and [model inventory](output/model_inventory.csv)
- [Pair classifications](output/pairwise_comparisons.csv), [discordant pairs and their constituent scores](output/discordant_criteria.csv), and [robustness results](output/robustness.csv)
- [Verified held-out means](output/verified_heldout_summary.csv), [weight and seed sensitivity ranges](output/verified_sensitivity_summary.csv), and [window sensitivity](output/verified_window_agreement.csv)
- [Main figure](output/recovered_figures/qq_fidelity_main.pdf), [criterion-level heatmap](output/recovered_figures/si_qq_criterion_concordance.pdf), [robustness figure](output/recovered_figures/si_qq_robustness.pdf), and [held-out mean comparisons](output/recovered_figures/si_qq_heldout_means.pdf)
- [LaTeX macros](output/qq_fidelity_macros.tex)

The benchmark tables were recovered from the saved ensemble means and checked against the executed analysis. The held-out and sensitivity summary files preserve the verified values at their reported precision. The archived vector figures were regenerated from those tables and summaries. Running the notebooks exports the full seed and fold records and renders the Seaborn PDF and PNG figures in `output/figures/`.
