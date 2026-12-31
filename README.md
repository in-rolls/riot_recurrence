# Is Ethnic Violence Self-Perpetuating?

[Van Noort and Goyal, Journal of Conflict Resolution](https://doi.org/10.1177/00220027251383563) · [Appendix](https://journals.sagepub.com/doi/suppl/10.1177/00220027251383563/suppl_file/sj-pdf-1-jcr-10.1177_00220027251383563.pdf) · [Exhibit ledger](reproduction/exhibits.csv)

**Independent R reproduction.** All eight coefficients and eight standard errors in Table 3 and Appendix Table A1 match to three decimal places. These two tables cover eight model columns. Other exhibits and the reported first-stage F statistics remain unverified here.

| Outcome and comparison | Published estimate (SE) | R estimate (SE) |
|---|---:|---:|
| Annual recurrence, Table 3 column 3 | −.094 (.201) | −.09377 (.20058) |
| Six-month recurrence, A1 column 3 | −.210 (.497) | −.20964 (.49651) |

**Original workflow blocked locally.** No Stata executable was available. The authors instruct users to change the input and output directories. No Stata commands were executed and no package failure is attributed to the authors. The R fits follow the regressions in the deposited do-file, including the half-year sums. Numerical agreement alone cannot establish that those variables measure what the notes describe.

## Reproduce

Run `./reproduction/run.sh` from the root with shasum, unzip, R and the packages below. The script verifies the [SAGE ZIP and five input hashes](reproduction/sources.sha256), extracts a disposable copy to `data/derived/sage_v1/` and runs both models. It stops on disagreement at published precision. The [annual](reproduction/results/comparison.csv) and [half-year](reproduction/results/halfyear.csv) results contain full precision.

Tested with R 4.6.0, haven 2.5.5, fixest 0.14.2 and data.table 1.18.4. The installed fixest emitted a build-version warning for R 4.6.1. No random draws enter the fits. The do-file uses uneven time intervals. The annual fits use 55 Driscoll–Kraay lags for the ordinary regressions and 54 nonzero Bartlett lags for IV. The corresponding half-year choices are 112 and 111. IV calculations omit finite-sample multipliers.

## Provenance

The root tag `upstream_v1` preserves the original SAGE supplementary archive. The [Dataverse record](https://doi.org/10.7910/DVN/MQORJE) is a second distribution channel. We have not established byte equivalence across channels. This is a private reorganization of the [earlier review](https://github.com/in-rolls/riot_recurrence). Its discussion remains available. No earlier comments or review decisions have been transferred.

## Findings

The reproduction branch establishes the baseline. Each later PR tests a single finding against it. The organizational PR indexes the results.
