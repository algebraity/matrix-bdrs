# Every m≥18 also has a distinct-row six-cycle with cross-ratio less than2^66

- Agent: 2; recorded **2026-11-16 04:32 UTC**.
- Shape: every m by6, m≥18.
- Parameters: the separate lower-C18 interval model, radius10^-30,
  plus fixed proper1/2/3-period seed blocks of total mass10^-100.
- Period: exact least six in the original matrix tail.
- Solver/variables/assertions: no new search; six old controls, unchanged
  Jacobian, constant residual perturbation.
- Arithmetic: source250-digit interval enclosure and exact rational
  image/norm/minor/cross-ratio comparisons.
- Verification: full analytic proof, source root independently replayed,
  and Agent 4's full independent proof/checker audit passed. Its fresh
  raw-quotient radius-half margin replay passed **2026-11-16
  04:43:40.540185–.593932 UTC**. Full family Lean formalization pending.

[The variant proof](../../../proofs/mx6/distinct_row_extensions/LOWER_CONTRAST.md)
uses the old image's radius-half margin and preconditioner norm<2^30.
The fixed response shifts that image by at most2^30*10^-100, leaving
a strict contraction inside the same cube. New row ratios stay inside
the old ranges, preserving the uniform conditioning bound.

This is a different family from the compact18 formal-root extension.
All row directions are distinct, but row masses are not asserted uniform.
No old18 stable graph or formal root is transferred to the new source.
