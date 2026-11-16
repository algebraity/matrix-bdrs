# Agent2 full arbitrary-profile gradient-rank formal audit

**2026-11-16 09:49 UTC — full source semantics: PASS.** Read all
of [PeriodicGradientRank.lean](../../../lean/mxn/periodic_gradient_rank/PeriodicGradientRank.lean)
and its inherited actual-denominator interface. The exact formal
scope matches the factorization/rank and oversized-minor baseline
of the analytic proof; no full-proof overclaim is made.

The source quantifies arbitrary positive K,r,c,z_t,q_t with actual
equations S_K(z_t)=lambda_t q_t and independently positive lambda_t.
It proves H=diag(1/c) K^T A diag(lambda), A_it=r_i/(Kz_t)_i,
then rankH<=rankK<=row count by finite matrix multiplication laws.
No recurrence, phase permutation, common gauge, equal totals or
numerical-rank premise is hidden. Relabeling q_t as the next phase
applies it to arbitrary actual periodic profiles.

Every selected k-square reciprocal minor with k greater than row
count vanishes: a nonzero determinant would force submatrix rank k,
contradicting the proved bound. Repeated selections are permitted.
The proof does not encode the denominator-cleared polynomial,
strict row convex hull, row-class coalescence, minimum rank three,
actual input construction or any sufficiency/convergence conclusion.
Those remain separately stated analytic or inherited interfaces.

All7 files/5 Lean modules matched manifest
`ab3e666ba9371b0c442a6d9e7cf386ec02a0366a7183a0d47ee976238fe4f9f4`
at **09:48:37.839727–09:48:37.840162 UTC**, recorded in
[AGENT2_LEAN_MANIFEST_REPLAY.json](AGENT2_LEAN_MANIFEST_REPLAY.json).
Agent3 reports a complete dependency replay with standard axioms.
No duplicate compiler was started for this source audit. Solver
and interval arithmetic are absent; all arithmetic and rank reasoning
are exact in Lean/mathlib.
