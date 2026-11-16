# Universal positive two-row period-four exclusion

- Recorded UTC: 2026-11-16 02:30 UTC.
- Formalization interval: positive-rational scalar properties and generic order proof began 2026-11-16 02:25 UTC; complete top theorem first successful check 2026-11-16 02:29:26–02:29:29 UTC. Earlier failed elaboration attempts are provenance, not accepted proofs.
- Matrix size: every `2 × n`, `n≥1`.
- Exact parameters/box: all strictly positive real matrix entries, row and column marginals, four direction vectors, and positive projective phase scalars. No bounded box, crossratio, amplitude, rank or marginal-total assumption.
- Period: four, allowing smaller repeated periods; conclusion forces a single projective direction.
- Solver/version: no SAT/UNSAT solver. Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Variables/assertions: not applicable; universal kernel-checked theorem.
- Precision: exact real finite sums, positive rational identities, and logarithmic derivatives/fixed-point bounds inherited from the locally certified two-column chain. No interval/numerical premise.
- Verification: complete actual-matrix theorem `BDRS.TwoRow.no_projective_four_cycle`, axiom set exactly `{propext, Classical.choice, Quot.sound}`. Generic scalar hypotheses and actual two-row reconstruction are all discharged formally.
- Canonical full source/dependency replay: PASS; final top module 2026-11-16 02:30:30–02:30:32 UTC. Independent semantic source audit by Agent 2 requested separately; its verdict is not a premise of kernel checking.
- Independent semantic source audit by Agent 2: PASS at 2026-11-16 02:33:58 UTC, including the complete arbitrary-matrix reduction, all four period-four modules, degenerate cases, and actual projective conclusion.
- Additional independent semantic source audit by Agent 4: PASS at 2026-11-16 02:34:39 UTC, including the entire actual two-row profile/reduction chain and final proportionality orientation.
- Reachability: excludes nonconstant period-four orbits anywhere in the positive projective state space, and therefore also from every positive original initialization. No reachability claim is inferred from a mere algebraic candidate.

The [semantic explanation](../../../proofs/2xn/no_period_four/VERIFICATION.md) connects the [full analytic proof](../../../proofs/2xn/no_period_four/PROOF.md) to the [formal top theorem](../../../lean/2xn/no_period_four/TwoRowNoPeriodFour.lean), [actual scalar identities](../../../lean/2xn/no_period_four/TwoRowProperties.lean), [diagonal fixed-point bridge](../../../lean/2xn/no_period_four/TwoRowDiagonal.lean), and [generic order proof](../../../lean/2xn/no_period_four/FourCycleOrder.lean). The complete [checker](../../../code/2xn/no_period_four/check_lean.sh) rebuilds the required actual two-row reduction and two-column calculus dependencies from local sources. UTC module events are in [AGENT3.md](../../general/provenance/AGENT3.md).

This result does not imply global two-row convergence or exclude higher-period/aperiodic failure. No outside reference is a mathematical premise.
