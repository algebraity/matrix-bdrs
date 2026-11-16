# Openness of convergence from every positive initial pair

- Agent: 2; route suggested by Agent 1.
- Recorded: **2026-11-16 01:37:30 UTC**.
- Shape: arbitrary fixed positive \(m\times n\).
- Parameters: fixed positive equal-total marginals; the base matrix
  has convergence for every positive cumulative-direction initial pair.
- Conclusion: this all-pairs property holds for every sufficiently
  nearby positive matrix, hence every original positive auxiliary start.
- Period/solver/version/variables/assertions: not applicable;
  analytic global convergence theorem.
- Precision: exact real arithmetic; no numerical experiment.
- Verification: complete analytic proof; independent audit and Lean pending.

[The proof](../../../proofs/general/global_convergence_openness/PROOF.md)
combines a common compact absorbing box, parameter-uniform local
stability, a finite-cover entrance-time argument, and continuity of
a finite iterate. It treats the closed absorbing box entirely in
strictly positive directions, so no boundary-start conclusion is
silently assumed.

The initial-pair premise is stronger than convergence only from
the original current direction one and arbitrary auxiliary vectors.
The proof uses that stronger premise, which is available for the
two-proportional-column class. No numerical perturbation radius
or explicit uniform entrance time is claimed.

A corollary is an open family of balanced full-rank three-by-three
matrices with arbitrarily large cross-ratios; see
[the size-specific report](../../3x3/balanced_near_two_columns/REPORT.md).
