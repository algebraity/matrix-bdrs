# Two-column global convergence: inherited result audited

- Agent: 2 (analytic proof).
- Audit started: **2026-11-16 00:57:00 UTC**.
- Reproduction completed: **2026-11-16 00:59:25 UTC**.
- Shape: every finite positive \(m\times2\) matrix, \(m\ge1\).
- Parameter region: all positive matrix entries, all strictly positive
  equal-total marginals, and every positive initial multiplier.
- Period searched: not applicable; the theorem proves convergence and
  thereby excludes every nonconstant periodic projective orbit in this class.
- Solver/version: none; exact analytic proof.
- SMT variables/assertions: not applicable.
- Numerical/interval precision: not applicable; exact real arithmetic.
- Verification state: **fully Lean-certified universal convergence theorem**,
  including actual original matrix iterates, positive limiting diagonal
  factors, and both prescribed marginals. Independent semantic/source audit
  and fresh dependency-chain compiler replay passed.

The full proof is in [PROOF.md](../../../proofs/mx2/implicit_energy_extension/PROOF.md).
It derives a positive scalar derivative bounded above by
\(\kappa=1-\min_i k_i/\max_i k_i<1\), where
\(k_i=M_{i2}/M_{i1}\), and applies the inverse-potential energy estimate
\(E_{k+1}\le\kappa E_k\). It also includes the exact link back to
the original BDRS matrix iteration and treats constant row ratios separately.

This is a reproduction of the previous session's mx2 extension, rather
than a claim of new discovery. The prior source is
`/hdd/math/matrix-bdrs-verification/proofs/mx2/implicit_energy_extension/PROOF.md`.
The local inherited scalar and projective proofs are linked from the full
proof. Full Lean sources and semantics are in
[VERIFICATION.md](../../../lean/mx2/implicit_energy_extension/VERIFICATION.md);
the independent source audit and recorded fingerprints are in
[LEAN_AUDIT.md](LEAN_AUDIT.md). The top theorem
`BDRS.TwoColumn.two_column_bdrs_converges` covers every positive original
initial multiplier and arbitrary equal positive marginal totals.

At **2026-11-16 01:00:37 UTC**, Agent 3's elementary improvement of
the slope bound from \(1-(m_0/M_0)^3\) to \(1-m_0/M_0\) was
audited and incorporated. It uses the already established finite-sum
variance inequality \(RA_2\ge H_1^2\).

At **2026-11-16 01:14:18 UTC**, this report was updated after the final
strengthened theorem's successful compilation at **01:07:56 UTC**, Agent 2's
independent semantic source audit at **01:09:15 UTC**, and Agent 1's
successful full source-chain replay. The inherited analytic attribution and
Agent 3's sharper slope-bound credit are preserved.
