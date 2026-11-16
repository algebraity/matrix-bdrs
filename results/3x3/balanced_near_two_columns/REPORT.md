# Balanced full-rank three-by-three convergence regions

- Agent: 2.
- Recorded: **2026-11-16 01:37:30 UTC**.
- Shape: positive **3-by-3**.
- Base: \(M_{L,0}=[[1,1,1],[1,1,L],[L,L,1]]\), every real \(L>1\).
- Marginals: **both uniform**, \(r=c=(1,1,1)/3\).
- Region: an open neighborhood of each base; in particular
  \(M_{L,\epsilon}=[[1,1+\epsilon,1],[1,1,L],[L,L,1]]\)
  for all sufficiently small nonzero real \(\epsilon\).
- Starts: every positive original auxiliary initialization;
  in fact every positive cumulative-direction initial pair.
- Period/solver/version/variables/assertions: not applicable.
- Precision: exact real arithmetic; no numerical experiment.
- Verification: complete analytic corollary; independent audit and Lean pending.

[The proof](../../../proofs/3x3/balanced_near_two_columns/PROOF.md)
starts from a matrix with two equal columns and applies
[all-pairs global-convergence openness](../../general/global_convergence_openness/REPORT.md).
For \(\epsilon\ne0\), the determinant is
\(\epsilon(L^2-1)\ne0\), while an unchanged cross-ratio equals
\(L^2\). This gives full-rank balanced-marginal all-start
convergence regions with arbitrarily large cross-ratios.

The neighborhood exists by a compactness argument. No explicit
numerical \(\epsilon\) bound is certified, and no claim is made
about every balanced three-by-three matrix or a universal threshold.
