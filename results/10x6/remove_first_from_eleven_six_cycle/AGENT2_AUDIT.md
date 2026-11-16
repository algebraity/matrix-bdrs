# Agent2 separate ten-by-six certificate application audit

**PASS, 2026-11-16 09:41:24 UTC.** Shape10×6, period6, ten free
CURRENT-first pair coordinates, final anchors one, radius10^-20.
The exact fixed parameters are those in
[the certificate](interval_certificate.json), SHA256
`e7fec73112ea0a31b6a246a807d8a3c151595f512322f25cd9ae6d9cf2a72b02`.
K,r,c are positive rational, sum r=sum c=1 and c=1/6.

[Raw quotient replay](AGENT2_RAW_REPLAY.json) passed
**09:41:24.320447–09:41:24.674066 UTC**;
[posterior replay](AGENT2_POSTERIOR_REPLAY.json) passed
**09:41:24.303934–09:41:24.566577 UTC**. Both use250 directed decimal
digits and mpmath1.4.1, independently recomputing every interval
physical derivative, strict preconditioned self-map/contraction,
positive box, exact C nonsingularity and all fifteen phase gaps.

[The exact fixed-K audit](AGENT2_EXACT_MATRIX_CHECK.json),
**09:41:24.247673–09:41:24.382220 UTC**, proves rank6 by elimination
and complete720-term minor expansion and all45 nonproportional row
pairs by exact minors. Arithmetic for these structural checks is
unbounded integers/Fractions. No SMT solver or assertion count is
involved in these checks.

[The full application proof](../../../proofs/10x6/remove_first_from_eleven_six_cycle/PROOF.md)
supplies actual positive M/start, all original updates, six distinct
matrix phases, least period six and nonconvergence using the
[generic formal realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
The actual M inherits full rank and all ten row directions by positive
column scaling. This is separate fixed data from both037d72 and
compact92e2. The new original9×6 endpoint is also separate. No real
root-dependent M/start rationality, stability or cross-model identity
is asserted; specialized root Lean status remains separate.
