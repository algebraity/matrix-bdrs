# Agent2 nine-by-six certificate application audit

**PASS, 2026-11-16 09:41:24 UTC.** Shape9×6, period6, ten free
CURRENT-first pair coordinates, last anchors one, radius10^-20.
The exact parameter data are K,r,c and pair centers in
[the frozen certificate](interval_certificate.json), SHA256
`701820a0b0531560a2479f563356fcce49ded18e88563d6a1b252585b63a5ffe`.
The fixed marginals are positive rational probabilities and c=1/6.

The full generic raw quotient checker passed
**09:41:24.303875–09:41:24.637350 UTC** and the independent posterior
checker passed **09:41:24.305729–09:41:24.544600 UTC**, at250 directed
decimal digits with mpmath1.4.1. They recompute physical positive
denominators, exact C nonsingularity, strict self-inclusion/contraction
and all fifteen phase gaps. See
[raw](AGENT2_RAW_REPLAY.json) and
[posterior](AGENT2_POSTERIOR_REPLAY.json) records.

[Exact matrix replay](AGENT2_EXACT_MATRIX_CHECK.json)
**09:41:24.238050–09:41:24.374771 UTC** proves rank6 by rational
elimination and an independent720-term determinant, and all36 row
pairs by exact minors. There is no approximate root-rank inference.
No SMT solver was used; the state root has ten real controls, no
solver assertion count, and interval arithmetic as specified above.

The complete
[size-specific analytic proof](../../../proofs/9x6/remove_last_from_ten_six_cycle/PROOF.md)
binds the checked root to the fully formal
[original realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean):
M=K diag(current), positive auxiliary start=current/previous,
all original updates, six distinct matrix phases, least period six
and nonconvergence. Positive column recentering preserves rank and
all row distinctions. The root-dependent actual input/start are not
claimed rational. This original7018 physical model is distinct
from the newly rounded compact nine-row model. No stability or old
root identity is transferred. Concrete root Lean closure is tracked
separately; no numerical search trace is used as a correctness premise.
