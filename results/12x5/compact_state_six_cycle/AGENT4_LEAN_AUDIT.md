# Agent4 independent full-source and literal audit

Recorded 2026-11-16 09:23 UTC. Status: **PASS** for the frozen unconditional
twelve-by-five Lean counterexample. Shape 12×5, period6, 24 shooting
variables. No SMT query, numerical solver or compiler was run for this audit;
finite checks use unbounded integers and exact rational arithmetic.

The frozen [manifest](LEAN_SOURCE_MANIFEST.json) has SHA256
`d0a30016b257e6b33629774afbe95e4a8bf16dde804364d13ed85f15e5b33ed6`.
All 38 file hashes match, including 31 Lean modules. Agent3's final top
compiled at09:14:32.938607 UTC. Parent independently rebuilt the full chain
at09:18:43.670098 UTC; see [ROOT_REBUILD.json](ROOT_REBUILD.json).
This audit did not duplicate that compilation.

The complete nine concrete sources were read, together with the seven
generic Newton/shooting sources, three new rounding/center helpers and the
four original-realization sources. Earlier full reviews of the remaining
unchanged dependencies are linked in the
[generic audit](../../general/periodic_state_multiple_shooting/AGENT4_GENERIC_LEAN_AUDIT.md)
and [realization audit](../../general/projective_cycle_realization/AGENT4_LEAN_AUDIT.md).
All frozen dependency hashes were checked again here.

The [independent literal checker](../../../code/12x5/compact_state_six_cycle/independent_lean_literal_audit.py)
imports no generator, production checker or Lean tool. It parses every
numeric definition in `CompactFiveData.lean` and compares all3503 integers
against the independently reconstructed P512/H and dyadic-center packets.
It independently evaluates the selector formula for every576 center
Jacobian entries and every576 defect entries. The run passed
09:22:34.181360–.231564 UTC; full hashes and counts are in
[AGENT4_LEAN_LITERAL_AUDIT.json](AGENT4_LEAN_LITERAL_AUDIT.json).

The finite integer theorems use `decide +kernel`. They check positive fixed
K/r/centers, probability normalization, exact squared-current/previous
input identities, exact posterior numerators and denominators, positive
512-bit posterior enclosures and H lower endpoints, 64-bit p/w bounds,
24 calibrated A ratios, C/J/E scaling and all15 phase gaps. The physical
posterior and normalized-output identities are then proved algebraically;
none is supplied as an unproved numerical premise.

`PosteriorIntervalBounds.lean` encloses actual p, H, w and A using the
integer intervals and positive denominators. `ShootingCenterApprox.lean`
allows the dyadic probability sums to differ from one and pays the full
entry error. `ShootingIntegerCenter.lean` has the correct output-minus-anchor
sign and L64² scaling. Shared phase selectors and the absent last-coordinate
selector are handled explicitly. C injectivity follows from its small
Jacobian defect, so no exact-inverse assumption is used.

The formal root proof pays all24 entries in each row: its contraction
upper bound is `63828137/48828125000000`, with radius1e-20 and displacement
bound1e-30. This differs from the sharper analytic row-bound constant in
the independent packet; both are valid strict contractions. The formal
bound gives a genuine zero of the exact24-equation shooting system, with
every control in the positive cube. All six actual normalized Sinkhorn
phase equations follow from `CompactFivePhysical.lean`.

The top theorem uses current-first states `(phase_t, phase_(t-1))`, with
time `n mod6`, and realizes the original algorithm with
`M_ij=K_ij*phase_0,j` and `v_j=phase_0,j/phase_5,j`.
The fixed row masses are positive rational probabilities and all five
column masses equal1/5. Exact phase-gap checks prove injectivity of the
six current directions. The independently audited realization theorem
then gives six distinct actual matrix-tail phases, tail period6, no
smaller positive tail period, and nonconvergence of the original matrix
sequence. Both M and the valid start depend on the proved real root.

The formal theorem does **not** include rank5, distinct row directions,
identity with the compact eight-state root, or stability/openness.
Those conclusions have separate exact or analytic audits. The original
uniform5b62680c and weightedb92fa32d models are also separate. No result
about uniform row marginals, all starts, attracting cycles or rational
starts is inferred. The chain has only the standard axioms reported in
the manifest: `propext`, `Classical.choice`, `Quot.sound`.
