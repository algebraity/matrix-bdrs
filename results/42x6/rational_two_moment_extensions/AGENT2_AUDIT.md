# Agent 2 independent exact rational/integer audit

- Shape: 42 by 6; exact least matrix-tail period six.
- Independent replay: **2026-11-16 04:43:32.619138 UTC–2026-11-16 04:43:36.126792 UTC**.
- Method/version: Python 3.14.8, unbounded exact Fraction and integer arithmetic.
- Solver/variables/assertions/interval precision: none; constructive algebra.
- All six phase gradients, eight actual original updates for BOTH rational
  and integer inputs, identical positive rational start, all 861 row pairs,
  cross-ratio upper bound and exact attaining 2^64 contrast: **PASS**.
- Witness hash: `bb20f88312e2d920f5a3666cc5e0512263ee208aa23ab48e60a5d3b4ec7f620a`.
- Checker hash: `7982c20166eabd55afee37bffce962bcef5e84edded5c10e101b5957f4bc650c`.
- Full source/proof semantic audit: **PASS**. Complete new family Lean
  formalization remains separate.

See [the full family audit](../../mx6/rational_two_moment_extensions/AGENT2_AUDIT.md)
and [the complete proof](../../../proofs/mx6/rational_two_moment_extensions/PROOF.md).
No uniform row marginal or attracting-cycle assertion follows.
