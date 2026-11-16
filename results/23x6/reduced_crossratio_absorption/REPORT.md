# Exact positive 23x6 six-cycle with largest cross-ratio 2^64

**Exact algebraic verification passes.** Absorbing the constant
row into the two-row orbit of the separately optimized24 witness
gives 23 distinct positive row directions and a valid original
BDRS six-cycle. Its largest cross-ratio is exactly
`2^64 = 18446744073709551616`. Full concrete Lean certification
of the new algebraic witness remains pending.

* Construction: constant-absorption corollary recorded
  **2026-11-16 03:14 UTC** after Agent4's observation and Agent2's
  independent audit; no numerical search is involved in this reduction.
* Exact verification start/stop:
  **2026-11-16 03:17:08.640552–03:17:08.881100 UTC**.
* Independent Agent2 full checker audit and both-source replay:
  **03:18:39.866–03:18:40.399 UTC**, all checks pass.
* Shape/period: **23x6**, least matrix tail period **6**.
* Parameters: [witness.json](witness.json) gives the exact rational
  `t_star`, new masses, positive probability marginals, q and original
  start. The two new seed entries are `1±sqrt(t_star)` with
  `0<t_star<(127/129)^2<1`.
* Arithmetic: Python **3.14.8**, unbounded exact rational quadratic
  field; no floating point or interval precision. Solver: none;
  zero solver variables/assertions; one explicit square-root parameter.
* Verification: all six phase gradient equations, eight original
  updates, exact return `X^7=X^1`, `v^6=alpha^6*v^0`, six distinct
  phases and all 253 nonproportional row pairs pass.
* Exact cross-ratio proof: the new rows are positive combinations
  of the old two-row orbit, so every new column ratio lies in the
  old range. Unchanged rows 11/13 and columns 4/0 attain `2^64`.
  The unchanged positive original column factor cancels from ratios.

The [concrete proof](../../../proofs/23x6/reduced_crossratio_absorption/PROOF.md)
uses the [full original-algorithm derivation](../../../proofs/23x6/constant_absorption/PROOF.md)
and the [general absorption identity](../../../proofs/6columns/short_orbit_merging/PROOF.md).
The [exact check summary](exact_check.json) pins the source and
checker hashes. Reproduce with:

```sh
python code/23x6/constant_absorption/check.py --source optimized
```

The source is the optimized rational24 witness, SHA256
`9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211`.
Its weights and exponents are kept separate from the original
[23-row reduction](../constant_absorption/REPORT.md), whose maximum
is `2^68`. The new exact entries may be irrational. Row marginals
are positive and nonuniform; column marginals are uniform. Row
minimality, 18-row existence, attraction and inherited robustness
are not asserted. The reduction preserves the same six-column
rotation mechanism and prescribed directions.

A separate [18-row interval construction](../../18x6/seed_parameter_six_cycle/REPORT.md)
now improves the analytic/interval row bound further, while this
explicit algebraic construction retains the exact `2^64` bound.
