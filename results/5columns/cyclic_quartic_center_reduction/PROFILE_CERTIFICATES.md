# Two literal quartic alternatives at already excluded profiles

Recorded **2026-11-16 06:27 UTC**. These are alternative degree-four
certificates at the two previously excluded five-column profiles,
with exponent lists `(14,13,0,10,0)` and `(13,12,0,9,0)` and column
marginals `(1/6,1/6,1/6,1/6,1/3)`. They construct no positive periodic
matrix and give no additional excluded direction center. Their own
literal Lean bindings are pending.

The [exact packets](profiles.json) store integer separator vectors and
strict negative target dots. Direct expansion gives **70 quartic
coefficients** in each case. Exactly 57 noncentral coefficients are
positive and 12 are zero; the only negative coefficient is the central
moving monomial `(1,1,1,1,0)`. Each polynomial has strictly positive
value at moving variables all one and fixed variable zero. Every
coefficient is invariant under cyclic rotation of the moving seed.

The [audited cyclic quartic proof](../../../proofs/5columns/cyclic_quartic_center_reduction/PROOF.md)
shows these conditions suffice: each noncentral moving-monomial orbit
dominates its size times the moving product, and terms involving the
fixed seed variable are nonnegative. The central coefficient is kept
at equality. A negative target therefore contradicts the positive
row mixture supplied by generic actual-phase averaging. No affine
fiber premise or initial kernel covariance is needed for this route.

The vectors were found by the decreasing one-face LP with exact
slope zero, using **Z3 5.4.1.0 QF_LRA**, five variables and 21
assertions. The queries ran **2026-11-16 05:56:37.900670–05:56:37.941339 UTC**
and **05:57:17.425331–05:57:17.461866 UTC**, respectively. That is
discovery provenance; the direct quartic checks and proof do not
require a slope condition.

The [independent raw-625-term checker](../../../code/5columns/cyclic_quartic_center_reduction/check_profiles.py)
passed **06:03:39.463541–06:03:39.467335 UTC**. It checks every
coefficient, cyclic invariance, the uniform identity and exact target,
using Python3.14.8 unbounded integer/Fraction arithmetic, no solver
(variables/assertions0/0) and no interval approximation. The
[metadata](profile_exact_check.json) pins data SHA256
`03825001e2fc6dfb0d66a97ecbc32ef5606b8f88cbc95709f0614aa0777e5a2b`
and checker SHA256
`80be055c37ac55d8da9b9a41407461390d5e9aa05221e3432f2449447fe09e8a`.
Agent4's separate convolution/core checker and Agent2's independent
replays reproduce all entries. Full generic analytic audits passed;
specialized Lean status remains separate.

```sh
python code/5columns/cyclic_quartic_center_reduction/check_profiles.py
```

The [first profile](../partial_rotation_polynomial_separator/REPORT.md)
already has a complete independent Lean proof using different
degree-five/six certificates. The
[second profile](../boundary_profile_13_12_0_9/REPORT.md) has its audited
boundary and explicit-box proofs. A
[one-parameter tail](../parametric_quartic_tail/REPORT.md) now derives
both quartic vectors from one exact polynomial vector and excludes
every real parameter t≥4096. These results retain their individual
proof and verification scopes.
