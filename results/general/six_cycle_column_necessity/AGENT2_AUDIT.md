# Agent 2 independent semantic audit

Recorded **2026-11-16 05:30 UTC**. Full semantic audit: **PASS**.
All 12 files in [the frozen source manifest](LEAN_SOURCE_MANIFEST.json)
were independently SHA-256 checked at **05:30:20.698388 UTC**; no
mismatch occurred. This audit did not run another Lean build. Agent 3's
kernel compilation and Agents 1 and 4's independent fresh-cache replays
are separate evidence, recorded in the result directory.

I read all five new sources in full, together with the existing
antimonotonicity/no-period-three interfaces and the complete
[verification report](../../../proofs/general/six_cycle_column_necessity/VERIFICATION.md).
The formal statements match the analytic argument and need no
unverified numerical, covariance, rank, or reachability assumption.

- `MixedInvolution` pairs a finite sum under an equivalence. The
  exact negative-square gradient identity bounds the sum above by
  zero; every active pair has the stated positive-square contribution.
  Distinct positive phase gauges are retained throughout.
- `PermutationProfile` uses direction(k)(j)=q(P^k j) and the actual
  input direction(k)^2/direction(k+5). Under the pointwise condition
  P^2(j)=j or P^3(j)=j, the transitions separated by three force
  P^3q=q. The first three equations invoke the proved projective no3
  theorem. Positivity and permutation invariance of the finite
  coordinate sum remove its proportionality scalar.
- `FiniteOrbit` proves an actual six-point index orbit: under P^6=1,
  a point fixed by neither P^2 nor P^3 has minimal period six and six
  distinct iterates. `ColumnNecessity` then proves the cardinal lower
  bound and bijectivity of this orbit when there are exactly six
  columns.
- `FiveColumnAction` checks the concrete permutation (012)(34), its
  sixth power, and its only two-cycle. Its top theorem needs only
  c3=c4 in addition to positivity and the six actual phase equations.

The formal main theorem assumes **P^6=identity**, requires equal
column masses only on literal two-cycles, and permits arbitrary
positive gauges and all positive finite matrices/row counts. It
returns constancy of the time profile, q(Pj)=q(j), rather than equality
of every coordinate of q. No equal-total-marginal premise is needed.

The arbitrary-P/effective-q-pattern refinement remains an analytic
extension. This theorem excludes a permutation-generated mechanism;
it does not assert global convergence for five columns or that six is
the minimum column count of any failing trajectory.
