"""Recalculate contrasts and covariance bounds from published Table 3."""

import csv
from math import isclose
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def contrast_bounds(delta, se_a, se_b):
    """SE(a-b) lies between the difference and sum of marginal SEs."""
    low, high = abs(se_a - se_b), se_a + se_b
    return low, high, abs(delta) / low


def main():
    with (ROOT.parents[1] / "reproduction" / "table3.csv").open() as stream:
        rows = list(csv.DictReader(stream))
    values = {}
    for row in rows:
        values[row["quantity"]] = float(row["coefficient"]), float(row["se"])
    ols, s_ols = values["association"]
    fs, s_fs = values["first_stage"]
    iv, s_iv = values["recurrence"]
    rf, s_rf = values["reduced_form"]
    # The benchmark is held fixed in the moment check. The separate
    # coefficient contrast allows for uncertainty in the OLS estimate.
    b = 0.075
    results = []
    for label, (estimate, se) in values.items():
        results.extend(
            [
                (label + "_lower95_pp", 100 * (estimate - 1.96 * se)),
                (label + "_upper95_pp", 100 * (estimate + 1.96 * se)),
            ]
        )
    results.extend(
        [
            ("implied_reduced_form_pp", 100 * b * fs),
            ("implied_reduced_form_in_se", b * fs / s_rf),
        ]
    )
    for name, delta, s1, s2 in [
        ("iv_minus_ols", iv - ols, s_iv, s_ols),
        ("moment", rf - b * fs, s_rf, b * s_fs),
    ]:
        low, high, max_z = contrast_bounds(delta, s1, s2)
        results.extend(
            [
                (name + "_pp", 100 * delta),
                (name + "_min_se_pp", 100 * low),
                (name + "_max_se_pp", 100 * high),
                (name + "_max_abs_z", max_z),
            ]
        )
    # Allow half a unit in the last printed decimal in the adverse direction.
    r = 0.0005
    worst_gap = (abs(iv - ols) + 2 * r) / (s_iv - s_ols - 2 * r)
    min_se = s_rf - r - b * (s_fs + r)
    worst_moment = (abs(rf - b * fs) + r * (1 + b)) / min_se
    results.extend(
        [
            ("iv_minus_ols_rounding_max_abs_z", worst_gap),
            ("moment_rounding_max_abs_z", worst_moment),
        ]
    )
    assert len(rows) == len(values) == 4
    assert isclose(dict(results)["recurrence_lower95_pp"], -48.796)
    assert isclose(dict(results)["reduced_form_upper95_pp"], 0.488)
    assert worst_gap < 1.96 and worst_moment < 1.96
    with (ROOT / "results" / "checks.csv").open("w", newline="") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(["quantity", "value"])
        writer.writerows((name, f"{value:.7f}") for name, value in results)


if __name__ == "__main__":
    main()
