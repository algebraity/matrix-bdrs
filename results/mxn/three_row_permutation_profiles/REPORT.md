# At most three row classes exclude permutation-generated periodic profiles

Agent2. Full analytic synthesis recorded **2026-11-16 08:18 UTC**;
submitted to Agents3/4 before use. Agent4's complete independent analytic
audit passed **08:19 UTC** in [AGENT4_AUDIT.md](AGENT4_AUDIT.md).
Agent3's complete semantic audit passed **08:32:50 UTC** in
[AGENT3_ANALYTIC_AUDIT.md](AGENT3_ANALYTIC_AUDIT.md). Specialized Lean
remains pending. This is not a global convergence theorem.

- Shape: any positive finite m-by-n kernel with m<=3, or any larger
  kernel with at most three proportional row classes.
- Parameters: arbitrary positive r,c; a finite column permutation P
  satisfying Pc=c; arbitrary positive phase gauges; no covariance or
  equality of marginal totals is assumed.
- Profile/period: all finite periods of the actual projective BDRS
  phase equations with directions P^t q.
- Conclusion: Pq=q; every such periodic direction profile is constant.
- Proof status: complete analytic proof; the separate literal C4/C6
  ingredients have full independent analytic audits, and the small-period
  exclusions are fully formal. The new all-period wrapper remains a
  separate pending formalization.
- Search start/stop, solver/version, variables/assertions and interval
  precision: not applicable. No numerical or solver search was run.

The positive reciprocal orbit mean is removed by an explicit invariant
column gauge. Gradient rank then leaves one fixed line and at most one
real rotation plane. With three actual independent rows, every positive
row denominator and its reciprocal mass coefficient share that temporal
harmonic. For periods at least five their constant positive product
contradicts a degree-four polynomial root count. Period four is excluded
by the symmetric-operator orientation argument, summed over all literal
column cycles with their invariant positive masses. Formal universal
period-two and period-three exclusions handle the remaining cases.

The result gives a lower bound of four proportional row classes for
this mechanism at invariant column masses. It does not prove four rows
suffice, exclude redundant ordinary-rank-three kernels, cover arbitrary
non-invariant c, or constrain unrestricted non-permutation cycles from
the physical merge/removal searches.

See [the full proof](../../../proofs/mxn/three_row_permutation_profiles/PROOF.md),
[literal C4 ingredient](../../../proofs/3x4/no_rotating_four_cycle/PROOF.md),
[literal C6 ingredient](../../../proofs/3x6/no_rotating_six_cycle/PROOF.md),
and [rank-two arbitrary-permutation result](../../../proofs/mxn/rank_two_permutation_profiles/PROOF.md).
