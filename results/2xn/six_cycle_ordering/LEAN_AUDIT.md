# Formal opposite-response inequality for a six-state search region

- Recorded UTC: 2026-11-16 02:54 UTC.
- Formalization/check interval: work on Section 7 began 2026-11-16 02:51 UTC; complete canonical local-source replay passed, confirmed 02:53:28 UTC. Final module events: 02:52:53–02:53:13 UTC. Earlier exploratory elaborations are not theorem results.
- Matrix size: arbitrary positive two-row finite column mixture `2 × n`, `n≥1`.
- Exact parameter region: arbitrary positive `a,b,c,d,e,f,rho`, arbitrary positive column ratios/masses; explicit `a<d`, `b<e`, `f<c`. Two opposite scalar updates suffice. No bounded box or mass normalization.
- Period: a necessary implication for an ordered six-state scalar search; only the two opposite phase equations are needed. No universal period-six exclusion.
- Solver/version: no SAT/UNSAT solver. Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Variables/assertions: no solver query; universal real theorem with arbitrary finite column families. Concrete solver metadata remains in the corresponding search reports.
- Precision: exact real order, rational identities and positive finite sums; no floating-point or interval premise.
- Verification state: complete Section 7 pointwise comparison and exact weighted-column implication `b*d*f²<a*e*c²`. Both printed axiom sets are exactly `{propext, Classical.choice, Quot.sound}`. Full earlier six-cycle temporal-order theorem remains analytically audited and Lean-pending.
- Independent semantic source audit by Agent 4: PASS at 2026-11-16 02:53:33 UTC, including signs/endpoints, all ratio comparisons, leading-product denominators and exact two-update interface.
- Initialization/actual-matrix interface: [TwoRowCycles.lean](../../../lean/2xn/row_ratio_reduction/TwoRowCycles.lean) already supplies these scalar equations from arbitrary positive actual projective cycles. The explicit three ordering assumptions remain premises here; no unproved global ordering reduction or scalar witness is asserted.

The [semantic explanation](../../../proofs/2xn/six_cycle_ordering/VERIFICATION.md) identifies exactly the certified part of the [analytic proof](../../../proofs/2xn/six_cycle_ordering/PROOF.md). The [source](../../../lean/2xn/six_cycle_ordering/SixResponseComparison.lean) and complete [checker](../../../code/2xn/six_cycle_ordering/check_lean.sh) bind the actual column equation convention. UTC execution provenance is in [AGENT3.md](../../general/provenance/AGENT3.md). No external reference supplies a mathematical premise.

The remaining product-asymmetric parameter region may still contain hypothetical cycles. This theorem is neither universal no-period-six nor global convergence.
