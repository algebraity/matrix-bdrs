# Exact polynomial preparation for an anti-eight index restriction

Root, 2026-11-16 UTC. The
[complete before-use derivation](../../../proofs/2x3/symmetric_antiperiodic_eight_monodromy/PROOF.md)
and [pure arithmetic module](../../../code/2x3/symmetric_antiperiodic_eight_monodromy/polynomials.py)
implement the actual log-Jacobian product for the balanced,
reciprocal-symmetric positive 2×3 family. Every response denominator
is positive. For the four-step product `L=W/H`, the weak half-return
index condition is equivalent to the polynomial inequality
`H²+H tr(W)+det(W)<=0`, with `H>0`.

Differentiation holds the physical parameters fixed. Only afterwards
may the completed formulas be evaluated at the existing elimination
`eta=-g0/p0`. Differentiating that substituted family as the phases
vary would give a different derivative and an incorrect monodromy.
The prescribed-point product is an actual fourth-iterate derivative
only when the four physical phase equations hold.

The [independent raw finite-column checker](../../../code/2x3/symmetric_antiperiodic_eight_monodromy/check.py)
used exact unbounded Fraction arithmetic. After the
[pre-use clearing-factor correction](DERIVATION_REVISION.json), the
revised check ran at **18:03:44.215980–18:03:44.489790 UTC**.
All 180 log-Jacobians, 360 raw denominator-clearing checks,
180 reciprocity derivative checks, 45 temporal products and 90
cleared plus/minus determinant checks passed; see the
[root calibration receipt](ROOT_EXACT_CHECK.json). These are finite
implementation checks, not an existence result. No test tuple is
asserted to satisfy the phase equations.

Agent4's [independent full audit](AGENT4_AUDIT.md) checks the corrected
universal derivation and all current source hashes. A separate symbolic
and genuine forward-jet reconstruction checked ten universal identities
and nine four-step compositions at **18:04:11–18:04:14 UTC**. The
polynomial producer itself was unchanged by the prose correction.

The separate
[existential index applicability proof](../../../proofs/2xn/periodic_index_alternative/QUERY_APPLICABILITY.md)
explains why a symmetry-adapted alternative orbit could retain the
whole weak-endpoint anti-four family. Full new topology/physical Lean
bindings and a reviewed new input snapshot remain pending. This packet
does not add a cut to a running query, prove a necessary sign for each
given orbit, or assert SAT, UNSAT or universal two-row convergence.
No solver call, numerical integration or interval computation was used.
