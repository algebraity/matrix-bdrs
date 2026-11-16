# Agent4 complete fixed-profile reciprocal-minor audit

Recorded2026-11-16 09:53 UTC. **PASS** after a full read of
[MINOR_ENCLOSURES.md](../../../proofs/mxn/periodic_gradient_rank/MINOR_ENCLOSURES.md)
and its complete Fraction auditor. Shape-specific inputs are compact
12×5,10×6 and9×6, each with six phases and control radius1e-20.
The basic rank/minor theorem is formal; this analytic enclosure interface
is separately exact-arithmetic verified. No solver query or search worker.

The proof multiplies reciprocal rows by fixed positive center entries.
Each determinant term contains exactly n−1 variable inverse controls
because the last coordinate is fixed to one. Their common lower/upper
bounds apply termwise, and the signed sum uses the correct endpoint on
each sign. Shared variables between terms do not invalidate that outer
enclosure. The selected phase0 center multiplier is a constant even if
phase0 is not among the selected columns.

The independent
[integer auditor](../../../code/mxn/periodic_gradient_rank/independent_phase_minor_audit.py)
imports none of the original checker, exporter, interval or numerical-rank
code. It clears each reciprocal row to positive integers and computes
permutation sign using cycle count, rather than inversion count. For
radius a/b, its lower and upper sign numerators are
`P*(b−a)^(n−1)−N*(b+a)^(n−1)` and
`P*(b+a)^(n−1)−N*(b−a)^(n−1)`.
Their signs are proved by exact unbounded integer comparisons. Only
afterward does it apply the alternative positive row-scale factor to
match every original Fraction endpoint exactly.

All2160 signed terms across eight complete minors passed:

- Compact12×5: all six five-phase minors positive, full rank5 throughout
  the cube;09:53:08.582406–.607199 UTC,
  [AGENT4_PHASE_RANK_CHECK.json](../../12x5/compact_state_six_cycle/AGENT4_PHASE_RANK_CHECK.json).
- Compact10×6: the full six-phase minor negative, full rank6 throughout
  the cube;09:53:08.583207–.607488 UTC,
  [AGENT4_PHASE_RANK_CHECK.json](../../10x6/compact_state_six_cycle/AGENT4_PHASE_RANK_CHECK.json).
- Compact9×6: the full six-phase minor negative, full rank6 throughout
  the cube;09:53:08.586902–.608574 UTC,
  [AGENT4_PHASE_RANK_CHECK.json](../../9x6/compact_state_six_cycle/AGENT4_PHASE_RANK_CHECK.json).

The source hashes and all row scales, integer sums and strict sign
numerators are saved in those records. Each exact shooting root lies
in its respective certified cube. The arbitrary-positive-image rank
theorem then forces at least5,6,6 positive proportional row classes
for any positive kernel realizing those same respective profiles with
any fixed positive marginals and arbitrary positive phase gauges.
Positive representative rescalings or column recentering preserve rank.

No root existence follows from this enclosure alone, and no rank of an
unknown nearby root is inferred merely from rounded-center rank. A
different profile can have smaller reciprocal rank; a row-deletion path
may move toward that locus. There is no universal minimum-row theorem,
small-row endpoint, generic convergence statement or new production
constraint in this audit. Specialized enclosure/literal Lean binding
remains separate from the formal abstract rank baseline.
