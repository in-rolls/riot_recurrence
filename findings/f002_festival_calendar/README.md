## Published evidence

[Table 3 discussion, SAGE browser print p. 18 of 49](https://journals.sagepub.com/doi/pdf/10.1177/00220027251383563#page=14)

> it is arguably unlikely that Hindu festivals on Fridays (as opposed to any other day of the week) are associated with future riots through other channels.

The paper uses last year's Friday festival to isolate changes in last year's riot risk. The same mechanism suggests a reason to check this year's festival calendar, since it could affect this year's riot risk directly.

## What the check shows

Across the same 18,984 district-years, a major Friday festival occurs this year in **4,465/10,063 (44.4%)** observations with a Friday festival last year, versus **5,259/8,921 (59.0%)** without one. The difference is −21.77 percentage points after the paper's district and period controls. Districts often share calendars. These counts describe exposure, not independent draws.

| District controls plus | Prior festival → prior riot | Prior festival → current riot | IV recurrence (SE) | Test of zero, 54 / 5 lags |
|---|---:|---:|---:|---:|
| Published periods | +1.295 | −0.121 | −9.38 (20.06) | .663 / .822 |
| Periods and current festival | +1.445 | +0.121 | +8.37 (18.37) | .633 / .821 |
| Individual years | +1.093 | +0.286 | +26.18 (22.51) | .285 / .664 |
| Individual years and current festival | +1.014 | +0.486 | +47.98 (24.12) | .089 / .460 |

Effects are in percentage points. Adding the current festival to both stages moves the period estimate by **+17.74 points**. With both festivals included, this year's festival predicts +1.113 points of current riot risk. The unadjusted reduced form follows exactly from the fitted slopes, up to rounding.

`+0.121 + (−0.2177 × 1.113) = −0.121 percentage points`

This calculation describes how omitting a correlated variable changes the slope. The calendar association alone does not prove a causal path. The current festival date is predetermined, but its measured association with riots may reflect other influences. The authors already acknowledge that individual year controls remove much shared festival variation. Those rows change the comparison to districts within the same year.

Dropping one outcome year at a time, keeping the original lags intact, the period-model shift ranges from +13.8 to +22.5 points. It crosses from negative to positive in 48 of 56 runs. These overlapping samples measure influence. They are not 56 independent tests.

## What survives

Neither period specification distinguishes recurrence from zero. The estimates are sensitive to calendar controls, and the large positive annual estimate is particularly sensitive to inference. The last column uses the [Anderson–Rubin test of zero](https://github.com/in-rolls/riot_recurrence_clean/pull/3), equivalent here to testing the prior festival slope for current riots. No row rejects zero at 5% with either lag choice. Treat these specifications as exploratory.

## Implications

The annual IV estimate changes sign with this control. Neither estimate establishes the direction of recurrence.

## Reproduce

Run `./reproduction/run.sh` from the root first. This verifies and restores the original deposit. Use the same working directory for all commands.

Run `Rscript --vanilla findings/f002_festival_calendar/check.R` with haven and fixest after restoring the [SAGE files](../../reproduction/sources.sha256). [Script](check.R) and [58 rows](results/calendar.csv). The script checks both omitted-variable identities and compares direct IV fits with ratios of slopes. IV standard errors use 54 nonzero Bartlett lags without small-sample multipliers. The tests use a normal reference with only 56 years. No source files were changed.

[Original review and discussion](https://github.com/in-rolls/riot_recurrence/pull/8) · [Reproduction baseline](../../README.md)
