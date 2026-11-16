# Valid original realization of a hypothetical scalar periodic failure

- Recorded UTC: 2026-11-16 02:44 UTC.
- Formalization/check interval: projective injectivity began 2026-11-16 02:40 UTC; complete positive scalar recurrence/original nonconvergence theorem compiled 02:42 UTC; final equal-total/no-distinct-ratio-premise wrapper compiled 02:43 UTC. Exact canonical replay events are in the provenance ledger.
- Matrix size: arbitrary `2 × n`, `n≥1`; scalar nonconstancy automatically forces at least two distinct column ratios.
- Parameter region: arbitrary positive real column ratios and masses, positive row-mass ratio, every positive nonconstant scalar periodic solution. The theorem constructs the actual positive matrix, positive multiplier and equal-total row marginals explicitly in its proof.
- Period: every positive integer `p`, conditional on a nonconstant positive `p`-periodic scalar solution of the exact recurrence. No such solution is asserted to exist.
- Solver/version: no SAT/UNSAT solver. Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Solver variables/assertions: not applicable; universal conditional real theorem.
- Precision: exact finite positive real algebra and integer periodicity; no floating point, interval or root enclosure.
- Verification state: complete `scalar_cycle_implies_original_problem_failure` and its explicit-seed bridge, each with exactly `{propext, Classical.choice, Quot.sound}`.
- Canonical complete local-source replay: PASS, final equal-total wrapper module 2026-11-16 02:44:43–02:44:46 UTC. Source fingerprints frozen at 02:44:46 UTC. Independent semantic source audit requested from Agent 2.
- Independent semantic source audit by Agent 2: PASS at 2026-11-16 02:45:04 UTC, all three sources, including the actual seed, R2 matrix nonconvergence, automatic distinct ratios and equal-total wrapper.
- Initialization: the output input/multiplier is a valid positive original BDRS start, not merely a state-space cycle. Equal marginal totals and the prescribed row ratio are proved. The conclusion is nonconvergence of actual matrix iterates.

The [full proof](../../../proofs/2xn/scalar_cycle_realization/PROOF.md) and [semantic explanation](../../../proofs/2xn/scalar_cycle_realization/VERIFICATION.md) link [profile injectivity](../../../lean/2xn/scalar_cycle_realization/TwoRowProfileInjectivity.lean), [exact recurrence/original realization](../../../lean/2xn/scalar_cycle_realization/TwoRowRealization.lean), and [equal-total problem wrapper](../../../lean/2xn/scalar_cycle_realization/TwoRowProblemRealization.lean). The [checker](../../../code/2xn/scalar_cycle_realization/check_lean.sh) rebuilds all local dependencies. UTC provenance is in [AGENT3.md](../../general/provenance/AGENT3.md). No outside reference supplies a mathematical premise.

This completes the converse of the previously certified scalar necessity interface. It is not a SAT claim, a newly found periodic failure, or a global convergence theorem.
