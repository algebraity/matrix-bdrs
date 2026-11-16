# Formal dependencies still needed for the invariant-set/index ideas

Agent4, 2026-11-16 UTC. Implementation roadmap after the complete
[area proof](../planar_invariant_set_obstruction/PROOF.md),
[index proof](PROOF.md) and [applicability proof](QUERY_APPLICABILITY.md).
This is not a declaration of completed Lean results and introduces no
assumed axiom, production cut or code change. The initial d170698b
analytic packet remains byte unchanged.

## A. The area primitive has an existing measure API

The local installed Mathlib source
`Mathlib/MeasureTheory/Function/Jacobian.lean` has
`MeasureTheory.lintegral_abs_det_fderiv_eq_addHaar_image`:
injectivity and differentiability on a measurable set identify the
area of its image with the integral of the absolute determinant.
Source hash4417c2ca44bbf248789bdd134be202305e9faea7fca16666478367c8d93adf4d
was inspected at its theorem body, not inferred from a filename.

A useful first new generic client would state that a measurable set
with positive finite Haar measure cannot be invariant under an
injective differentiable map with uniform absolute determinant bound
q<1 on that set. The proof is the integral inequality followed by
cancellation of its positive finite measure. This need not depend on
Jordan curves or fixed-point index.

The physical two-row client then needs the actual finite-moment
Jacobian formula and strict bounds, plus continuity to choose q on
each relevant compact set. Constant ratios must be separated. A
closed absorbing square gives the zero-area nested-image conclusion.
This client concerns the reduced planar state, not boundedness of the
literal auxiliary vector, whose scalar factor can drift.

## B. The complement bridge is genuine additional topology

Use the explicit smooth strip inverse to make the actual map an
open embedding of the plane into its image. For a bounded component
V of the complement of a compact invariant set, compactness gives
closure(image V)=image(closure V), and openness/injectivity give its
boundary in the invariant set. The image is connected and relatively
clopen in a whole complementary component, hence equals that
component. This is where the non-onto and irregular-boundary issues
must be discharged; global surjectivity cannot be substituted.

If the component contains a fixed point, its image component is
itself, and the area primitive applies. The Jordan-curve corollary
needs a separately available/proved Jordan separation result; it is
not required for the arbitrary compact fixed-point-hole statement.

## C. The index-sum primitive is not presently a checked library call

The local Mathlib file
`Mathlib/Topology/Covering/FundamentalGroupCircle.lean`,
hash10b614c09f53614f4c5a6fd8ac74d0a8fed1c1a9ec6d6442819e21aa1337900c,
contains circle winding/fundamental-group infrastructure. The inspected
tree did not supply a ready planar fixed-point-index sum matching our
application. A library search is not proof that no alternative API
exists; neither is a winding-number definition by itself the needed
sum theorem.

The required standalone theorem is the regular planar sum for a
smooth map sending a closed ball strictly inside itself. Section2
of the main proof gives the intended complete argument: angular
one-form closedness; Green/additivity on a disk with finitely many
holes; boundary homotopy to the radial field; local nonvanishing
linearization and the signed linear integral. These analytic/
topological dependencies must be proved or connected to already
proved Lean APIs. They must not be declared as new axioms or replaced
by finite numerical winding samples.

Once that primitive is proved, the weak alternative is elementary:
assume all nontrivial fixed points have positive determinant, derive
nondegeneracy/isolation and finiteness by compactness, then contradict
the regular sum. This avoids formalizing a general degenerate-index
theory merely to cover nonisolated or multiplier-one cases.

## D. Physical and query clients remain separate gates

The same physical fixed-point matrix A_mu and its stable eigenvalues
supply the reference index. Composition gives determinant in(0,1)
for every return. A full-map existential client may then be bound
to actual scalar cycles and valid original starts, with its period-
divisor qualification and weak equality branch retained.

The complete Stieltjes client must compress before invoking the
index theorem; pole padding and coordinate/phase changes then
preserve the entire relevant map and spectrum. Strict Hermite
alternative closure is not proved and must not appear as a hidden
premise. Anti-eight instead requires the explicit new map H=-G^4,
its ball image/reference index, and its anti-four family coverage.

Even after all these Lean clients exist, a solver cut needs a new
pure derivative/monodromy emitter, positive denominator clearing,
exact matrix-product order and an independent AST/source review.
The current live queries and original frozen data remain unchanged.
