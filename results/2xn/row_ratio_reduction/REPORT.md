# Two-row scalar recurrence and polynomial orbit queries

- Agents: independently derived by Agents 2 and 4; writeup by Agent 2.
- Started: **2026-11-16 00:57:00 UTC**.
- Recorded: **2026-11-16 01:07:43 UTC**.
- Formal verification refreshed: **2026-11-16 02:53 UTC**.
- Shape: positive \(2\times n\), all finite \(n\ge1\).
- Parameter region: all positive matrices, positive equal-total
  marginals, and positive initializations.
- Period: arbitrary; polynomial reduction provided for each finite \(p\).
- Verification engine: Lean 4.35.0. Solver variables/assertions are
  not applicable to these exact universal theorems. The original generic
  \(2\times3\), period-four encoding had nine variables after the stated
  normalizations; period four is now universally excluded by a separate
  fully certified two-row theorem.
- Precision: exact real arithmetic; no numerical experiment.
- Verification: **complete Lean necessity and exact solver interface**:
  every positive original start, arbitrary positive projective phase
  gauges, exact scalar profile/recurrence, linear column-mass equations,
  denominator-cleared polynomial equivalence, and the generic coefficient
  separator rule. Canonical source replay passed **02:27:58 UTC**;
  independent semantic audit by Agent 2 passed **02:33:58 UTC**, and root's
  independent full replay passed. Only `propext`, `Classical.choice`, and
  `Quot.sound` occur.
- Converse/initialization: separately and **fully Lean-certified** in
  [scalar cycle realization](../scalar_cycle_realization/LEAN_AUDIT.md),
  canonical source replay **02:44:46 UTC**, Agent 2 semantic audit
  **02:45:04 UTC**. This constructs positive original inputs and multipliers,
  equal-total marginals and actual matrix nonconvergence from a hypothetical
  nonconstant positive scalar cycle. It is not a theorem inside the original
  four reduction/interface modules, and asserts no scalar cycle exists.
- Global convergence/SAT status: **unresolved** for general two-row matrices.

[The full proof](../../../proofs/2xn/row_ratio_reduction/PROOF.md)
derives a scalar second-order rational recurrence for cumulative row
ratios. It is increasing in the current state, decreasing in the
previous state, and maps the entire positive quadrant into a fixed
positive compact interval. It also gives exact denominator-cleared
periodic orbit equations and proves that a positive nonconstant
scalar cycle would be a genuine reachable BDRS counterexample.

The [semantic verification](../../../proofs/2xn/row_ratio_reduction/VERIFICATION.md),
[Lean audit](LEAN_AUDIT.md) and [frozen source manifest](source_fingerprints.json)
give the exact four-module necessity/interface scope. The current-state
monotonicity and compact-range statements in the analytic proof are not
asserted to be covered by those four modules; the previous-state and
diagonal properties used in the separate no-period-four/five theorems
are fully certified there. The converse has its own
[proof and verification](../../../proofs/2xn/scalar_cycle_realization/VERIFICATION.md).

Reproduce with `bash code/2xn/row_ratio_reduction/check_lean.sh` and,
for the separate converse, `bash code/2xn/scalar_cycle_realization/check_lean.sh`.

The recurrence differs from the two-column inertial recurrence.
This report closes a potential logical gap: transposing the matrix
does not by itself extend the two-column convergence proof to every
two-row matrix. No such convergence claim is made here.

The fully certified [period-four](../no_period_four/LEAN_AUDIT.md) and
[period-five](../no_period_five/LEAN_AUDIT.md) exclusions are stronger separate
results. General two-row convergence, higher-period exclusion and
nonperiodic failure remain unresolved.
