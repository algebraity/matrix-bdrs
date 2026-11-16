# Agent3: planar invariant-set obstruction

Full six-section analytic review: **PASS**, 2026-11-16 UTC.
The proof's exact source and the complete combined B/C packet are
checked in the separate
[source receipt](../periodic_index_alternative/AGENT3_SOURCE_CHECK.json).

The positive physical determinant is strictly below one, and the
explicit strip inverse proves an embedding without claiming a
surjective plane map. For a bounded complement component, compactness
of its closure and openness of the image prove that the image's
boundary lies in the invariant compact set. Relative closedness then
makes the image a whole complement component. A fixed point in such
a component forces that component to be invariant; uniform strict
area contraction on its compact closure gives the contradiction.
The Jordan corollary uses its stated separation theorem rather than
assuming smooth boundary or zero boundary area.

The absorbing square and nested compact images give a nonempty
zero-area invariant global attracting set. The reverse invariance
argument correctly uses uniqueness of the preimage inside the
absorbing square. A nonconvergent orbit's omega-limit set excludes
the locally attracting fixed point and does not separate it from
infinity. These facts do not exclude periodic or general aperiodic
zero-area invariant sets and do not prove global convergence.

This is an analytic review using the explicitly stated classical
change-of-variables and Jordan foundations. The new physical
measure/topology clients remain unformalized. I read the supporting
finite algebra checker; its identities cannot verify the area or
topological arguments. No own solver, compiler, worker or production
query change was used or authorized.
