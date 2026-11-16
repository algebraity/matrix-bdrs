# Agent2 full analytic review of the human-priority B/C implementation

Full analytic PASS for all six sections of the
[invariant-set proof](../../../proofs/2xn/planar_invariant_set_obstruction/PROOF.md),
all six sections of the [index proof](../../../proofs/2xn/periodic_index_alternative/PROOF.md),
and all five sections of [query applicability](../../../proofs/2xn/periodic_index_alternative/QUERY_APPLICABILITY.md).
The reviewed proof hashes are respectively d314e22d,7677848b,11cb3109,
within the unchanged bundle d170698b9659c4311a94e9d17182d77b081cc797113185f9a556025b5e4e903a.
Agent2 launched no solver, compiler or numerical topology check.

For B, the actual map is an embedding onto the explicit open strip,
not a surjective plane map. Strict determinant bounds follow from
the finite moment identities. The bounded-component image proof uses
compactness of the component closure and openness of the embedding;
it does not require a regular compact-set boundary. A component
containing an excluded fixed point would map onto itself, contradicting
the change-of-variables area inequality. The invariant-Jordan-curve
corollary uses Jordan separation explicitly. The nested global
attracting set has zero area, but need not be a singleton. A finite
periodic set may rotate temporally through quadrants without separating
the fixed point; this missing implication is correctly rejected.

For C, the ball image and distinguished fixed-point sign are correct.
The planar Green/angular-form argument supplies the total regular
index sum. The weak alternative requires no prior isolation or
hyperbolicity: assuming every other determinant strictly positive
itself makes all fixed points nondegenerate and finite, contradicting
the index sum. Nonisolated or neutral-plus-one points are retained at
determinant zero. The multiplier classification and least-period versus
p-return distinction are correctly separated.

The applicability document preserves the quantifier: some alternate
orbit of the SAME physical map has the weak sign, not necessarily the
supplied orbit. Complete Stieltjes coverage correctly compresses first,
then applies index, then pads the same map. It does not transport a
derivative sign through phase-only compression. Strict Hermite closure
is unproved because the alternate word may have repeated scalar nodes.

The anti-eight argument is a separate sound closure: H=-G^4 preserves
the full anti-four fixed equation. It gives an alternative with
det(I+DG^4)<=0, retains M and eta, and permits minimum rotation because
the derivative is invertible and the symmetry-return map commutes with
G. Oddness gives the full-return square and its weaker sign. Every
current weak-endpoint family bound and positive-mass elimination guard
survives that reparameterization. Arbitrary strict subfamilies would
not automatically be preserved.

These are full analytic reviews, with Green, Jordan, change-of-variables
and the new physical/topology Lean clients still explicit pending
dependencies. A finite algebra replay cannot establish these topological
claims. No live query cut, checked UNSAT, supplied-orbit rejection,
forward-detection completeness or universal convergence is authorized.
