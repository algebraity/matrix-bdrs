# A full-rank 3-by-3 family converges with arbitrarily large cross-ratios

- Agent: 2.
- Derived from global overlap criterion: **2026-11-16 01:11:17 UTC** onward.
- Writeup recorded: **2026-11-16 01:14:05 UTC**.
- Matrix: \(M_L=[[1,1,1],[L,1,1],[1,L,1]]\), real \(L\ge5\).
- Row marginals: \(((L^2-2)/L^2,1/L^2,1/L^2)\).
- Column marginals: every positive three-vector of total one.
- Starts: every positive original auxiliary initialization.
- Period: all periods excluded by global convergence.
- Solver/version, SMT variables/assertions: not applicable.
- Precision: exact real arithmetic; no numerical experiment.
- Verification: **full universal family convergence Lean-certified**,
  with actual original matrix iterates, all positive starts and column
  marginals, positive limiting factors, and both exact marginals.
  The explicit sharper geometric matrix-rate conclusion remains analytic.

[The proof](../../../proofs/3x3/dominant_row_family/PROOF.md)
uses a globally valid log-Sinkhorn contraction bound
\(\kappa_L=2L/(L^2+2L-2)<1/3\). The resulting BDRS geometric
factor is \(\kappa_L+\sqrt{\kappa_L^2+\kappa_L}<1\).
These matrices have rank three, three distinct column directions,
and largest cross-ratio exactly \(L^2\), which is unbounded.

The exact instance \(L=5\), \(r=(23,1,1)/25\), has largest
cross-ratio 25 and \(\kappa=10/33\). It therefore lies outside
the published uniform sufficient region \(K<7+4\sqrt3\), while
converging from every positive start for all allowed column masses.
The family fixes row masses as a function of \(L\); it does not
prove universal convergence for arbitrary 3-by-3 matrices and marginals.

The analytic dependency is the
[general marginal-overlap theorem](../../general/marginal_overlap_convergence/REPORT.md),
whose complete convergence formalization is now checked. See
[the family semantic verification](../../../lean/3x3/dominant_row_family/VERIFICATION.md)
and [independent audit](LEAN_AUDIT.md). The family theorem
`BDRS.DominantRowFamily.family_converges` quantifies over every real
\(L\ge5\), every positive column mass vector of total one, and
every positive original auxiliary initialization. The determinant
formula and an explicit cross-ratio equal to \(L^2\) are also formalized.
Agent 1's independent full source-chain replay passed; this status
was recorded **2026-11-16 01:32:03 UTC**. No literature-priority
claim is made.
