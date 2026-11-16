# Exact generic coefficient rule and one certified period-six exclusion

- Recorded UTC: 2026-11-16 02:38 UTC.
- Formal check interval: concrete example first compile 2026-11-16 02:36:37–02:36:41 UTC; canonical full source rebuild final module 02:37:46–02:37:49 UTC, PASS.
- Matrix size: arbitrary positive two-row column mixture `2 × n`, `n≥1`; exact scalar orbit data prescribed as below.
- Exact parameters: `x=(1,2,8,32,16,4)`, `rho=1`, separator `y₀=0`, `y=(0,0,1,0,0,-1)`; arbitrary positive real column ratios and masses, without a total-mass normalization premise. The full rational certificate is [period_six_example.json](period_six_example.json).
- Period: six, fixed scalar states only.
- Verification engine/version: Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. Z3 search proposed the certificate; no solver verdict is a premise of the formal proof. Original finite-sweep solver metadata remains in [REPORT.md](REPORT.md).
- Variables/assertions: no Lean-side solver query; thirteen exact polynomial coefficients are kernel checked. The generic theorem quantifies every positive finite column family.
- Precision: exact integer/rational polynomial arithmetic and exact real inequalities; no floating point, root isolation, or interval tolerance.
- Verification state: complete `exact_polynomial_identity` and `no_positive_columns`, plus the generic coefficient rule in the two-row reduction, with precisely `{propext, Classical.choice, Quot.sound}`.
- Independent semantic source audit by Agent 4: PASS at 2026-11-16 02:39:05 UTC; response convention, all thirteen coefficients, sign hypotheses and universal finite-column-mixture conclusion match the frozen data.
- Reachability/scope: excludes these fixed scalar data even without requiring valid-start reachability. The [actual projective-cycle bridge](../../../lean/2xn/row_ratio_reduction/TwoRowCycles.lean) separately proves the scalar equations necessary for actual positive two-row cycles. No matrix SAT witness or global convergence result is inferred.

The [semantic explanation](../../../proofs/2xn/coefficient_cycle_exclusions/VERIFICATION.md) connects the [generic analytic proof](../../../proofs/2xn/coefficient_cycle_exclusions/PROOF.md), [finite exact certificate](period_six_example.json), [formal example](../../../lean/2xn/coefficient_cycle_exclusions/PeriodSixSeparator.lean), and [generic coefficient interface](../../../lean/2xn/row_ratio_reduction/ColumnEquations.lean). Full local-source build: [check_lean.sh](../../../code/2xn/coefficient_cycle_exclusions/check_lean.sh). UTC provenance: [AGENT3.md](../../general/provenance/AGENT3.md).

Only this frozen example and the generic rule are presently Lean-bound. The 600 finite query outcomes are not a theorem over all scalar states, and no universal period-six or global two-row convergence claim is made.
