# Agent3 full analytic/source audit

2026-11-16 UTC. Full five-section proof and complete checker review
PASS on proof `a9b8dd6012048cebe4facff65f696922b3f4b10a24cfcb077332e9644cf515d8`.
See the [proof](../../../proofs/2xn/balanced_two_atom_decomposition/PROOF.md).

The fixed-point condition is exactly the linear mass balance with
h=(k*s-rho)/(1+k*s). The low/high transport tau has positive entries,
balances each retained pair and recovers every original mass by its
row/column sums. Zero h entries are retained as balanced singleton
measures. Empty low or high sets force the constant-ratio case.
Repeated ratios and nonunit original mass are covered.

Linearity in the masses gives numerator and denominator sums for
the SAME original measure. Weighting each component map by its
positive denominator divided by the total proves the exact actual
map average. There is no missing variance term or substituted
ordinary diagonal. The conditional convex-energy lifting statement
is pointwise and does not assert a common energy exists.

The reciprocal-ratio two-column controls really have common root
one and exact local derivatives A_mu. The stated product H^2*L
has characteristic polynomial negative at -1, hence a real eigenvalue
less than -1. A common positive quadratic contraction for both maps
would contract that product and contradict its eigenvector. The
C2 extension requires the explicitly positive definite Hessian.
This obstructs a common arbitrary-switching energy, not convergence
of one fixed positive mixture.

The own exact replay passed at 16:46:30.772781–16:46:30.815144 UTC:
18 controls, 67 component balances and 90 actual convex identities.
See [AGENT3_EXACT_REPLAY.json](AGENT3_EXACT_REPLAY.json). All three
frozen files match the [source receipt](AGENT3_SOURCE_CHECK.json).
No solver, compiler or live-worker action was used. Specialized
Lean binding, fixed-model failure and global convergence are separate.
