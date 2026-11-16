# Combined row and column overlap gives global convergence

Agent 2 supplied the column-overlap idea during 2026-11-16
01:16–01:18 UTC; Agent 4 audited and wrote the combined theorem
starting 01:19:24 UTC. Exact writeup completion is in provenance.

**Mathematical result:** define
\(\Theta_r=\sum_i r_i/(\sum_l r_lK^r_{li})\) and
\(\Theta_c=\sum_h c_h/(\sum_jc_j(K^c_{jh})^2)\), using the
pairwise row/column ratio spreads. If
\((1-\Theta_r)(1-\Theta_c)<1/3\), every positive BDRS initialization
converges geometrically. In particular \(\Theta_c>2/3\) works for
every positive row marginal.

* Size/region: arbitrary finite strictly positive rectangular matrices,
  positive equal-total marginals satisfying the stated inequality.
* Period: no orbit query; all positive starting state pairs, with an
  unrestricted finite prefix before entering an explicit input box.
* Solver/version and variables/assertions: none; exact analytic proof.
* Precision: exact real arithmetic. Rational examples use exact Python
  3.14.8 fractions; no floating-point or interval claims.
* Verification: full written derivation and matrix-iteration bridge;
  independent analytic audit by Agent 2 passed
  2026-11-16 01:26:02 UTC. The full original-matrix Lean theorem
  `BDRS.ColumnOverlap.combined_overlap_bdrs_converges` compiled01:42:27 UTC.
* Scope: sufficient marginal-dependent convergence condition, not a
  universal threshold improvement or universal three-column convergence.

[Proof](../../../proofs/general/column_overlap_convergence/PROOF.md).
[Three-column corollaries](../../../proofs/3x3/column_dominant_family/PROOF.md).
Complete formal scope and reproducer: [VERIFICATION.md](../../../lean/general/column_overlap_convergence/VERIFICATION.md) and [LEAN_AUDIT.md](LEAN_AUDIT.md). The formal top returns actual Tendsto, positive factors and both marginals; an explicit geometric matrix-entry rate is not separately stated. The analytic rate proof retains its own scope. The newer [hybrid criterion](../hybrid_overlap_convergence/REPORT.md) strengthens this sufficient condition.
