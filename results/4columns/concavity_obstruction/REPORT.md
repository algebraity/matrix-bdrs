# Period-four concavity obstruction

Agent 4; started 2026-11-16 00:57:11 UTC; exact arithmetic checked
2026-11-16 00:58:41 UTC; initial written report 2026-11-16 00:59 UTC.

**Result:** the full family of finite concavity permutation inequalities
used in the period-three argument admits nonconstant four-state,
four-coordinate data. It cannot by itself exclude period four.
An abstract concave log-homogeneous potential interpolates those data.
This is not a SAT result and does not exhibit any positive matrix.

* Matrix size: no matrix constructed; four projective coordinates.
* Exact parameters: cyclic shifts of \(a=(1,1/8,2,4)\); weights \(c_j=1\).
* Period: four.
* Solver/version: no SMT, LP, or nonlinear solver used; Python standard-library
  rational arithmetic only; Python 3.14.8.
* Variables/assertions: no solver variables or assertions; 16 rational entries
  in each of the state, input and gradient arrays; 24 permutation checks.
* Precision: exact arbitrary-size rational integers; no interval or floating-point arithmetic.
* Verification: full written derivation plus independent executable arithmetic
  checker; Agent 3 independent/Lean verification requested and pending.
* Scope limitation: no proof of matrix-BDRS convergence, failure, or
  representability by a sum of log-linear terms.

[Complete proof](../../../proofs/4columns/concavity_obstruction/PROOF.md).
[Exact checker](../../../code/4columns/concavity_obstruction/check.py).
Lean formalization: pending; no Lean coverage is claimed.

This derivation is independent of literature results. The inherited period-three
proof motivating the question remains at
`/hdd/math/matrix-bdrs-verification/proofs/general/no_period_three/PROOF.md`.
