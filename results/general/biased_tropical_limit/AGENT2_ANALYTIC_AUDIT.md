# Agent2 full analytic review of the physical biased limit

2026-11-16 UTC. Agent2 independently read all eight sections of
[PROOF.md](../../../proofs/general/biased_tropical_limit/PROOF.md)
and all six sections of
[C1_STRICT_BRANCHES.md](../../../proofs/general/biased_tropical_limit/C1_STRICT_BRANCHES.md).

Analytic review: PASS. The exact finite-L normalization retains both
target normalizers as a common scalar, so the projective uniform error
has the stated log(mn)/L bound even for exponentially small masses.
The exact cumulative seed and original column-gauge formulas match the
same positive kernel and auxiliary initialization. The non-idempotent
biased control does not assert a cycle.

I checked the posterior derivative, its stochastic/positive-semidefinite
representation, and the strict selector delta descent. The strict C0
and quotient C1 constants are respectively 4 epsilon/L and 32 epsilon
for three-by-three data. The finite-prefix argument precedes composing
the derivative estimates. The six-return bound is 6*6^5*96 epsilon;
two consecutive actually selected zero stages give zero return at the
stated base. The integer characteristic-polynomial argument gives
nilpotence under strict spectral radius below one. None of these
statements supplies an admissible orbit.

Reviewed source SHA256 values:

- PROOF.md: 5e0bb7fb61a5ca577e231299bf79d86f2656e1c4662b234b9335f954f51cfc37.
- C1_STRICT_BRANCHES.md: ee0357f94a3c85a683eb098725007ca894de2e3e793b7425a66315971d626684.

No solver, calibration, compiler, numeric experiment or production-source
change was performed for this review. Effective threshold constants
belong to the separate companion.

Additional full seven-section review: EFFECTIVE_THRESHOLD.md,
SHA256 692e048af54ee6d7cdc9577894c195e3827ede8520852d73e1e22ee6fd382b18,
analytic PASS. I checked the global-prefix small radius, strict-domain
bootstrap before C1 composition, both power thresholds, separation cap,
unique-leading determinant bound and rational power-of-two selection.
The original center construction has the correct current/previous order:
K diag(exp(L*q_0)) with auxiliary exp(L*(q_0-q_(p-1))) yields the
K-based pair (q_0,q_(p-1)) exactly. It starts in the basin and does not
assume that the unknown continued cycle coordinates are rational.
