# Agent4 full compact ten-by-six Lean audit

Recorded2026-11-16 09:38 UTC. **PASS** for the frozen unconditional
ten-by-six counterexample. The
[manifest](LEAN_SOURCE_MANIFEST.json), SHA256
`bcf3f75c80d84e9b286c0a21ae242d991ab8904710652c43c9da8c24a3854f09`,
pins31 Lean modules and38 files. All hashes match. Agent3's final top
object is09:35:49.601313 UTC, standard axioms only. Parent owns the fresh
independent rebuild; no duplicate compiler was invoked by this audit.

All nine concrete modules were read completely, with numeric arrays
checked by an independent parser. All22 generic dependency hashes equal
those in the independently audited frozen five-column base, whose full
calculus/rounding/original-realization semantics were already read.
The canonical31-module shell invocation and dependency ordering also
match the manifest. No generic or five-column source changed here.

The new generic
[literal auditor](../../../code/general/periodic_state_multiple_shooting/independent_lean_literal_audit.py)
imports no Lean generator/compiler, exporter or production checker.
It compared all4495 integer literals to the independently reconstructed
center56b324b1 and rounding6d99fce5 packets. Every900 selector-derived
Jacobian entries and every900 defect entries were independently recomputed.
The run passed09:37:51.695756–.771833 UTC; see
[AGENT4_LEAN_LITERAL_AUDIT.json](AGENT4_LEAN_LITERAL_AUDIT.json).
Arithmetic is exact unbounded integers/Fractions, with no SMT query.

The concrete types are Rows=Fin10, Cols=Fin6, Times=Fin6 and
Controls=Fin30. Coordinate5 is the fixed anchor. The selector indexing
is5t+j for j<5, with exact previous/current/next wraparound. Integer
checks prove positive physical data, r sum1, exact squared-current/previous
inputs, actual row-posterior numerators/denominators, positive P512/H
enclosures, signed64-bit p/w inequalities, all30 A calibrations, C/J/E
scales and all15 direction gaps. These finite checks use `decide +kernel`.

The generic rounding helpers are instantiated with actual ten-row,
six-column probability data. The selector-generic error is4delta+280epsilon,
and the proof pays the full thirty-control factor. Exact formal κ is
3378907/2441406250000, below1/2, at radius1e-20 and displacement bound1e-30.
The small Jacobian defect supplies C injectivity; no exact numerical
inverse or interval-existence premise is imported. The resulting zero
satisfies all six actual normalized Sinkhorn equations, by the proved
denominator and output factorizations in `CompactTenPhysical.lean`.

The final theorem realizes current-first states
`(phase_t, phase_(t−1))`, with time n mod6, through positive
`M=K diag(phase_0)` and `v=phase_0/phase_5`.
Its fixed r is a rational positive probability vector and c is exactly
uniform1/6. It proves six distinct actual matrix-tail phases, period6,
no smaller positive tail period and nonconvergence of the full original
matrix sequence. Actual M and the valid start depend on the proved real
shooting root.

The frozen base top does not formally assert rank6, ten distinct row
directions, compact shooting/state-root identity, stability or openness.
These are separate exact/analytic results; optional structural/lift
formal extensions are separately tracked. The older037d72 ten-row model
is not identified. No uniform row-marginal, all-start, rational-start,
integer-input or attracting-cycle conclusion is inferred. The reported
axioms are only `propext`, `Classical.choice`, `Quot.sound`.
