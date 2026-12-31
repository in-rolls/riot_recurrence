# Is Ethnic Violence Self-Perpetuating?

[Van Noort and Goyal, Journal of Conflict Resolution](https://doi.org/10.1177/00220027251383563) · [Appendix](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-pdf-1-jcr-10.1177_00220027251383563.pdf) · [Exhibit ledger](reproduction/exhibits.csv)

**Independent R reproduction.** All eight coefficients and eight standard errors in Table 3 and Appendix Table A1 match to three decimal places. These two tables cover eight model columns. Other exhibits and the reported first-stage F statistics remain unverified here.

| Outcome and comparison | Published estimate (SE) | R estimate (SE) |
|---|---:|---:|
| Annual recurrence, Table 3 column 3 | −.094 (.201) | −.09377 (.20058) |
| Six-month recurrence, A1 column 3 | −.210 (.497) | −.20964 (.49651) |

**Original workflow blocked locally.** No Stata executable was available. The authors instruct users to change the input and output directories. No Stata commands were executed and no package failure is attributed to the authors. The R fits follow the regressions in the deposited do-file, including the half-year sums. Numerical agreement alone cannot establish that those variables measure what the notes describe.

## Findings

[PR 1](https://github.com/in-rolls/riot_recurrence_clean/pull/1) records the reproduction baseline. Each finding branch includes its own report, runnable check and results. Run the commands from the root of the corresponding branch.

Only high-confidence findings enter the ranking. The first two affect the central claim about recurrence. The next changes the meaning of a secondary estimate. The last two leave the main estimates unchanged. Points refer to percentage points.

| Rank | Finding and evidence | Consequence |
|---|---|---|
| 1 | [Recurrence precision](https://github.com/in-rolls/riot_recurrence_clean/issues/2) · [PR 3](https://github.com/in-rolls/riot_recurrence_clean/pull/3) · [Files](https://github.com/in-rolls/riot_recurrence_clean/tree/36d750df12e1205866f5a2013018f5c4a5eb5930/findings/f001_recurrence_precision) | The 95% Anderson–Rubin set includes both zero and +7.5 points. A meaningful increase remains possible. |
| 2 | [Consecutive festival calendars](https://github.com/in-rolls/riot_recurrence_clean/issues/4) · [PR 5](https://github.com/in-rolls/riot_recurrence_clean/pull/5) · [Files](https://github.com/in-rolls/riot_recurrence_clean/tree/0002ab300cfb5e4706083456df3e7250660321dc/findings/f002_festival_calendar) | Adding this year's festival moves the estimate from −9.38 to +8.37 points. The shift is upward in all 56 leave-one-year-out runs. Both full-sample estimates remain compatible with zero. |
| 3 | [Month counts](https://github.com/in-rolls/riot_recurrence_clean/issues/6) · [PR 7](https://github.com/in-rolls/riot_recurrence_clean/pull/7) · [Files](https://github.com/in-rolls/riot_recurrence_clean/tree/1dbb2a7c8db54acbd25dc48034d14e4cb1fc510d/findings/f003_month_counts) | A1 fits counts. Using the stated indicators changes the descriptive slope from .347 to .121 and its units. IV remains imprecise. |
| 4 | [Festival variation](https://github.com/in-rolls/riot_recurrence_clean/issues/8) · [PR 9](https://github.com/in-rolls/riot_recurrence_clean/pull/9) · [Files](https://github.com/in-rolls/riot_recurrence_clean/tree/9bfedb591133f7ef0c71d920f0f4180e47908c55/findings/f004_festival_variation) | Persistent district differences explain 1.52% of variance. The reported 12.4% divides standard deviations. Table 3 is unchanged. |
| 5 | [Two Aurangabads](https://github.com/in-rolls/riot_recurrence_clean/issues/10) · [PR 11](https://github.com/in-rolls/riot_recurrence_clean/pull/11) · [Files](https://github.com/in-rolls/riot_recurrence_clean/tree/8597c985a403a54458804cbe43936df690dca7a8/findings/f005_district_key) | Separating namesakes restores 113 half-years and moves count IV from −.210 to −.245. Annual district IDs already separate them. |

### Open question

[Issue 12](https://github.com/in-rolls/riot_recurrence_clean/issues/12) and [PR 13](https://github.com/in-rolls/riot_recurrence_clean/pull/13) · [Files](https://github.com/in-rolls/riot_recurrence_clean/tree/2b7e962c12f74efa0f1b11e60d1e041122499d49/findings/f006_riot_records) identify 43 district-years with different riot indicators. Substituting monthly values on exact matches moves annual IV from −9.38 to −6.88 points. Event mapping records are needed to assess which version is right.

## Reproduce

Run `./reproduction/run.sh` from the root with shasum, unzip, R and the packages below. The script verifies the [SAGE ZIP and five input hashes](reproduction/sources.sha256), extracts a disposable copy to `data/derived/sage_v1/` and runs both models. It stops on disagreement at published precision. The [annual](reproduction/results/comparison.csv) and [half-year](reproduction/results/halfyear.csv) results contain full precision.

Tested with R 4.6.0, haven 2.5.5, fixest 0.14.2 and data.table 1.18.4. The installed fixest emitted a build-version warning for R 4.6.1. No random draws enter the fits. The do-file uses uneven time intervals. The annual fits use 55 Driscoll–Kraay lags for the ordinary regressions and 54 nonzero Bartlett lags for IV. The corresponding half-year choices are 112 and 111. IV calculations omit finite-sample multipliers.

## Provenance

The root tag `upstream_v1` preserves the original SAGE supplementary archive. The [Dataverse record](https://doi.org/10.7910/DVN/MQORJE) is a second distribution channel. We have not established byte equivalence across channels. This is a private reorganization of the [earlier review](https://github.com/in-rolls/riot_recurrence). Its discussion remains available. No earlier comments or review decisions have been transferred.
