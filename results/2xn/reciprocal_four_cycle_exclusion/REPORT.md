# Symmetry-constrained four-cycle exclusion for two rows

- Agent: 2.
- Recorded: **2026-11-16 01:35:11 UTC**.
- Shape: positive \(2\times n\), arbitrary finite \(n\ge1\).
- Parameters: equal row masses, positive column masses paired by
  \(k_{\pi(j)}=1/k_j\), \(c_{\pi(j)}=c_j\).
- Period: four, with scalar row-ratio symmetry
  \((a,b,1/a,1/b)\).
- Solver/version, SMT variables/assertions: not applicable;
  exact analytic proof.
- Precision: exact real arithmetic; no numerical experiment.
- Verification: full analytic proof, Lean pending.
- Conclusion: the only such positive orbit has \(a=b=1\).

[The proof](../../../proofs/2xn/reciprocal_four_cycle_exclusion/PROOF.md)
uses a nonnegative-factor identity for the two-row rational
recurrence. It excludes this symmetry family for all positive
parameters and every column count. It is a restricted period
exclusion, not a proof of universal two-row convergence or an
exclusion of every period-four orbit.
