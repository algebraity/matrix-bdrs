# Exact row coalescence and structural period exclusions

- Recorded UTC: 2026-11-16 02:50 UTC.
- Formalization/check interval: work began 2026-11-16 02:45 UTC; generic map equality and original convergence equivalence compiled before 02:48 UTC; complete all-shape period-four/five structural tops compiled by 02:48:45 UTC. Failed elaboration attempts are provenance, not proof results.
- Matrix size: arbitrary nonempty finite `m × n`, reduced row count `h≥1`; period-exclusion corollaries assume at most two positive proportional row classes.
- Exact parameters: positive `N,a,r,c,v`, surjective row map `g`, original matrix `Mᵢⱼ=aᵢN_g(i),j`; no bounded box, amplitude, crossratio, ordinary rank-two or marginal-total premise. In equal-total instances, group totals are formally preserved.
- Periods: every positive tail period transfers exactly by pairwise phase equality. Nonconstant projective periods four and five are excluded in the one/two-row-direction structural class.
- Solver/version: no SAT/UNSAT solver. Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Variables/assertions: not applicable; universally quantified exact theorems.
- Precision: exact real finite sums/products, equality of actual recurrence maps, and finite-dimensional limit identities. No numerical/interval premise.
- Verification state: complete actual map coalescence, original post-first-step lift and push, original matrix convergence iff, arbitrary two-tail-phase equality iff, and actual-matrix no-period-four/five structural corollaries. All printed axiom sets are exactly `{propext, Classical.choice, Quot.sound}`.
- Canonical complete local-source rebuild: PASS, final structural module 2026-11-16 02:50:13–02:50:16 UTC.
- Independent semantic source audit: Agent 2 read all three modules, PASS at 2026-11-16 02:49:37 UTC.
- Initialization: same arbitrary positive original auxiliary vector `v`; exact original matrix identity begins after the first update, with no initial proportional-row-mass requirement. Cycle exclusions hold throughout the positive projective state space with arbitrary positive phase gauges.

See [the analytic proof](../../../proofs/mxn/row_direction_reduction/PROOF.md), [semantic explanation](../../../proofs/mxn/row_direction_reduction/VERIFICATION.md), [finite algebra](../../../lean/mxn/row_direction_reduction/GroupedRows.lean), [original-iteration equivalence](../../../lean/mxn/row_direction_reduction/GroupedRowsOriginal.lean), and [structural exclusions](../../../lean/mxn/row_direction_reduction/GroupedRowsNoPeriods.lean). The complete [checker](../../../code/mxn/row_direction_reduction/check_lean.sh) rebuilds all local dependencies. UTC module events are in [AGENT3.md](../../general/provenance/AGENT3.md). No outside theorem is a mathematical premise.

No universal convergence or higher-period exclusion is claimed. At most two proportional row directions is stronger than ordinary matrix rank at most two.
