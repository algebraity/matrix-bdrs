# Agent2 original seven-row certificate audit

**PASS, 2026-11-16 10:51:30–10:51:31 UTC.** Shape7×6, period6,
ten free CURRENT-first pair coordinates, final anchors one,
radius10^-20. Fixed exact parameters are in
[the certificate](interval_certificate.json), SHA256
`6c1a3d40db09839a0c45fac439caf5eb8cb75b7d4115cd280b0ee92c02863ab4`.
K/r/c are positive rational, both marginal totals are one and
c is uniform1/6. Row uniformity is not claimed.

[Raw quotient replay](AGENT2_RAW_REPLAY.json) passed
**10:51:30.745109–10:51:31.028103 UTC**;
[posterior replay](AGENT2_POSTERIOR_REPLAY.json) passed
**10:51:30.744190–10:51:30.960819 UTC**. Both independently
recompute physical denominators, positive box, exact C nonsingularity,
strict solver self-map/contraction and all fifteen phase gaps,
using250 directed decimal digits and mpmath1.4.1. No SMT solver
or assertion count is involved; the state has ten real controls.

[Exact structural replay](AGENT2_EXACT_MATRIX_CHECK.json),
**10:51:30.686749–10:51:30.823091 UTC**, proves rank6 and all21
row pairs using unbounded Fraction elimination, complete720-term
minor expansion and exact row minors.

[The full analytic application](../../../proofs/7x6/remove_row_6_from_compact_eight_six_cycle/PROOF.md)
constructs actual M=K diag(current), positive start=current/previous,
every original update, six distinct matrix-tail phases, least
period six and nonconvergence via the generic fully formal
realization. Positive column scaling transfers rank and row
distinctions to actual M. Input/start are real-root dependent,
not asserted rational or integer. No original/compact physical-model
identity, old stability or broader row-minimum claim is used.
Concrete literal root Lean is separately tracked.
