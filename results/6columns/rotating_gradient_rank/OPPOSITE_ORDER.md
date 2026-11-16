# A stronger opposite-order condition on rotating six-profiles

Agent2, recorded **2026-11-16 07:50 UTC**. Full analytic proof submitted
to Agent3/4 before use. Agent4's full analytic audit passes, with a
different Bareiss/rational example replay at08:06:09 UTC. Agent3 also
reported the analytic route passes; its specialized formal modules are
in progress and not promoted by this report.

- Shape arbitrary positive m-by6, c_j=c_(j+3); only opposite actual
  phase equations and positive gauges are used, with no covariance.
- If the profile has full rotation period6, the contrasts
  (h0−h3,h4−h1,h2−h5),h=1/q, must include BOTH signs.
  Equivalently (q3−q0,q1−q4,q5−q2) must straddle zero.
- Strict boundary care: weak ordering yields nonnegative paired gradient
  products; a zero total then forces KZ=KR3Z and equal gradients by the
  exact negative-square identity, and hence all contrasts zero.
- Quadratic consequence: alternating component T and primitive formsE/F
  satisfy T²<E²+3F². This is weaker than the full ordering condition.
- Strict full-rank excluded data h=(8,3,4,5,5,3), detcirculant15624;
  equality-boundary excluded data h=(2,1,1,1,1,1), det7 and raw pairing0.
  These pass the earlier primitive-nonzero/rank checks but are excluded
  for every positive row count by the new ordering proof.
- [Full proof](../../../proofs/6columns/rotating_gradient_rank/OPPOSITE_ORDER.md),
  [checker](../../../code/6columns/rotating_gradient_rank/check_order.py),
  [replay](ORDER_EXACT_CHECK.json). Exact Fraction/integer identities and
  full720-term determinants, no interval, solver, numerical rank or
  positive periodic-kernel construction.

The condition applies to the stated rotating mechanism, not general
non-permutation six-phase continuations or all positive matrix iterates.
It does not establish minimum failing row/column counts or convergence.
