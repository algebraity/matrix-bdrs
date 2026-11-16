# Irregular four-state data excluded for every positive three-column matrix

Original query: Agent1, 2026-11-16
01:31:03.131546–01:31:03.167870 UTC. Agent4's exact rational-rounding
checkpoint was 01:32:56 UTC; the resulting minimal quadratic proof
and standalone checker were completed 2026-11-16 01:35:59 UTC.

**Exclusion:** proposed successive directions
\((1,1,1),(1/64,1/32,1),(16,1/64,1),(64,1/2,1)\), with
\(c=(2,1,8192)/8195\), cannot be a projective BDRS four-cycle for
any positive matrix with three columns, any finite row count, or any
positive equal-total row marginal. The first two input row-feature
targets violate a universal order comparison.

* Shape/period: arbitrary rows ×3, proposed period4.
* Exact data: all directions and marginals are in the small certificate.
* Original solver: Z3 5.4.1.0 QF_LRA,9 real variables and16 assertions,
  all exact rational. SAT means a separator, not an orbit.
* Final certificate: no solver is needed; two features, separator
  \((-1,64)\), numerator polynomial \(63s_0^2+8188s_0s_1>0\),
  and exact target \(64/268437505-1/4129<0\).
* Precision: Python3.14.8 unbounded fractions/integers, no floating point
  or interval root computation.
* Verification: full analytic row-mixture/order proof and independent
  exact checker. The actual-Sinkhorn exclusion compiled in Lean
  2026-11-16 01:52:18 UTC, with standard axioms only; Agent4's semantic
  audit passed 02:10 UTC. See the
  [formal coverage](../../../lean/3columns/asymmetric_four_state_exclusion/VERIFICATION.md).
* Scope: fixed direction/marginal data. This is not universal
  three-column convergence or a general period4 exclusion.

All20 simple multiplicative input-cycle inequalities pass on these
same data, as the checker redundantly verifies. Thus those necessary
constraints are insufficient on their own; order bounds add information.

[Proof](../../../proofs/3columns/asymmetric_four_state_exclusion/PROOF.md).
[Generic separator proof](../../../proofs/general/orbit_polynomial_separator/PROOF.md).
[Certificate](certificate.json).
[Exact checker](../../../code/3columns/asymmetric_four_state_exclusion/check.py).
