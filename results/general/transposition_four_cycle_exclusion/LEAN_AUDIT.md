# Single-transposition half-period four-cycle exclusion

- Recorded UTC: 2026-11-16 02:17 UTC.
- Formalization/check interval: first equality module run 2026-11-16 02:13:33–02:13:36 UTC; complete top theorem first successful run 2026-11-16 02:16:30–02:16:33 UTC. Earlier failed elaboration attempts in the provenance ledger are not verification results.
- Matrix size: arbitrary nonempty finite `m × n`, with `n ≥ 2` enforced by distinct exchanged columns.
- Exact parameters: every strictly positive real matrix `K`, row marginal `r`, column marginal `c`, positive anchors `a,b`, and positive phase scalars, satisfying the explicit matrix/row/column transposition symmetry identities. No bounded parameter box and no marginal-total constraint.
- Period investigated: four, with anchors `(a,b,P a,P b)` for one column transposition `P`.
- Solver and version: no SAT/UNSAT solver. Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Number of solver variables/assertions: not applicable; universally quantified kernel-checked real theorems.
- Precision: exact real identities, finite sums, logarithmic inequalities, and rational constants. No interval arithmetic.
- Verification status: complete formal theorem `BDRS.TranspositionFour.no_transposition_four_cycle`; actual matrix symmetry, Jensen equality, output equality, and period-two connection are all formalized. Top axiom set is exactly `{propext, Classical.choice, Quot.sound}`.
- Canonical full dependency/source replay: PASS, final top module 2026-11-16 02:17:26–02:17:31 UTC. Independent semantic audit of all three new sources by Agent 4: PASS at 02:17 UTC. Full Lean-tree scan for unfinished proofs/custom axioms/`native_decide` returned no matches at 02:17:40 UTC.
- Initialization/reachability: the exclusion applies to every positive state in this pattern, hence also to any valid-start orbit exhibiting it. No valid-start reachability hypothesis is required.

The [semantic explanation](../../../proofs/general/transposition_four_cycle_exclusion/VERIFICATION.md) gives the precise match to the [analytic proof](../../../proofs/general/transposition_four_cycle_exclusion/PROOF.md). Sources are [OutputLogEquality.lean](../../../lean/general/transposition_four_cycle_exclusion/OutputLogEquality.lean), [SwapSymmetry.lean](../../../lean/general/transposition_four_cycle_exclusion/SwapSymmetry.lean), and [TranspositionFour.lean](../../../lean/general/transposition_four_cycle_exclusion/TranspositionFour.lean). The complete reproducible source build is [check_lean.sh](../../../code/general/transposition_four_cycle_exclusion/check_lean.sh); timestamped module executions are in [AGENT3.md](../provenance/AGENT3.md). No external reference is a mathematical premise.

The theorem concludes that both anchors are fixed by the transposition and are positively proportional. It does not prove universal period-four exclusion, a result for several simultaneous swaps, or global convergence.
