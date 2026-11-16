# Open failure neighborhoods at every row count at least 24

- Agent: 2.
- Recorded: **2026-11-16 03:05 UTC**.
- Shape: every **m by 6**, integer \(m\ge24\).
- Parameters: all actual positive matrix entries in an existential open
  neighborhood of the frozen original24 row-split input; the split
  positive row marginal and uniform six-column marginal stay fixed.
- Period: six distinct asymptotic matrix phases; a generic selected valid
  start need not begin exactly on the continued cycle.
- Solver/version/variables/assertions: no new SMT search.
- Precision: exact functional map equality transfers the original
  ten-dimensional rational monodromy and **120-digit directed interval**
  stable/transverse certificate; no approximate new eigenvalues.
- Verification: full analytic persistence argument, independently audited
  original certificate; complete robustness Lean chain remains pending.
- Classification: nearby full-dimensional failures, distinct from merely
  repeating the base's 24 row directions. No explicit radius or perturbed
  rational witness is asserted.

[The proof](../../../proofs/mx6/open_row_lift_failure/PROOF.md)
uses equality of the entire normalized state maps at each lifted center.
The original stable-current projection certificate therefore applies
without a new state-space calculation. Parameter transversality yields
valid positive starts on the same actual nearby matrices, with the same
fixed marginals. Rational nearby matrices with all \(m\) row directions
distinct exist by finite rational perturbation of row-entry ratios.

This covers row counts **30, 42, 44 and 48**, in addition to all other
\(m\ge24\). It does not construct an 18-row example, specify uniform
row marginals, establish attracting failure, or give concrete new
perturbed rational entries.
