## Published evidence

[Appendix p. 2, Table A1, PDF page 3](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-pdf-1-jcr-10.1177_00220027251383563.pdf#page=3) describes the outcome as

> a dichotomous variable that takes the value 1 if a district has experienced at least one Hindu-Muslim riot

The note carries over annual wording. The heading and Appendix A specify six months. Neither a yearly nor a half-year binary indicator can exceed one.

## What the check shows

In the deposited do-file, line 537 sums monthly indicators. Lines 539–543 create binary versions `riot2` and `fridayfestival2`. Lines 588, 592 and 596 use the original sums `riot` and `fridayfestival`. The fitted outcome exceeds one in 173 observations and reaches six. The lagged festival count exceeds one in 1,420 observations and reaches four.

Holding the published 338 groups and 38,194 rows fixed, the count specification reproduces all four coefficients and standard errors to three decimals. Switching only to the two indicators yields the following.

| Column | Published and reproduced (SE) | Binary (SE) |
|---|---:|---:|
| OLS | .347 (.068) | .121 (.026) |
| First stage | .005 (.002) | .0045 (.0016) |
| IV | −.210 (.497) | −.029 (.485) |
| Reduced form | −.001 (.003) | −.00013 (.00218) |

The .347 slope measures additional riot months per additional prior riot month. The binary comparison gives a 12.1 percentage point higher probability of any riot after a half-year with one or more riot months. It is descriptive. Both IV estimates remain too imprecise to distinguish the effect from zero. This error concerns Appendix A, leaving the annual Table 3 calculation intact.

## Implications

The descriptive slope changes from .347 to .121 and changes units. Both IV estimates remain imprecise.

## Reproduce

Run `./reproduction/run.sh` from the root first. This verifies and restores the original deposit. Use the same working directory for all commands.

Run `Rscript --vanilla findings/f003_month_counts/check.R` using haven, data.table and fixest on the [SAGE inputs](../../reproduction/sources.sha256). [Script](check.R) and [four specifications](results/halfyear.csv). Rows 1–8 isolate the variable change. Rows 9–16 also distinguish districts using state and name. The R fits use the do-file's period boundaries and Driscoll–Kraay lags (112 for OLS and reduced form, 111 nonzero lags for IV bandwidth 112).

[Original review and discussion](https://github.com/in-rolls/riot_recurrence/pull/10) · [Reproduction baseline](../../README.md)
