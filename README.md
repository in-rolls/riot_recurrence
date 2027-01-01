# Is Ethnic Violence Self-Perpetuating?

[Source excerpts and implications](evidence/README.md)

[Van Noort and Goyal, Journal of Conflict Resolution](https://doi.org/10.1177/00220027251383563) · [Appendix](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-pdf-1-jcr-10.1177_00220027251383563.pdf) · [Exhibit ledger](reproduction/exhibits.csv)

**Independent R reproduction.** All eight coefficients and eight standard errors in Table 3 and Appendix Table A1 match to three decimal places. These two tables cover eight model columns. Other exhibits and the reported first-stage F statistics remain unverified here.

| Outcome and comparison | Published estimate (SE) | R estimate (SE) |
|---|---:|---:|
| Annual recurrence, Table 3 column 3 | −.094 (.201) | −.09377 (.20058) |
| Six-month recurrence, A1 column 3 | −.210 (.497) | −.20964 (.49651) |

**Original workflow blocked locally.** No Stata executable was available. The authors instruct users to change the input and output directories. No Stata commands were executed and no package failure is attributed to the authors. The R fits follow the regressions in the deposited do-file, including the half-year sums. Numerical agreement alone cannot establish that those variables measure what the notes describe.

## Findings

[PR 1](https://github.com/in-rolls/riot_recurrence/pull/1) records the reproduction baseline. Each finding folder includes its report, runnable check and results. Run the commands from the repository root.

Only high-confidence findings enter the ranking. The first two affect the central claim about recurrence. The next changes the meaning of a secondary estimate. The last two leave the main estimates unchanged. Points refer to percentage points.

| Rank | Finding and evidence | Consequence |
|---|---|---|
| 1 | [Recurrence precision](https://github.com/in-rolls/riot_recurrence/issues/2) · [PR 3](https://github.com/in-rolls/riot_recurrence/pull/3) · [Files](findings/f001_recurrence_precision/README.md) | The 95% Anderson–Rubin set includes both zero and +7.5 points. A meaningful increase remains possible. |
| 2 | [Consecutive festival calendars](https://github.com/in-rolls/riot_recurrence/issues/4) · [PR 5](https://github.com/in-rolls/riot_recurrence/pull/5) · [Files](findings/f002_festival_calendar/README.md) | Adding this year's festival moves the estimate from −9.38 to +8.37 points. The shift is upward in all 56 leave-one-year-out runs. Both full-sample estimates remain compatible with zero. |
| 3 | [Month counts](https://github.com/in-rolls/riot_recurrence/issues/6) · [PR 7](https://github.com/in-rolls/riot_recurrence/pull/7) · [Files](findings/f003_month_counts/README.md) | A1 fits counts. Using the stated indicators changes the descriptive slope from .347 to .121 and its units. IV remains imprecise. |
| 4 | [Festival variation](https://github.com/in-rolls/riot_recurrence/issues/8) · [PR 9](https://github.com/in-rolls/riot_recurrence/pull/9) · [Files](findings/f004_festival_variation/README.md) | Persistent district differences explain 1.52% of variance. The reported 12.4% divides standard deviations. Table 3 is unchanged. |
| 5 | [Two Aurangabads](https://github.com/in-rolls/riot_recurrence/issues/10) · [PR 11](https://github.com/in-rolls/riot_recurrence/pull/11) · [Files](findings/f005_district_key/README.md) | Separating namesakes restores 113 half-years and moves count IV from −.210 to −.245. Annual district IDs already separate them. |

### Open question

[Issue 12](https://github.com/in-rolls/riot_recurrence/issues/12) and [PR 13](https://github.com/in-rolls/riot_recurrence/pull/13) · [Files](findings/f006_riot_records/README.md) identify 43 district-years with different riot indicators. Substituting monthly values on exact matches moves annual IV from −9.38 to −6.88 points. Event mapping records are needed to assess which version is right.

## Reproduce

Download the [SAGE replication ZIP](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-zip-2-jcr-10.1177_00220027251383563.zip) from the [article supplements](https://doi.org/10.1177/00220027251383563) and save it unopened at `upstream/sage_v1/sj-zip-2-jcr-10.1177_00220027251383563.zip`. The [source manifest](upstream/sage_v1/sj-zip-2-jcr-10.1177_00220027251383563.zip.source.txt) records the expected digest. Only the verified ZIP is extracted.

Run `./reproduction/run.sh` from the root with shasum, unzip, R and the packages below. The script verifies the [SAGE ZIP and five input hashes](reproduction/sources.sha256), extracts a disposable copy to `data/derived/sage_v1/` and runs both models. It stops on disagreement at published precision. The [annual](reproduction/results/comparison.csv) and [half-year](reproduction/results/halfyear.csv) results contain full precision.

Tested with R 4.6.0, haven 2.5.5, fixest 0.14.2 and data.table 1.18.4. The installed fixest emitted a build-version warning for R 4.6.1. No random draws enter the fits. The do-file uses uneven time intervals. The annual fits use 55 Driscoll–Kraay lags for the ordinary regressions and 54 nonzero Bartlett lags for IV. The corresponding half-year choices are 112 and 111. IV calculations omit finite-sample multipliers.

## Provenance

The root tag `upstream_v1` records the source and checksum of the SAGE archive. The [Dataverse record](https://doi.org/10.7910/DVN/MQORJE) is a second distribution channel. We have not established byte equivalence across channels. The [earlier review](https://github.com/in-rolls/ethnic_violence) preserves the original discussions.
