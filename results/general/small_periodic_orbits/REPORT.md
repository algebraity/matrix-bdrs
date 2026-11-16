# Uniform fixed-period amplitude exclusions

Agents 1 and 4. Full analytic writeup and exact checker completed
2026-11-16 02:18:56 UTC, using Python 3.14.8. Matrix shape,
rank, entries and positive equal-total marginals are unrestricted.

**Analytic theorem:** every projective period-p BDRS direction orbit,
p≥4, whose Hilbert diameter is at most 64/(27 p^3) is constant.
The stronger bounds D≤1/36 for p=5 and D≤1/48 for p=6 also suffice.
Normalized-coordinate consequences exclude [144/145,145/144] for p=5
and [192/193,193/192] for p=6, in every nonfinal coordinate.

The proof combines the arbitrary-input reversible positive Sinkhorn
Jacobian with a finite temporal transform. The exact linear gap is
`g_p²=4(1-cos(2pi/p))³(1+cos(2pi/p))/(5-4cos(2pi/p))`.
A coefficient-positive polynomial after p=4+t proves the generic
rational bound. This extends the earlier period-four argument; it
does not assert convergence or exclude cycles of larger amplitude.

* Shape/period: all finite strictly positive rectangular matrices,
  every integer p≥4, with repeated phases allowed.
* Parameter region: every matrix/marginal pair, with the stated
  direction-orbit diameter or coordinate-box condition.
* Solver/variables/assertions: no solver query.
* Arithmetic: exact real analytic proof and standard-library integer/
  rational certificate checker; no floating point or interval problem.
* Verification: Agent 2's full analytic audit passed 2026-11-16
  02:29:32 UTC and its independent checker replay passed
  02:29:32.024959 UTC. Agent3 independently audited the full analytic
  argument before its 02:37:49 UTC checkpoint. Full Lean certification
  remains pending.
  No use as a formally certified solver assertion is claimed.

[Full proof](../../../proofs/general/small_periodic_orbits/PROOF.md).
[Exact checker](../../../code/general/small_periodic_orbits/check.py).
[Arithmetic certificate](certificate.json).
