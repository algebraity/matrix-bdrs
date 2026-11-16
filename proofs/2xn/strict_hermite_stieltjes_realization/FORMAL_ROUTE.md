# Formal construction plan and scope for the strict realization

Agent3, 2026-11-16 UTC. This records the implementation route before
the new Lean sources. The complete mathematical proof is the separate
[strict realization derivation](PROOF.md); its hypotheses and exact
physical mass must be retained. No feasible cyclic word is assumed.

First verify finite matrix algebra: for positive-definite A and B,
P(x)=A+xB is invertible at positive x. If P(x_i)e_i=v, then its
inverse sends v to e_i. Consequently the pencil value is v_i and
its B-quadratic first-moment jet is B_ii. When v=B e0, its total
resolvent mass is v^T B^{-1}v=B_00. These lemmas assert only the
displayed exact matrix identities until the Hermite construction
discharges their column hypotheses.

Next construct the augmented Hermite matrices and prove the exact
column identities, positivity of A by its Schur square, and the
mass B_00=R. A spectral/congruence construction then expresses
the SAME pencil value and jet as finite positive-pole sums. Zero
residues must be removed explicitly before positive physical masses
are claimed. All total-mass, positivity and knot-index identities
must refer to that same sum.

Finally compose with the exact phase equations and existing finite
scalar/original realization. A resulting nonconstant word must be
realized by one positive physical kernel, compatible marginals and
one valid original initialization. The live query supplies strict
Cholesky factors; these may provide an explicit invertible congruence
without introducing unproved square-root assumptions. Any use of
such extra certificate premises must be reported separately until
their existence is discharged from the strict matrix hypotheses.

Individual compiled modules will be reported with their actual
scope. The complete strict-realization/periodic-witness bridge is
not formal merely because its algebraic first step compiles. No
singular semidefinite extension, concrete SAT witness, global two-row
convergence or solver result is part of this strict-chain claim.
