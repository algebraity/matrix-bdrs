# A primitive reciprocal component is necessary at uniform c

Agent2. Recorded **2026-11-16 07:33 UTC**, full analytic proof submitted
to Agent3/4 before use. Independent review and Lean binding are pending.

- Shape arbitrary positive m-by6; uniform positive column masses;
  full literal rotated six-direction profile. No kernel covariance.
- New necessary condition, with h=1/q:
  `(2h0+h1−h2−2h3−h4+h5)^2+(h1+h2−h4−h5)^2>0`.
  It excludes every reciprocal profile in V2+V3, regardless of row count.
- Proof: actual phase Euler identities force the same positive gauge;
  phases0/3 then contradict the exact negative-square gradient identity
  if the three opposite parity contrasts of h are equal and nonzero.
  Zero contrast reduces to period3 and cannot be full period6.
- Explicit excluded rank-four full-period example:
  h=(7,2,4,5,4,2), q=(1/7,1/2,1/4,1/5,1/4,1/2).
  Rank alone would allow four independent rows; this stronger condition
  excludes that profile for any positive row kernel at uniform c.
- [Full proof](../../../proofs/6columns/rotating_gradient_rank/PRIMITIVE_COMPONENT.md)
  and [exact example checker](../../../code/6columns/rotating_gradient_rank/check_primitive.py).
  Exact unbounded Fraction arithmetic; no interval or SMT premise.
  Solver variables/assertions none, an analytic constraint and rational
  finite-identity replay rather than a numerical query.
- [Replay](PRIMITIVE_EXACT_CHECK.json) records exact UTC start/stop and
  source hash. No positive matrix, general period-six exclusion, universal
  minimum row/column theorem, or nonuniform-c result follows.

The earlier covariance-based proper-row-orbit theorem forces its
reciprocal target into V2+V3 when no full row orbit is used. The new
proof takes that profile condition directly and obtains the required
phase-gradient relation from actual cycle equations, extending it to
kernels with arbitrary row directions and symmetries.

Agent4 independently audited the full uniform proof at07:34 UTC.
A [fully written half-turn-marginal extension](../../../proofs/6columns/rotating_gradient_rank/HALF_TURN_MARGINALS.md)
permits three unequal positive opposite marginal pairs and needs only
phases0/3. Agent2's complete extension audit passed07:41 UTC;
[record](AGENT2_HALF_TURN_AUDIT.md). Agent3/Lean status remains separate.

Formal baseline complete07:49:06.336881 UTC: half-turn-invariant c,
independent positive opposite-phase gauges, proper-contrast forcing
half-turn invariance, E²+F²>0 client and stated concrete profile exclusion.
[Source audit](AGENT2_PRIMITIVE_LEAN_AUDIT.md), all eight frozen files match.
The stronger ordering/amplitude theorem remains separate.
