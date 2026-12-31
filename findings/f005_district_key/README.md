## Published evidence

[Appendix p. 2, Table A1, PDF page 3](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-pdf-1-jcr-10.1177_00220027251383563.pdf#page=3)

> Districts

All four columns report 338 districts and 38,194 observations. The annual file identifies two districts named Aurangabad, Bihar (54) and Maharashtra (173). Both appear in the monthly file.

## How the records combine

Line 531 uses `egen id = group(dist)`. In the monthly file the only variable starting with `dist` is `district`, a name. Under Stata variable abbreviation the command groups by name. Line 537 then sums both states into one record for every half-year. Using names alone reproduces all four estimates in [the independent fits](https://github.com/in-rolls/riot_recurrence_clean/pull/7).

| January–June 1951 | Monthly rows | Riot months | Friday festival months |
|---|---:|---:|---:|
| Bihar, Aurangabad | 6 | 0 | 1 |
| Maharashtra, Aurangabad | 6 | 1 | 0 |
| Name alone | 12 | 1 | 1 |

The combined record places a festival and a riot in the same district and half-year even though they occurred in different states. In July–December 1953 the combined record counts four festival months, two from each district.

Use `egen id = group(state district)` and verify six rows per district and half-year before collapsing. This restores 339 × 113 = 38,307 observations after lagging. Changing only the key moves the count-based IV estimate from −.210 (SE .497) to −.245 (.547). Also using the intended binary indicators gives +.006 (.549). All three estimates are imprecise. The annual file already distinguishes these districts.

## Implications

The corrected key restores 113 half-years. The annual models already separate these districts.

## Reproduce

Run `./reproduction/run.sh` from the root first. This verifies and restores the original deposit. Use the same working directory for all commands.

Run `Rscript --vanilla findings/f005_district_key/check.R` with haven and data.table on the [SAGE inputs](../../reproduction/sources.sha256). [Script](check.R) and [paired records](results/namesake.csv) cover all 114 half-years. Pooled columns repeat on both state rows for comparison. Annual IDs are joined only for this exact name, with state included.

[Original review and discussion](https://github.com/in-rolls/riot_recurrence/pull/12) · [Reproduction baseline](../../README.md)
