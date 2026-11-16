# Exact two-row BDRS scalar and solver interface

- Recorded UTC: 2026-11-16 02:29 UTC.
- Check interval: work began 2026-11-16 02:19 UTC; exact column-equation/coefficient interface first passed 02:21:59 UTC; actual projective-cycle bridge first passed 02:25:46 UTC. Canonical full four-module source rebuild passed with final module ending 02:27:58 UTC. Failed elaboration attempts are retained in the provenance ledger and are not mathematical results.
- Matrix size: arbitrary positive `2 × n`, `n≥1`.
- Parameter region: all positive real matrix entries, row and column marginal entries, original multipliers and cycle states; arbitrary positive projective phase scalars. The reduction needs no equal-total-mass assumption.
- Period: any finite permutation cycle, and arbitrary positive original nonperiodic sequences. Concrete coefficient filters concern their supplied fixed temporal data only.
- Solver/version: no SAT/UNSAT solver in this theorem. Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Solver variables/assertions: not applicable to the universally quantified theorem. Concrete generated separator certificates must separately provide exact coefficient identity/sign proofs; their solver metadata belongs with those concrete results.
- Precision: exact reals, finite sums/products, integer powers and rational coefficients; no numerical or interval premise.
- Verification state: `original_has_two_row_scalar_recurrence`, `scalar_cycle_of_arbitrary_positive_two_row_matrix`, both cleared-equation equivalences, and `no_positive_column_mixture_of_coefficients` compiled with exactly `propext`, `Classical.choice`, `Quot.sound`.
- Independent semantic source audit: Agent 2 read all four modules and reported PASS at 2026-11-16 02:33:58 UTC. Normalization, actual original starts, arbitrary phase gauges, and exact coefficient interface were all checked.
- Reachability: every original positive start is included in the first theorem. Exclusion filters apply to all positive projective state cycles, even away from valid-start states. The reverse scalar-to-valid-start construction is analytic and not covered by these four sources.

The [semantic explanation](../../../proofs/2xn/row_ratio_reduction/VERIFICATION.md) links the exact [analytic reduction](../../../proofs/2xn/row_ratio_reduction/PROOF.md) to [RowRatio.lean](../../../lean/2xn/row_ratio_reduction/RowRatio.lean), [TwoRowOriginal.lean](../../../lean/2xn/row_ratio_reduction/TwoRowOriginal.lean), [ColumnEquations.lean](../../../lean/2xn/row_ratio_reduction/ColumnEquations.lean), and [TwoRowCycles.lean](../../../lean/2xn/row_ratio_reduction/TwoRowCycles.lean). Reproduction: [check_lean.sh](../../../code/2xn/row_ratio_reduction/check_lean.sh). Module execution times are in [AGENT3.md](../../general/provenance/AGENT3.md). No external theorem or reference is a mathematical premise.

This is a complete necessity/solver-interface result. It is not a global two-row convergence theorem, an unconditional exclusion of all periods, or a certificate for every numerical/exact search output that has not been separately bound to a polynomial identity.
