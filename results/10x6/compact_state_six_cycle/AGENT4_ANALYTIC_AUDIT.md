# Agent4 complete compact ten-row analytic audit

Recorded2026-11-16 09:34 UTC. **PASS** after reading in full all three
new analytic texts:
[PROOF.md](../../../proofs/10x6/compact_state_six_cycle/PROOF.md),
[MODEL_IDENTITY.md](../../../proofs/10x6/compact_state_six_cycle/MODEL_IDENTITY.md),
[ROOT_IDENTITY.md](../../../proofs/10x6/compact_state_six_cycle/ROOT_IDENTITY.md).
The finite independent data work is detailed in
[AGENT4_SHOOTING_AUDIT.md](AGENT4_SHOOTING_AUDIT.md).

The exact model uses normalized actual outputs and thirty multiplicative
controls, with the sixth coordinate fixed to one in each of six phases.
The row posterior factorization of actual denominators and the column
posterior factorization of the actual gradient are exact. Thus the zero
of F is a zero of the actual six phase equations, including phase5→0;
the rounded phase centers themselves are not assumed to be a cycle.
The current/previous/next derivative signs are2b,−b,−identity, with the
calibration A on the first two blocks only.

The actual dyadic center matrices have Cnorm below64 and defect below
1e-14, as stated. Both sharper facts were separately compared using the
independently reconstructed rational norm values. The coarser center-entry
error and8000r variation require the full thirty-column sum. The displayed
κ3378907/2441406250000 and strict self-map bounds agree with exact rational
arithmetic. The proof derives C invertibility from the small defect and
then a true F zero from the solver contraction. The quantitative distance
from one is less than2e-30. This argument does not need an interval-library
premise or an exact numerical inverse.

All15 direction pairs are separated on the entire control cube.
The original input and start use the same root, with positive
`M=K diag(x^0)` and `v=x^0/x^5`. The scalar lift and all-time actual
matrix formula agree with the fully formal generic realization theorem.
The six distinct normalized right factors imply distinct actual matrix
phases by positivity of every K entry. Exact tail period6, least positive
tail period6 and nonconvergence follow. Rank6 and all45 nonproportional
row pairs were also independently checked; positive column scaling
preserves them for this M. See
[AGENT4_COMPACT_MATRIX_CHECK.json](AGENT4_COMPACT_MATRIX_CHECK.json).

The root-identity bridge includes a necessary quantitative inclusion,
rather than using common parameters alone. All ten phase0/5-to-pair-center
ratios are within1±1e-38, and controls within2e-30 put the exact periodic
pair strictly inside the compact state certificate's1e-20 uniqueness
cube. These finite comparisons passed09:31:54.201060–.211839 UTC in
[AGENT4_ROOT_IDENTITY_CHECK.json](AGENT4_ROOT_IDENTITY_CHECK.json).
The separately replayed actual return-map uniqueness therefore identifies
only the compact52ee/92e2 shooting and state roots. It identifies their
original input/start as well. The older037d72 model has different physical
data and is not included.

Positive row/column subdivisions give the stated analytic larger-shape
family with suitable positive marginals and possible repeated directions.
No smaller five-column endpoint, uniform row-marginal assertion,
stability/openness, rational original input or rational start follows.
Concrete Lean literal/root binding is tracked independently; generic
calculus and realization formal coverage is not itself advertised as a
literal ten-row counterexample.
