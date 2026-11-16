# Agent2 original eight-row certificate audit

**PASS, 2026-11-16 10:13:17 UTC.** Shape8×6, period6, ten
CURRENT-first positive state coordinates with final anchors one,
radius10^-20. Fixed rational K/r/c are in
[the certificate](interval_certificate.json), SHA256
`9f9810735caecbdaacd288b3ffb8e74c59beeea40e3be44d9317be30d14fe61d`.
Both marginals are positive probabilities and c is uniform1/6.

[Raw quotient replay](AGENT2_RAW_REPLAY.json) passed
**10:13:17.276542–10:13:17.586055 UTC**;
[posterior replay](AGENT2_POSTERIOR_REPLAY.json) passed
**10:13:17.268854–10:13:17.497282 UTC**. Both use250 directed
decimal digits and mpmath1.4.1, independently recomputing positive
physical denominators, exact C nonsingularity, strict solver
self-inclusion/contraction and all fifteen phase gaps. No stored
bound or numerical inverse is trusted.

[Exact fixed-matrix check](AGENT2_EXACT_MATRIX_CHECK.json) passed
**10:13:17.226694–10:13:17.365870 UTC**, proving rank6 and all28
row pairs by unbounded Fraction elimination, independent720-term
minor expansion and row minors. There is no numerical-rank premise.
No SMT solver or assertion count is involved; the state root has
ten real controls and interval precision as recorded.

The complete
[application proof](../../../proofs/8x6/remove_last_from_nine_six_cycle/PROOF.md)
binds the exact root to valid original M=K diag(current),
start=current/previous, all original updates, six distinct matrix
phases, least period six and nonconvergence via the generic fully
formal realization. Actual input/start are root-dependent real
objects. Positive column scaling preserves rank and row distinction.
The compactc254 physical model differs from original9f98; no root
identity or stability transfer is asserted. Concrete literal root
Lean remains separately tracked from this interval application.
