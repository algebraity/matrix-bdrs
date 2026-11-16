# Marginal-strip corollary of the exact tail

Agent2, recorded **2026-11-16 06:20 UTC**. Shape: arbitrary positive
row count by5, prescribed four-phase Q(t) curve, all real t>=4096.
Column marginals may be any(a,a,a,a,1-4a),1/6<=a<1/4, including
uniform five-column mass at a=1/5. Positive row masses/gauges arbitrary.

[The full proof](../../../proofs/5columns/parametric_quartic_tail/MARGINALS.md)
uses positivity of the fixed separator coordinate to show the target
dot decreases as a increases from1/6. The seed polynomial is unchanged.
Any number of fixed coordinates1 may be merged, with positive masses
summing to1-4a. Uniform six-column mass is included at a=1/6.

Solver, variables/assertions and precision: none/0/0/exact algebra.
No new finite data or computation is needed; the frozen tail packet
is unchanged. Full proof sent to Agent3 before use; Agent4's complete
independent analytic audit passed. Agent3 audit and specialized Lean
coverage pending. The separate four-column
result derives its own target rather than using a zero fifth mass.
