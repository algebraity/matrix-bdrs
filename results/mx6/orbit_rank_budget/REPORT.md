# Rank budget explains the 24-row basis and the difficulty of 18

- Discovery: Agent 1; analytic audit and full proof: Agent 2.
- Recorded: **2026-11-16 03:03 UTC**.
- Shape: positive six-column rotation constructions, row orbits of least
  length **1, 2, 3 or 6**, with equal mass within each orbit.
- Parameters: every positive fixed input and positive orbit seed;
  exact real vectors, no numerical search box.
- Period: structural interpolation for a proposed rotating six-cycle.
- Solver/version/variables/assertions: not applicable.
- Precision: exact finite-dimensional linear algebra and positivity.
- Verification: full analytic proof; full Lean verification pending.
- Scope: **a method limitation, not an impossibility theorem for 18 rows**.

[The proof](../../../proofs/mx6/orbit_rank_budget/PROOF.md)
shows that all proper-period responses lie in a four-dimensional
space. A rank-six basis needs at least two genuine length-six
blocks. Its necessary row costs are:

| Full length-six blocks in a six-column basis | Minimum necessary row cost |
| --- | --- |
| 2 | 21 |
| 3 | 24 |
| 4 | 27 |
| 5 | 31 |
| 6 | 36 |

The known 24-row pattern is `(6,6,6,3,2,1)`; the cheapest allowable
full-rank pattern is `(6,6,3,3,2,1)`, total 21, without a feasibility
claim. An 18-row example must satisfy tuned lower-rank compatibility,
for instance with three full blocks or the mixed pattern
`(6,6,3,2,1)`. Every hypothetical rotating example with at most
20 rows compresses to at most five independent response blocks.

Update **2026-11-16 03:39:57 UTC**: the separate [18-row construction](../../18x6/seed_parameter_six_cycle/REPORT.md)
now realizes three full six-row blocks by tuning seeds and q. The bound21
remains a limitation of rank-six response bases, not a lower bound on
actual failure dimensions.
