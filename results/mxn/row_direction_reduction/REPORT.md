# Proportional-row coalescence preserves the exact BDRS map

- Agent: 2.
- Recorded: **2026-11-16 02:44 UTC**.
- Formal verification refreshed: **2026-11-16 02:53 UTC**.
- Shape: all positive **m by n** with a specified finite partition
  into proportional-row classes.
- Parameters: arbitrary positive entries, row factors and equal-total
  positive marginals; no cross-ratio bound or numerical box.
- Period: exact reduction for every period; excludes periods four
  and five when at most two row classes occur.
- Verification engine: Lean 4.35.0; no SAT/UNSAT solver or solver
  variables/assertions.
- Precision: exact finite real algebra; no numerical premise.
- Verification: **complete actual-matrix Lean chain**, including exact
  Sinkhorn map equality, original post-first-step lift/push, convergence
  equivalence, pairwise tail-phase equality equivalence, and no-period-four/
  five for at most two proportional row directions (rank-one included).
  Canonical source replay passed **02:50:13–02:50:16 UTC**; independent
  semantic audit by Agent 2 passed **02:49:37 UTC** and root's independent
  full source replay also passed. Every printed axiom set is exactly
  `propext`, `Classical.choice`, `Quot.sound`.

[The proof](../../../proofs/mxn/row_direction_reduction/PROOF.md)
coalesces proportional rows by summing their prescribed masses.
It leaves the entire cumulative-column Sinkhorn map unchanged,
and lifts every actual matrix iterate after the first update by
the row proportions \(r_i/R_{g(i)}\). The lift has an exact
linear left inverse, so convergence and nonconstant least period
are equivalent for the reduced and expanded instances.

This extends the two-row period-four/five exclusions to arbitrarily
many rows in at most two proportionality classes. It is a structural
reduction, not a transpose argument or an all-rank-two convergence theorem.

The [semantic verification](../../../proofs/mxn/row_direction_reduction/VERIFICATION.md),
[Lean audit](LEAN_AUDIT.md), [three formal sources](../../../lean/mxn/row_direction_reduction/GroupedRowsNoPeriods.lean),
and [frozen SHA256 manifest](source_fingerprints.json) bind the exact scope.
Reproduce the full chain with
`bash code/mxn/row_direction_reduction/check_lean.sh`.
