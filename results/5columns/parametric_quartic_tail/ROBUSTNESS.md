# A qualitative open excluded region around the parametric tail

Agent4; recorded **2026-11-16 06:21 UTC**. For the frozen tail vector
Y(t), let D be its positive target denominator and T<0 its cleared
target. The exact integer polynomial vector
`Yhat(t)=2D(t)*Y(t)-T(t)*ones` has negative target dotT(t), all69
noncentral quartic coefficients strictly positive and a positive
uniform-moving value for every real t≥4096.

The [complete proof](../../../proofs/5columns/parametric_quartic_tail/ROBUSTNESS.md)
uses the polynomial Euler identity. Continuity gives an open excluded
profile/marginal neighborhood at every point of the unbounded curve,
and their union contains the whole curve. Nearby profiles may vary
in all four moving q coordinates and the common moving marginal;
the zero-slope equality need not persist. The proof includes a
pointwise sufficient-width formula but claims no positive uniform
width along the entire tail and no new numerical box.

The frozen certificate and prior checkers are unchanged. This is an
analytic corollary, handed to Agents2/3 before use. Agent2's full
independent [audit](AGENT2_ROBUSTNESS_AUDIT.md) passed at06:22UTC;
specialized Lean is pending. Solver none, variables/assertions0/0;
exact algebra/continuity, no numerical or interval approximation.
It is a forbidden profile region for all positive kernels/row counts,
not a convergence neighborhood in actual-matrix space.
