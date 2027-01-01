## Published evidence

[Table 3, columns 2–4 and discussion, pp. 1082–84](https://journals.sagepub.com/doi/pdf/10.1177/00220027251383563#page=14)

> allowing us to rule out positive effects larger than 0.5 percentage points at the 95% confidence level.

The authors explicitly apply this bound to the reduced form, the difference in next-year riot risk associated with a Friday festival. It is reasonable on that scale. Their IV estimate for the effect of a prior riot is −9.4 percentage points (SE 20.1). Its conventional 95% interval is −48.8 to +30.0 points.

## What the check shows

On all 18,984 observations, the festival shifts prior riot risk by 1.295 points. A 7.5-point recurrence effect would translate to only 0.097 points on the festival scale. The observed festival estimate is −0.121 points.

At Bartlett bandwidth 55 (54 nonzero lags), the **95% Anderson–Rubin confidence set spans −42.1 to +53.4 points**. Neither zero (p = .663) nor +7.5 points (p = .459) is rejected. The latter is a fixed benchmark, not a test of equality between two estimated coefficients. Both conclusions survive all nine lag choices checked. At five lags the set extends from −90.0 to +129.0 points before imposing any probability limits.

For each proposed effect, subtract that effect times prior riot status from current riot status. Test whether the prior festival still predicts the remainder after district and period controls. This incorporates uncertainty in both slopes and their covariance. The [Anderson–Rubin inversion](https://www.stata.com/stata-news/news39-3/weak-instruments-wacky-confidence-intervals/) addresses weak first stages. It still requires valid instruments and an appropriate reference distribution.

## Implications

Both zero and a 7.5-point increase remain compatible with the annual results.

## Reproduce

Run `./reproduction/run.sh` from the root first. This verifies and restores the original deposit. Use the same working directory for all commands.

Run `Rscript --vanilla findings/f001_recurrence_precision/check.R` with haven and fixest on the [SAGE inputs](../../reproduction/sources.sha256). [Script](check.R) and [results in probability units](results/confidence.csv). The script solves a quadratic and independently refits at both endpoints. It uses the IV column's Driscoll–Kraay convention without small-sample multipliers for every test. Its first-stage squared t is 15.57 at 54 lags, distinct from the reported Kleibergen–Paap F of 15.0. This is an independent R sensitivity analysis. With 56 years and a long bandwidth, nominal coverage is approximate.

Additional checks from the original review use `python3 findings/f001_recurrence_precision/bounds.py` for [rounded-input bounds](results/checks.csv) and `Rscript --vanilla findings/f001_recurrence_precision/lag_checks.R` for [lag comparisons](results/panel.csv) and [benchmark tests](results/benchmarks.csv). The latter uses fixest defaults for the sensitivity grid. The inversion above consistently uses the IV adjustment.

[Original review and discussion](https://github.com/in-rolls/ethnic_violence/pull/6) · [Reproduction baseline](../../README.md)

[Source excerpts and implications](../../evidence/README.md)
