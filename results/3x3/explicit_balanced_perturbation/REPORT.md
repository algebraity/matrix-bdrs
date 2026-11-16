# Explicit full-rank balanced three-by-three all-start convergence

- Agents: quantitative route/constants by Agent 1; audit and
  safer final quantitative proof by Agent 2.
- Recorded: **2026-11-16 01:47:56 UTC**.
- Matrix: \(M_\epsilon=[[1,1+\epsilon,1],[1,1,5],[5,5,1]]\).
- Parameter region: **\(0<\epsilon\le10^{-10000}\)**.
- Marginals: **both uniform**, \(r=c=(1,1,1)/3\).
- Starts: every positive original initialization; in fact every
  positive cumulative-direction initial pair.
- Rank and cross-ratio: determinant \(24\epsilon>0\), maximum
  cross-ratio **exactly 25**.
- Period/solver/version/variables/assertions: not applicable;
  analytic convergence theorem with an explicit perturbation interval.
- Precision: exact real/rational inequalities and integer powers;
  no numerical experiment or floating-point inference.
- Verification: complete analytic proof; independent audit and
  full Lean verification pending.

[The full proof](../../../proofs/3x3/explicit_balanced_perturbation/PROOF.md)
quantifies the two-column base's uniform scalar energy decay,
compares perturbed and base log-state trajectories through time
4000, bounds the scaling fixed-point displacement, and verifies
entry into an explicit invariant local convergence basin.

This is an explicit full-rank balanced-marginal three-column
family outside the published uniform sufficient cross-ratio
region. The perturbation exponent is conservative; no practical
or optimal size claim is made. It does not settle every balanced
three-by-three matrix or improve a threshold that must hold for
every matrix and marginal vector.
