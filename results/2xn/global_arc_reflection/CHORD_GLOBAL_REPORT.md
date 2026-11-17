# General positive two-row convergence by a matching chord energy

Recorded **2026-11-16 23:06 UTC**. The complete
[eight-section analytic proof](../../../proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md)
proves convergence for every strictly positive finite two-row matrix,
every pair of positive equal-total target marginals, and every positive
original auxiliary start. The limit is a positive diagonal scaling of
the same original matrix and has both original, unnormalized target
marginals. Constant ratios, one column, repeated ratio classes and
aperiodic histories are included. The full specialized Lean theorem
and all independent mathematical, source, exact and build gates are
**complete**.

The final analytic source SHA256 is
`5b53d553d7bbe857000ea9549ea763da257b8036d7d6a3d7cdced8189f31d85e`.
All independent full mathematical reviews pass:
[root](ROOT_CHORD_GLOBAL_ANALYTIC_AUDIT.json),
[Agent3](AGENT3_CHORD_GLOBAL_FINAL_ANALYTIC_AUDIT.json), and
[Agent4](AGENT4_CHORD_GLOBAL_SOURCE_CHECK.json).
The initial full paper was reviewed by **22:28:23 UTC**. The final
revision only makes the endpoint preimages explicit in the kernel
proof; the final source-pin reviews passed by **22:31:48 UTC**,
before specialized implementation.

The final Lean theorem is `BDRS.GlobalArc.original_two_row_converges`
in [OriginalTwoRowConvergence.lean](../../../lean/2xn/global_arc_reflection/OriginalTwoRowConvergence.lean).
Its [frozen closure](CHORD_LEAN_SOURCE_MANIFEST.json), SHA256
`26a2170fecbc88d0baa4973f6e09474677a8aac2b58b22fa64953ce75cb17ae1`,
has72modules/85files and thirteen new bodies with1,491lines.
All three independent full source reviews pass, including all59unchanged
inherited Lean sources and102local import edges. Two distinct whole
canonical builds with empty private project caches pass:
[Agent3](AGENT3_CHORD_LEAN_REBUILD.json),
**22:57:38.713283–23:02:18.212654 UTC**, and
[root](ROOT_CHORD_LEAN_REBUILD.json),
**22:58:34.190677–23:03:15.733526 UTC**.
Both returned actual exit0, with all85main/copied hashes,72ordered
zero compiler exits/nonempty objects,224allowed axiom reports and all
twenty named tops exactly `propext`, `Classical.choice`, `Quot.sound`.
The [complete semantic verification](../../../proofs/2xn/global_arc_reflection/CHORD_VERIFICATION.md),
[root source/build audit](ROOT_CHORD_LEAN_AUDIT.md) and
[final gate record](ROOT_CHORD_FINAL_GATES.json) establish this scope.

The new energy follows the same centered column-log curve `X(q)` in
the global arc coordinate. Its tangent inner-product kernel is the
actual positive Pearson correlation of endpoint probabilities. A finite
cross-moment determinant proves two-by-two total positivity of that
kernel. This combines the actual reflection bound with the global
diagonal-times-correlation bound, even when the diagonal itself expands
in arc length.

Both parts of the energy change together:

`gX(s) = <X(Dinv(s))-X(s), X'(s)>_c`,

`VX(q) = integral_(q_star)^q gX(s) ds`,

`EX(q,r) = VX(q) + ||X(q)-X(r)||_c^2/2`.

The proof establishes strict loss at every nonfixed actual pair.
The potential and inverse are used only on the true open output
interval, and every actual history enters a compact subinterval.
Continuity of the strict loss then forces the entire history to its
unique fixed pair. No maximum-period, periodic-recurrence or cumulative
unproved-work assumption is used.

This is a different energy from the old implicit arc potential plus
squared arc velocity. Its certified
[inward increase](INWARD_IMPLICIT_ENERGY_REPORT.md) remains valid;
changing both the force and the kinetic is essential. The separately
completed balanced-target theorem and the independent all-positive
at-most-two-column theorem also remain valid.

The full before-use
[formal route](../../../proofs/2xn/global_arc_reflection/CHORD_FORMAL_ROUTE.md)
uses a positive Hankel factorization for the kernel determinant,
coordinatewise actual logarithms for the chord, and compact descent on
the true output-range subtype. Its final SHA256 is
`ec910e588fbcd43dc6abef69857c446b95a10c43275ebc023d8cd6d085c03e9b`;
all independent full route reviews passed by **22:34:32 UTC**.
The separate before-use
[exact binding route](../../../proofs/2xn/global_arc_reflection/CHORD_TP2_BINDING_ROUTE.md)
defines a small fixed set of rational controls for the same physical
kernel, including the newly covered inward ordering. The author's
[exact run](CHORD_EXACT_CHECK.json) passed at
**22:37:18.663119–22:37:18.946163 UTC**. The root's single
[independent replay](ROOT_CHORD_EXACT_REPLAY.json) passed at
**22:38:00.314199–22:38:00.595916 UTC**, actual exit0. The
[full checker-source gate](ROOT_CHORD_SOURCE_CHECK.json) verifies every
non-time author field and all seven
[frozen analytic/source pins](CHORD_SOURCE_MANIFEST.json).
Nine universal symbolic identities,24ordered covariance controls,
96same-physical matched updates including48inward outputs beyond the
matched input,96kernel-weighted inequalities and96raw derivative-square
bindings pass. Four literal positive original matrix updates and the
constant/repeated/two-class guards also pass. These finite binding
controls remain separate from the universal proof.

No orbit period was searched for this theorem. New solver variables
and assertions: zero. The proof uses exact symbolic mathematics; no
numerical energy integral or estimated sign supports the conclusion.
The completed earlier
[56-module correlation and directional-work package](../../../proofs/2xn/global_arc_reflection/CORRELATION_VERIFICATION.md)
is a supporting formal result, not the complete new chord theorem.
General positive three-row/three-column convergence remains open.
After these gates closed, the user's authorized README update changed
only the two-row shape-map cells and added one convergence paragraph.
