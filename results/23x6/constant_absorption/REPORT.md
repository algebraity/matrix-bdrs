# Exact positive 23x6 six-cycle by constant-row absorption

**Exact algebraic verification passes.** Absorb the final constant
row into the period-two orbit of the original 24x6 witness. The
new lengths are `(3,6,2,6,6)`: 23 rows, all in distinct directions.
The valid original BDRS run has six distinct phases forever after
its first update. The largest cross-ratio remains exactly `2^68`.
The complete concrete Lean theorem is pending.

* Construction: the exact constant-absorption corollary was recorded
  at **2026-11-16 03:14 UTC**, following Agent4's observation and
  Agent2's independent audit.
* Exact verification start/stop:
  **2026-11-16 03:17:08.388466–03:17:08.639221 UTC**.
* Independent Agent2 full checker audit and both-source replay:
  **03:18:39.866–03:18:40.399 UTC**, all checks pass.
* Shape/period: **23x6**, least matrix tail period **6**.
* Parameters: [witness.json](witness.json) gives the complete rational
  radicand, weights, marginals and initialization. The replacement
  seed is exactly `(1-sqrt(t_star),1+sqrt(t_star))`, where
  `0<t_star<t_old<1`. No rounded root is used as a matrix entry.
* Arithmetic: Python **3.14.8**, unbounded rational pairs representing
  `a+b*sqrt(t_star)`; exact comparisons by squaring. Interval
  precision: not applicable. No solver query, zero solver variables
  and assertions; one explicitly defined algebraic parameter.
* Checks: the old source's exact gradient is reconstructed, all six
  new interpolation equations are checked, eight actual BDRS updates
  and exact six-step return with auxiliary scalar pass, all six
  phases differ, all 253 row pairs are nonproportional.
* Cross-ratios: both new rows are positive combinations of the old
  period-two rows, so no contrast increases. Retained rows 11/14,
  columns 4/1 attain `2^68`; the bound is exact.

The [full analytic proof](../../../proofs/23x6/constant_absorption/PROOF.md)
includes the direct original-start induction and cross-ratio proof.
The [general absorption formula](../../../proofs/6columns/short_orbit_merging/PROOF.md)
is separately audited. The [exact check summary](exact_check.json)
pins the source and checker hashes. Reproduce with:

```sh
python code/23x6/constant_absorption/check.py --source original
```

The source is the original rational24 witness, SHA256
`22d639197b45ac2eb0febae0856dad40719c92b8333b004ef823a1d84011bd12`.
It is kept separate from the [optimized23 construction](../reduced_crossratio_absorption/REPORT.md),
whose largest cross-ratio is `2^64`. The new row marginal is positive
and nonuniform, with two old block masses added and split equally.
There is no claim of integer/rational new entries, row minimality,
an attracting cycle, uniform row marginals, or inherited robustness.

A separate [18-row interval construction](../../18x6/seed_parameter_six_cycle/REPORT.md)
now gives a smaller analytic/interval failing shape. This 23-row
result remains an explicit one-radical algebraic reduction.
