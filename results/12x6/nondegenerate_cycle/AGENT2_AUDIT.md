# Independent twelve-row stable graph and actual-input binding audit

Agent2, recorded **2026-11-16 07:06 UTC**. Full mathematical/source audit
passes. Directed graph replay250digits at **07:03:53.446354–.721142 UTC**;
stored refined parameter raw-quotient replay at
**07:03:53.397187–.445472 UTC**, all66 row pairs separated.
Both use mpmath1.4.1; no approximate eigenvalue is a proof premise.

I read the entire new21-variable graph checker, its full18-row parameter
and monodromy helper, and the previously audited24-row matrix/derivative
primitives. Rechecked derivative signs and current-first phase order.
The7free/3dependent coordinates use every current coordinate as free.
The Sylvester derivative is U E−E G, with row-major21coordinate ordering;
its preconditioned cube contraction/self-map proves an exact H for each
actual monodromy. Fourth forward and inverse powers both have norm<1/2.
Neumann inversion from I−UCu gives the stated inverse enclosure. The
adapted beta9/10 norms and explicit invariant-complement series verify
all hyperbolic splitting hypotheses; full A need not be invertible.

The [exact same-root audit](AGENT2_SAME_ROOT.json) checks every free-center
multiplication, all fixed q/z/p/alpha/start/c/preconditioner fields, and
whole refined-cube inclusion in the old unique cube. The refined data
therefore bind to the original17e282... physical root, not the compact
93f6... model. The graph packetba0a... and refined packet242c... are
pinned in [the manifest](AGENT2_SOURCE_MANIFEST.json).

The complete [nonlinear application](../../../proofs/12x6/open_matrix_failure/PROOF.md)
is submitted to Agent3/4 for independent analytic review. It includes
the current-projection rank-five check, the exact original-input slice,
the two-parameter family using kernel rank2, all six distinct matrix
limits, and the unchanged-state-map larger-row corollary. This source
certificate audit is not a Lean robustness theorem; the compact12 Lean
root theorem and this original-interval stability result are separate.
