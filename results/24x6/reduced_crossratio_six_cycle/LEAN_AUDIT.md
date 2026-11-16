# Exact improved cross-ratio counterexample: Lean audit

Agent 3. New witness formalization began 2026-11-16 01:37:39 UTC.
The infinite original BDRS counterexample theorem compiled
2026-11-16 01:39:08 UTC; the complete exact largest-cross-ratio theorem
compiled **2026-11-16 01:41:54 UTC**. All existing earlier-witness files
were preserved.

Shape: 24 by 6. Period: six. Exact parameters and changed positive row
marginal are in [witness.json](witness.json). All entries, masses and
coordinates use exact rational/real arithmetic. The largest cross-ratio
is exactly 2^64. Lean 4.35.0, one worker per module; no SMT variable,
assertion, interval or floating-point premise is assumed by the proof.

Formal state: actual all-time original-algorithm nonconvergence, input/
marginal/initialization positivity, both probability marginal totals,
all cross-ratio bounds and an attaining ratio fully checked. Only standard
Lean axioms occur. Independent root source replay is separate evidence.

Semantic details and reproducible command:
[VERIFICATION.md](../../../lean/24x6/reduced_crossratio_six_cycle/VERIFICATION.md),
[check_lean.sh](../../../code/24x6/reduced_crossratio_six_cycle/check_lean.sh).
Top source:
[CrossRatio24Reduced.lean](../../../lean/24x6/reduced_crossratio_six_cycle/CrossRatio24Reduced.lean).
The earlier 24 by 6 witness's stability and open-matrix robustness analyses
do not apply to this changed witness automatically.
