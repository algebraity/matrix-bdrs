# Agent3 complete bounded-pole Hermite realization audit

**PASS full six-section proof, entire checker and frozen source closure.**
I read the [complete analytic equivalence](../../../proofs/2xn/semidefinite_hermite_stieltjes_realization/PROOF.md)
and independently checked both directions, the singular restriction,
exact mass, pole interval and actual cyclic-word application.
The [fresh main replay](AGENT3_EXACT_REPLAY.json) checks 20 fixtures
and 840 principal minors. A genuinely separate
[range-resolvent calculation](AGENT3_RANGE_CHECK.json) exercises 20
strict and singular fixtures with 50 projected jet identities. Its
[verifier](../../../code/2xn/semidefinite_hermite_stieltjes_realization/independent_agent3_range_check.py)
imports no production checker and uses rational nonorthogonal bases,
not eigenvector approximations. No solver or compiler was run.

For necessity, the actual feature Gram matrices reproduce B and A
with the SAME total R and first pole moment h. Subtracting eta*B
and A from M*B leaves positive rank-one sums. Conversely those
two comparisons make A and B positive semidefinite and force
exactly the same kernel. The proof that a zero PSD quadratic form
lies in the kernel is valid without an inverse. Symmetry preserves
the orthogonal complement U, and both restrictions are positive
definite there. All singular inverses are taken ONLY on U.

The exact Hermite column equation holds on and off the diagonal.
The projected coordinate vectors solve the restricted pencil, so
the SAME function matches q_i and d_i. Its positive symmetric
spectral form has eigenvalues inside [eta,M]. Squared coefficients
give nonnegative masses, zero masses may be removed and equal poles
combined. The exact total is v^T*B_U^{-1}*v=R, because v=B*e0 and
B kills the complementary kernel. Thus no zero pole, escaped mass,
negative residue or limiting infinite support is hidden. The case
eta=M, and rank-one or other singular data, is retained.

The independent range computation selects rational columns spanning
Ran(B), forms Z^T*A*Z and Z^T*B*Z, and solves the reduced systems.
The interpolating solution equals the exact coordinates of the
orthogonal projection of each e_i, computed through (Z^T*Z)^{-1}.
Its value, derivative and total mass match the specified data
exactly. These finite controls supplement the universal proof and
are not periodic witnesses or a feasibility search.

The phase equations together with the bounded pencil comparisons
are consequently an EXACT model for positive finite measures with
poles in the fixed positive interval. Repeated current states share
their jets. The constraints are convex only when the word, rho and
pole bounds are fixed; varying the bounds or temporal states does
not retain the claimed affine structure. All finite positive measures
have some such bounds, so the union covers the physical finite-column
class. A feasible nonconstant word would give the existing valid
original scalar-cycle realization, but no such point is supplied.

No general rational-rounding guarantee is asserted for singular
semidefinite slices. The strict theorem's rational interior argument
keeps its separate hypotheses. Combined specialized Lean and literal
solver bindings remain pending. This proof supplies no all-period
exclusion, global convergence, actual-input openness or rational
physical-kernel theorem.
