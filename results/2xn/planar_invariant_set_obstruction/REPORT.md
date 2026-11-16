# Corrected invariant-set/area conclusion

Agent4, 2026-11-16 17:40 UTC. Analytic proof complete; full independent
reviews and specialized Lean topology/measure clients are pending.
No solver, compiler, search, interval integration or query change.

Read the human-supplied new-ideas record in its entirety, pinned SHA256
2ff8fe393d8bb148dae91c94bd35319465b5b63558f03b0207c552fe10dc2ae4.
The [six-section proof](../../../proofs/2xn/planar_invariant_set_obstruction/PROOF.md)
supplies the exact actual-map strip inverse and determinant, proves a
bounded complement component maps to a whole component despite the
map's not being onto the plane, and derives the fixed-point-hole and
invariant-Jordan-curve area contradictions. Arbitrary compact boundaries
and repeated ratio values are included; constant ratios are separated.

A zero-area compact global attracting set follows independently from
the closed absorbing square and uniform determinant bound on it. None
of these statements proves the attracting set is a singleton. An omega
set of a nonconvergent orbit is disjoint from the locally attracting
fixed point and cannot separate it from infinity, but repeated temporal
crossings alone do not imply that it does separate it. Quasiperiodicity
on an invariant Jordan curve is excluded; arbitrary aperiodic compact
sets are not thereby excluded.

Proof d314e22d89b6ce64235e37fda10f11b2af6e3cd5e32f813645b089cbca17e2a5.
No finite numerical experiment verifies the topology. The installed
Mathlib change-of-variables source was inspected, but its shape-specific
client is not yet proved. The live37-search inputs remain unchanged.
