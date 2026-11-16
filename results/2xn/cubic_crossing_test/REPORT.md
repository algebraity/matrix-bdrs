# Exact positive-axis cubic crossing guard

Complete analytic proof before use; independent reviews and specialized
Lean binding are pending. No production query was modified.

The [proof](../../../proofs/2xn/cubic_crossing_test/PROOF.md) gives a
complete semialgebraic test for a real polynomial of degree at most
three to take both signs on the positive axis. It handles zero
leading/constant coefficients, repeated roots and the zero polynomial.
Combined with the independently proved actual phase-pair crossing
theorem, it gives a state-only necessary guard for every phase pair
without extra positive-axis evaluation variables or Gram matrices.
It is not a sufficient word-realization or convergence condition.

The [exact checker](../../../code/2xn/cubic_crossing_test/check.py)
passed **2026-11-16 15:42:14.664885–15:42:14.670711 UTC** on 132
factored real/complex-root controls and 18 actual noncyclic response
pairs. [Receipt](exact_check.json). Unbounded rational arithmetic,
no numerical roots, interval precision, solver variables/assertions,
search worker or candidate periodic orbit.
