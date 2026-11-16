# Universal positive two-row period-five exclusion

- Recorded UTC: 2026-11-16 02:37 UTC.
- Formalization interval: work on the reciprocal/diagonal and extremum lemmas began 2026-11-16 02:31 UTC; first complete top check 2026-11-16 02:35:27–02:35:30 UTC. Failed elaboration attempts are retained as provenance, not accepted results.
- Matrix size: every `2 × n`, `n≥1`.
- Exact parameters/box: all strictly positive real matrix entries, positive row and column marginals, five positive directions and arbitrary positive projective phase gauges. No amplitude, crossratio, rank, equal-total or initialization restriction.
- Period investigated: five; conclusion forces all phases proportional, including repeated-phase cases.
- Solver/version: no SAT/UNSAT solver. Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Solver variables/assertions: not applicable; universally quantified kernel theorem.
- Precision: exact positive real/rational arithmetic, finite sums/products and the certified transposed two-column logarithmic derivative bridge. No numerical or interval premise.
- Verification status: complete actual-matrix `BDRS.TwoRow.no_projective_five_cycle`, standard axiom set exactly `{propext, Classical.choice, Quot.sound}`. No residual abstract order, reciprocal, fixed-point or reachability premise.
- Canonical full source/dependency replay: PASS, final top module 2026-11-16 02:36:41–02:36:44 UTC. Full Lean-tree scan for unfinished proofs, custom axioms and `native_decide` returned no matches at 02:37:21 UTC. Source SHA256 manifest frozen at that time.
- Independent source semantic audit: Agent 2, all four modules, PASS at 2026-11-16 02:36 UTC.
- Additional independent source semantic audit: Agent 4, all four modules, PASS at 2026-11-16 02:39:05 UTC, including weak/degenerate cases, reciprocal phases and the actual-matrix top theorem.
- Reachability: the exclusion holds throughout positive projective state space and therefore from every valid positive original start. It is stronger than a particular initialization exclusion.

See [the semantic explanation](../../../proofs/2xn/no_period_five/VERIFICATION.md), [analytic proof](../../../proofs/2xn/no_period_five/PROOF.md), [generic extremum argument](../../../lean/2xn/no_period_five/FiveCycleOrder.lean), [reciprocal and monotonicity identities](../../../lean/2xn/no_period_five/TwoRowReciprocal.lean), [all extremum/time rotations](../../../lean/2xn/no_period_five/TwoRowFiveOrder.lean), and [actual-matrix top theorem](../../../lean/2xn/no_period_five/TwoRowNoPeriodFive.lean). Full source build: [check_lean.sh](../../../code/2xn/no_period_five/check_lean.sh). UTC execution ledger: [AGENT3.md](../../general/provenance/AGENT3.md). No outside reference supplies a mathematical premise.

No global two-row convergence theorem is claimed. Periods at least six and nonperiodic failure remain outside this result.
