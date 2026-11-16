# Independent complete analytic and source audit

Agent4, 2026-11-16 16:23 UTC. **PASS** for all five proof sections and
the complete exact checker. No solver or compiler was started.

The frozen proof is `a9b8dd6012048cebe4facff65f696922b3f4b10a24cfcb077332e9644cf515d8`;
the checker is `88ee97a71d8f63d3f751cf217fb991b09f46c5a4bd7135f1035dd22d5422eb6e`.
All three entries of the source manifest match. The manifest itself has
SHA256 `e0b33d435daee8ec0d60ddde61485421ad2dd3dc1cf6e0a8e85a39ec32aad005`.

The fixed-point balance follows by cancelling exactly one positive
denominator in the actual diagonal update. Positivity makes the absence
of either strict sign class equivalent to the constant-ratio case.
The product transport has the two correct marginals and makes every
two-atom component balanced at the same physical fixed point and row
ratio. Zero-balance atoms are retained as positive singleton measures;
repeated ratios and arbitrary original mass total cause no exception.
The components are positive kernels on their retained support.

Linearity of the two actual response sums gives the exact update average
with denominator weights. The weights are strictly positive at every
positive incoming pair. This is pointwise averaging of actual transitions,
not an assertion that successive states follow one component. The stated
conditional convex-energy implication is exactly finite Jensen convexity;
the proof correctly leaves the required common energy unestablished.

The raw physical two-column derivatives give logarithmic current-first
matrix `[[2mu,-mu],[1,0]]` at the common fixed point. The two stated
physical models have exact slopes `81/100` and `1/100`. Their ordered
three-factor product has trace `-80757/62500`, determinant
`6561/1000000`, and characteristic value `-285551/1000000` at `-1`.
Continuity of its monic quadratic supplies a real eigenvalue below `-1`.
The contradiction with a common positive definite quadratic form is
valid, and a common C2 energy with positive definite Hessian would imply
those same quadratic inequalities. This argument concerns arbitrary
switching, not three iterates of a fixed physical model.

The original checker replay passed at 16:22:13.362366–16:22:13.407850 UTC:
18 fixtures, 67 balanced components and 90 actual convex identities.
The separate [independent auditor](../../../code/2xn/balanced_two_atom_decomposition/independent_audit.py)
imports no production code. It reconstructs the masses using their
alternative marginal-product formula and uses exact automatic dual
derivatives of the raw physical quotient. Its
[receipt](AGENT4_INDEPENDENT_CHECK.json) passed at
16:22:57.605151–16:22:57.611758 UTC: six additional rational fixtures,
14 components, 30 raw transition identities and five retained
zero-balance entries. All arithmetic is unbounded `Fraction` arithmetic.
Its source SHA256 is
`9c73eda63fd5368f85148ecbad22c6d80de66c1e373dbca6d18c58f5314c989b`.

No global two-row convergence theorem, common energy, actual switched
orbit, periodic counterexample, query change or formal Lean binding is
claimed by this audit. The frozen author proof, checker and packet were
preserved.
