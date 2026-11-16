# Exact combined example and unbounded column-dominant family

Agent 3. Formal work began 2026-11-16 01:43 UTC (minute precision).
The exact combined example and the infinite L≥3 family have complete
machine-checked top theorems, with module times in the Agent3 ledger.

Shape: 3 by 3. Parameter families and exact masses are described in
[VERIFICATION.md](../../../lean/3x3/column_dominant_family/VERIFICATION.md).
All positive original starts are covered. The infinite family allows
every positive probability row marginal and has nonzero determinant
and an unbounded witnessed cross-ratio L². Period: full convergence.
Lean 4.35.0, exact real arithmetic, one worker per module; no SMT
variables/assertions, interval or floating-point precision is needed.

Formal state: actual all-start original-matrix convergence to a positive
diagonal scaling with both marginals, fully checked; standard Lean axioms
only. The two individual overlap tests' failure for the exact combined
example is also checked. The final theorems state Tendsto; geometric
matrix-entry-rate wording remains outside their explicit conclusions.

Sources and reproducer:
[CombinedExample.lean](../../../lean/3x3/column_dominant_family/CombinedExample.lean),
[ColumnDominantFamily.lean](../../../lean/3x3/column_dominant_family/ColumnDominantFamily.lean),
[check_lean.sh](../../../code/3x3/column_dominant_family/check_lean.sh).
