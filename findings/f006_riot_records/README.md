## Published evidence

[Table 3 note, column 1](https://journals.sagepub.com/doi/pdf/10.1177/00220027251383563#page=14) defines the annual outcome using

> at least one Hindu-Muslim riot in the current year

[Appendix A, Table A1](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-pdf-1-jcr-10.1177_00220027251383563.pdf#page=3) uses a separate monthly file. We can check the annual outcome directly by asking whether at least one month has a riot.

## What the check shows

Exactly 326 of 339 districts match on state and district name for every year from 1950 through 2006. In all 18,582 matched district-years the annual festival indicator agrees with the monthly maximum. **Riot occurrence disagrees in 43 district-years**. In 33 the annual file alone records a riot, and in 10 only the monthly file does. Another 13 agree on occurrence but differ in riot counts.

| State and district | Year | Annual riot count | Sum of monthly counts |
|---|---:|---:|---:|
| Maharashtra, Thana | 1980 | 2 | 0 |
| Maharashtra, Kolaba | 1980 | 0 | 2 |
| Andhra Pradesh, Nalgonda | 1992 | 1 | 0 |
| Assam, Goalpara | 1992 | 0 | 1 |

Thana and Kolaba show corresponding differences in 1973, 1980, 1982, 1987 and 1988. A district allocation difference is plausible. The files alone do not establish that these are identical events or which location is right.

## Table 3 sensitivity

Replace annual riot status on exact matches and rebuild the lag within each district. All slopes below are in percentage points.

| Data | Rows after lagging | OLS | First stage | Reduced form | IV |
|---|---:|---:|---:|---:|---:|
| Annual | 18,984 | 7.49 | 1.295 | −0.121 | −9.38 |
| Replace exact matches, retain other annual rows | 18,984 | 7.62 | 1.357 | −0.093 | −6.88 |
| Matched districts, annual | 18,256 | 7.56 | 1.224 | −0.048 | −3.93 |
| Same districts, monthly aggregated to years | 18,256 | 7.69 | 1.289 | −0.019 | −1.49 |

The full-panel shift is about 2.5 points compared with a published IV standard error of 20.1 points. The direction survives. The 13 unmatched names remain unresolved. Reconstructing event assignments requires the event-to-district crosswalk, boundary rules and code used to build both files. The supplied do-file starts from prepared panels.

## Implications

The 43 occurrence discrepancies shift the annual estimate by 2.5 points under substitution. Event assignments remain unresolved.

## Reproduce

Run `./reproduction/run.sh` from the root first. This verifies and restores the original deposit. Use the same working directory for all commands.

Run `Rscript --vanilla findings/f006_riot_records/check.R` with haven, data.table and fixest on the [SAGE inputs](../../reproduction/sources.sha256). [Script](check.R) and [all 56 flagged district-years](results/reconcile.csv). Exact matching includes the state to distinguish the two Aurangabads. The script checks unique keys, complete years, festival agreement and the IV ratio identity.

[Original review and discussion](https://github.com/in-rolls/ethnic_violence/pull/14) · [Reproduction baseline](../../README.md)
