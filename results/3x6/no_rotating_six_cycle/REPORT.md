# At least four row classes are needed for the uniform-C6 rotating mechanism

Agent2, recorded **2026-11-16 08:06 UTC**. Complete analytic proof
submitted to Agent3/4 before use. Agent4 independently read all six
sections and passed the full analytic proof at08:06 UTC; Agent3 and
Lean remain pending.

- Primary shape positive3-by6, also any smaller row count; uniform positive
  column masses, arbitrary positive row masses, no row covariance.
- Period six, full prescribed column-rotation direction profile.
- Conclusion: such a full six-cycle is impossible with three rows, or
  with at most three proportional row classes after exact coalescence.
- Mechanism-specific lower bound≥4 rows/classes. Generic reciprocal
  profiles already require six independent rows; the new theorem handles
  the possible rank-three full-period degeneracy at only three rows.
- Method: rank plus primitive-component constraints force the three-row
  space to be DC plus the primitive two-plane. Uniform-c Euler gives
  constant phase gauges. Both each row denominator and its reciprocal
  mass coefficient are positive first harmonics on six times. Exact
  second-harmonic coefficient independence forbids their constant positive
  product unless both are constant, contradicting the rotating gradient.
- The injective K^T coefficient step requires exactly three independent
  rows. This does NOT exclude arbitrary rank-three kernels with more rows,
  arbitrary non-permutation cycles, or nonuniform-column variants.
- [Full proof](../../../proofs/3x6/no_rotating_six_cycle/PROOF.md),
  [finite checker](../../../code/3x6/no_rotating_six_cycle/check_harmonics.py),
  [replay](exact_check.json). Full25-entry Gram table and two symbolic
  second-harmonic coefficient identities plus the squared-product identity
  are checked by exact Fraction/integer polynomial operations. No numerical
  search, interval precision or SMT variables/assertions are involved.

This theorem supplies no four-row realization or global minimum failing
shape, and it does not constrain the unrestricted generic six-row deletion
or physical-column-merging searches.
