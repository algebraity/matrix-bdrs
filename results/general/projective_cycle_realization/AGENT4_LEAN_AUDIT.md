# Complete generic original-realization source audit

Agent4, **2026-11-16 08:30 UTC**: full semantic review **PASS** for the
four new generic sources
[ProjectiveLift.lean](../../../lean/general/projective_cycle_realization/ProjectiveLift.lean),
[ProjectivePeriod.lean](../../../lean/general/projective_cycle_realization/ProjectivePeriod.lean),
[PositiveStateOrbit.lean](../../../lean/general/projective_cycle_realization/PositiveStateOrbit.lean)
and [PositiveStateRealization.lean](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
Their three inherited local dependencies were reviewed earlier.

All nine frozen files / seven Lean modules independently match manifest
SHA256 `f5e31e07539cff0911ce66592bb7686540e8c3a20108c32b28f367674b514230`
at **08:30:57.324666 UTC** in
[AGENT4_LEAN_MANIFEST_CHECK.json](AGENT4_LEAN_MANIFEST_CHECK.json).
The recorded final object time is 08:26:54.698523 UTC, with the three
standard axioms. No duplicate compilation was launched; parent owns
the independent fresh rebuild.

The scalar lift proves the exact raw recurrence is a positive scalar
multiple of the projective representatives at every time, with separate
positive gauges. Homogeneity cancels those scalars from scaled matrix
outputs. The exact original entry formula includes the phase gauge,
and the auxiliary vector has an arbitrary positive scalar factor times
the next/current representative ratio. Literal periodicity of that
auxiliary factor is not asserted.

The generic profile uses index zero for **previous** and index one for
**current**. Its seed is K diag(x1), start x1/x0. PositiveStateStep itself
is **current first**, exactly as in both interval checkers. The source
proves the index offset explicitly rather than silently switching pair
order. Its coordinate formula is `(c_j/c_anchor)D_anchor/D_j`, and
positive initial anchor coordinates equal to one keep every normalized
profile anchor one. The constructed positive phase gauge is S_anchor.

ProjectivePeriod identifies equal actual matrix phases with equal next
projective directions. Its period-iff theorem removes the first two
profile terms using a positive supplied period; no initial transient
is ignored without that step. Modular shift injection preserves the
pairwise distinct finite phase values. The positive-state wrapper then
equates every matrix-tail period with a normalized pair return time,
and transfers all current-phase separations to distinct original
matrix phases. With p>=2 it proves the least tail period is p and the
original matrices do not converge.

The matrix tail starts at the **first original update**, not at the
initial matrix. The exact input is K diag(current), and its valid
positive start is current/previous. No root is invented: positivity,
normalized anchors, exact pair return and any phase separation remain
explicit hypotheses. The theorem needs no permutation or kernel
covariance; equal-total probability marginals are supplied separately
by concrete interval packets when matching the original problem.

This completes the generic algebraic original-realization bridge.
Directed interval existence, interval-derivative correctness, concrete
packet literals and any stability/open-input result remain separate.
The validation packet 6dbedb74 has its independently audited analytic
interval binding in the separate
[periodic-state audit](../periodic_state_interval/AGENT4_AUDIT.md).
