# Independent complete eleven-row cycle audit

Agent4, **2026-11-16 08:58:54 UTC**. Full size-specific proof review, both directed
implementations, and exact data/provenance/rank checks: **PASS**.
The result is a positive11-by6 actual input with fixed positive rational
probability marginals, uniform c=1/6, and a valid positive auxiliary
start whose matrix tail has least period six. The concrete literal
interval/root Lean binding remains separate from the complete generic
formal original-realization theorem.

Certificate SHA256 `38b5d808418ac8d87e9668477e28228a7c57c515d087a17dae5ba4d5feb86849`; completed trace
SHA256 `210e59847b6912aa7562639207e5c4c4643b54df79dd645470c4906d96eaf552`. This is a separate fixed-data/root
model; no old source identity or stability is transferred.

The [raw replay](AGENT4_RAW_REPLAY.json) passed at
**2026-11-16T08:53:39.431027+00:00–2026-11-16T08:53:39.800804+00:00**. The independent
[posterior replay](AGENT4_POSTERIOR_REPLAY.json) passed at
**2026-11-16T08:53:39.445340+00:00–2026-11-16T08:53:39.700844+00:00**. Both use250 directed
decimal digits, mpmath1.4.1, ten current-first/previous-second
coordinates, radius10^-20, exact rational preconditioner nonsingularity,
strict Newton contraction/inclusion and all fifteen phase-pair gaps.
The contraction certifies the equation root, not dynamical attraction.

The [exact independent data check](AGENT4_EXACT_DATA_CHECK.json)
passed **2026-11-16T08:57:09.428596+00:00–2026-11-16T08:57:09.436287+00:00**. It checks the
runtime/model hashes f01b3b8d/5ccd48cd, retained eleven rows, deleted one
row, exact t=1 and actual discarded probability zero. Every frozen
kernel/marginal entry matches the emitted fixed-data candidate. Current
and previous candidates are positive six-vectors with final entry one;
the certificate instead solves for the true ten-coordinate state root.
All kernel rows and row probabilities are positive and normalized;
row probabilities are nonuniform.

An independent integer row-scaled Bareiss determinant of the first six
rows is nonzero, complementing the separate720-term Leibniz check.
Every one of55 row pairs has an exact nonzero two-column minor. Thus
rank K=6 and eleven row directions are distinct. Positive column
recentring to actual M preserves both properties without substituting
an approximate root. The reusable finite checker is
[independent_data_audit.py](../../../code/11x6/periodic_state_audit/independent_data_audit.py).

The full [size-specific proof](../../../proofs/11x6/remove_small_block_row_six_cycle/PROOF.md)
was read in every section. The exact state residual, interval Banach
argument, last-coordinate convention and identification of previous
with phase5 match both replay implementations. With exact current u
and previous v, the actual input is M=K diag(u) and the valid start is
u/v. The generic all-time theorem gives six distinct matrix phases
from update one onward and nonconvergence, allowing auxiliary scalar
drift. Actual M/start are generally root-dependent reals.

Exact row/column subdivisions give positive-marginal lifts at all
m>=11,n>=6, with repeated directions allowed. No full literal Lean
claim for this new family, uniform row masses, attraction, openness,
minimum shape or smaller-row endpoint is made. No SMT query or
additional numerical worker was created by this audit. The
[generic interval proof](../../../proofs/general/periodic_state_interval/PROOF.md)
and [generic formal scope](../../general/projective_cycle_realization/AGENT4_LEAN_AUDIT.md)
remain separately recorded.
