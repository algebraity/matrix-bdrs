# Row-rank constraints on 18-by-6 constructions

- Recorded: **2026-11-16 03:03 UTC**.
- Agents: 1 rank-budget observation and nonlinear searches;
  2 analytic proof; 3 pending formal binding.
- Shape: **18 by 6**, rotation-orbit construction with positive seeds,
  positive block masses, uniform within-orbit masses, and the target
  rotating six-cycle direction variables.
- Current status: a separate [18-row construction](../seed_parameter_six_cycle/REPORT.md)
  now has a complete unconditional Lean proof, independently rebuilt,
  including all 18 distinct row directions. This rank theorem never
  asserted impossibility.
- Solver/version/variables/assertions: not applicable to this analytic record;
  numeric/solver campaigns have separate reports.
- Precision: exact finite-dimensional algebra.
- Verification: full analytic rank-budget proof, Lean pending.

The [rank-budget theorem](../../../proofs/mx6/orbit_rank_budget/PROOF.md)
precludes a rank-six orbit-response matrix within 18 rows. It does
not preclude lower-rank interpolation with specially tuned seeds
and directions. Any successful instance compresses to at most five
independent blocks without increasing its row count.

The three-full-six-row-block pattern is feasible and fully formal.
The mixed `(6,6,3,2,1)` pattern remains an unsuccessful numerical
template; it retains five response columns. The new
[all-m≥18 lifts](../../../proofs/18x6/seed_parameter_six_cycle/VERIFICATION.md)
now cover every larger row count, with possible proportional rows.

Update **2026-11-16 03:39:57 UTC**: the three-full-block pattern was later
certified by nonlinear tuning. Its block-response matrix remains rank
at most three; the six-control Jacobian is invertible because seed
parameters supply the missing directions.
