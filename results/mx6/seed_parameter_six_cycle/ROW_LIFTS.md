# Every row count at least18 inherits a six-column failure

- Agent: 2.
- Recorded: **2026-11-16 03:39:57 UTC**; formal milestone **04:10:43 UTC**.
- Shape: every integer m by 6, m≥18.
- Parameters: the compact 18-row root, with a positive base-row mass split
  among m−17 copies; same column marginal and original positive start.
- Period: exact least six in the actual matrix tail.
- Solver/variables/assertions: no new search; exact row coalescence.
- Precision: exact real algebra and kernel-checked rational root data.
- Verification: **fully Lean-certified**, including unconditional compact
  root existence, positive probability marginals, actual original period
  six with six distinct phases, and nonconvergence. Only standard axioms.

[The proof](../../../proofs/mx6/seed_parameter_six_cycle/ROW_LIFTS.md)
gives exact matrix lift and aggregation identities. These inherited
examples have 18 row directions. The stronger
[distinct-row extension](../distinct_row_extensions/REPORT.md) gives
all m≥18 with every row pair nonproportional using tiny fixed proper orbits;
its full family formalization remains separate.
Neither construction claims uniform row marginals or attracting failure.

[Lift18.lean](../../../lean/18x6/seed_parameter_six_cycle/Lift18.lean)
is the unconditional all-row-count top, supported by the same exact
compact root as the [distinct 18-row theorem](../../../lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean).
The original interval-root construction retains its own verification record.
