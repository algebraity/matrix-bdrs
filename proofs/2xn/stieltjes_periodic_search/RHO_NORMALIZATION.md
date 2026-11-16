# The same row-ratio half-space for free Stieltjes-word queries

Agent2, 2026-11-16 UTC. Complete separate analytic companion.
No existing query source or input is changed. This is a search-domain
symmetry, not a convergence or periodic infeasibility theorem.

For a free positive scalar p-word in the finite physical two-row
class, if rho>1 exchange the two physical rows. The exact identity

    F_(1/k,c,1/rho)(1/x,1/y)=1/F_(k,c,rho)(x,y)

preserves all cyclic transitions, changes rho to 1/rho<1, and
keeps the same positive column masses. Rotate a minimum phase of
the reciprocal word to phase zero and divide all states by that
positive minimum. Positive state scaling preserves the physical
class and rho, as proved directly in the
[strict-word companion](../strict_hermite_periodic_search/RHO_NORMALIZATION.md).
The resulting word has x0=1 and all states>=1. Repeated states
are allowed. If rho<=1 no row exchange is needed.

This transformation stays inside the SAME fixed-N positive
Stieltjes family. Indeed the complete constructive
[Stieltjes converse](../stieltjes_diagonal_structure/PROOF.md) turns
an N-term diagonal, combining repeated poles, into at most N+1
distinct positive physical column ratios. Physical row exchange
preserves their count. The interlacing direction of that theorem
therefore gives at most N positive Stieltjes terms for the new
diagonal, with rho replaced by 1/rho. If fewer terms occur, split
one positive coefficient into enough positive parts at the SAME
pole to pad back to exactly N. This leaves both T and T' unchanged.
Nonconstant words exclude the constant-map case, so a positive
term is available to split. Weak pole sorting includes the resulting
repetitions. Minimum-phase normalization rescales all positive
term parameters as in the existing complete search proof.

Thus a FREE-word N-term query can restrict to 0<rho<=1 without
losing nonconstant physical word witnesses of that family. For
N=p, the separate finite-completeness proof covers all finite-column
p-words, and this symmetry preserves that coverage. It does not
make N<p complete for all p-words. It does not license the restriction
at one fixed numeric word, one untransformed labeled kernel or a
fixed rho slice; those require the mirrored data as well.

All implications are analytic combinations of the documented exact
physical realization, row symmetry and positive repeated-pole
padding. Specialized combined formal binding is pending. No solver
benefit, verified UNSAT, periodic orbit or global convergence is
asserted.
