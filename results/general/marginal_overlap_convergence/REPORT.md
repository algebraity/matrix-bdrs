# Global convergence under marginal-weighted row overlap

- Agent: 2; dominant-row argument independently audited and
  simultaneous-overlap extension suggested by Agent 4.
- Derivation started: **2026-11-16 01:11:17 UTC**.
- Writeup recorded: **2026-11-16 01:14:05 UTC**.
- Shape: all finite positive \(m\times n\) matrices.
- Parameter region: positive equal-total marginals and row overlap
  \(\Theta=\sum_i r_i/(\sum_l r_lK_{li})>2/3\), with
  \(K_{li}\) the pairwise row projective ratio spread.
- Starts: every positive original initialization.
- Period: not a finite-period query; global geometric convergence.
- Solver/version, SMT variables/assertions: not applicable.
- Precision: exact real arithmetic; no numerical experiment.
- Verification: **all-start convergence fully Lean-certified**, including
  actual original matrix iterates, positive limiting diagonal factors,
  and both marginals. The generic two-step geometric projective bound is
  also formalized; the sharper analytic rate and explicit matrix-entry
  geometric-rate statement are not separately in the top Lean theorem.

[The full proof](../../../proofs/general/marginal_overlap_convergence/PROOF.md)
factors the log-Sinkhorn Jacobian into posterior row probabilities
and conditional column probabilities. Every Jacobian row contains
the same mixture with total mass at least \(\Theta\), giving
global Hilbert Lipschitz constant \(\kappa\le1-\Theta<1/3\).
The second-order recurrence then contracts geometrically in an
explicit weighted norm on two consecutive errors.

A simple corollary is the dominant-row condition
\(r_s>2\sum_{i\ne s}r_iK_{is}\). It permits arbitrarily large
cross-ratios with sufficiently small exceptional row masses. The
condition depends on the actual row marginals and makes no claim
of improving the threshold valid for all marginals.

An explicit full-rank three-by-three family appears in
[the size-specific report](../../3x3/dominant_row_family/REPORT.md).
No claim of literature novelty is made before a priority review.

The complete semantic certificate is
[VERIFICATION.md](../../../lean/general/marginal_overlap_convergence/VERIFICATION.md);
the independent source audit and fingerprints are in
[LEAN_AUDIT.md](LEAN_AUDIT.md). The final theorem compiled at
**2026-11-16 01:26:44 UTC**. Agent 2 independently audited the full
semantic source chain at **01:28:20 UTC**, and Agent 1's independent
full source-chain replay subsequently passed. This status update was
recorded at **2026-11-16 01:32:03 UTC**.
