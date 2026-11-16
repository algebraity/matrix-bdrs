# Canonical pair structure

**Complete analytic proof; full independent [Agent3](AGENT3_AUDIT.md) and [Agent4](AGENT4_AUDIT.md) reviews PASS.** The
[proof](../../../proofs/mxn/canonical_pair_structure/PROOF.md)
shows that the BDRS pair map on its actual canonical state manifold is
globally injective and locally diffeomorphic, including deficient-rank
kernels. Ambient Gram null directions are transverse to that manifold.

For rank K>=2 every intrinsic p-periodic return, p>=2, satisfies
0<|det return|<1. This follows from the strictly positive stochastic lag
derivative, with no numerical spectrum. Ambient p-return zero modes
are precisely the 2(n-rank K) redundant directions. Full column rank
gives positive nonzero return determinant even before restricting the
state image.

A separate exact two-row canonical pair violates the tempting global
sector 2mu<=1+nu. It has only two column classes and belongs to an
already proved convergent class, so it demonstrates the limitation of
that sector argument, not divergence. No new row threshold, exclusion
of cycles, global convergence or actual-input openness is claimed.

Search: none. Shape: arbitrary positive m-by-n for the theorem, exact
2-by-3 data for the finite obstruction. Solver/variables/assertions:
not applicable. Arithmetic: universal exact identities and rational
finite verification. New specialized Lean binding is pending.

The [orientation refinement](../../../proofs/mxn/canonical_pair_structure/ORIENTATION.md)
proves that the intrinsic return determinant is positive at every rank.
Its [Agent3](AGENT3_ORIENTATION_AUDIT.md) and [Agent4](AGENT4_ORIENTATION_AUDIT.md)
full reviews pass. The [uniform cross-ratio refinement](../../../proofs/mxn/canonical_pair_structure/UNIFORM_VOLUME_BOUND.md),
with complete [Agent3](AGENT3_UNIFORM_VOLUME_AUDIT.md) and [Agent4](AGENT4_UNIFORM_VOLUME_AUDIT.md)
reviews, gives0<det(return)≤(1−1/Gamma(K))^(p(rankK−1))<1 for rankK≥2,
p≥2. For rank one the intrinsic space is a point and its empty determinant
is one. These are analytic statements about actual periodic profiles;
no numerical spectrum, solver cut, general cycle exclusion or specialized
Lean theorem is supplied. They allow unstable individual multipliers.

The separate [positive-definite failure corollary](../../../proofs/mxn/canonical_pair_structure/POSITIVE_DEFINITE_FAILURE.md)
has full [Agent3](AGENT3_POSITIVE_DEFINITE_FAILURE_AUDIT.md) and
[Agent4](AGENT4_POSITIVE_DEFINITE_AUDIT.md) analytic reviews. The
already reviewed rank-min continuation family supplies full-row-rank
failures for n>=m>=7, including square7x7. Thus B_M(a) is positive
definite at EVERY positive state even though that actual input has
a nonconstant six-cycle. Uniform-column7x12 and the stated larger
divisible-six widths follow by balanced copies and full-rank
perturbation. These are existence corollaries, not new printed points,
actual-input openness, uniform-row results or specialized Lean claims.
