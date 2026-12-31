# What share of the festival variation is cross-sectional?

> 12.4 percent of the variance comes from the cross-sectional dimension

[Footnote 11](https://journals.sagepub.com/doi/10.1177/00220027251383563) reports 12.4% cross-sectional variation and 87.6% over time. In the SAGE ZIP, the opening block of Final ethnic riots do-file.do runs xtsum and then `display .0617785/.499581`. Both inputs are standard deviations, the first across district means and the second across observations. Their ratio reproduces 12.4%.

## Implications

Persistent district differences explain 1.52% of total variance. The Table 3 coefficients are unaffected.

## Reproduce

Run `./reproduction/run.sh` from the root first. This verifies and restores the original deposit. Use the same working directory for all commands.

Run `Rscript --vanilla findings/f004_festival_variation/check.R` with haven after restoring the files in the README. [Results](results/variance.csv) use all 19,323 district-years, as in the original block. The script compares sums of squared deviations with the R-squared from two separate regressions.

* Following the code, assign every observation its district average. These persistent differences explain **1.52%** of total squared deviations. The remaining 98.48% occurs within districts over time. Direct sums account for the different sample degrees of freedom in the two standard deviations.
* Following the footnote's example, compare districts in the same year. Differences within years account for **42.50%** of total squared deviations. Common year differences account for 57.50%.

These are different partitions. A festival that occurs in different districts each year can generate substantial differences within a year even if district averages are similar. Neither partition gives 12.4%. This changes a descriptive statistic. It leaves the instrument and the fitted Table 3 coefficients unchanged.

[Original review and discussion](https://github.com/in-rolls/ethnic_violence/pull/4) · [Reproduction baseline](../../README.md)
