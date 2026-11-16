# Agent4 independent complete orientation audit

Recorded2026-11-16 09:25 UTC. **PASS** for the complete
[anti-half-turn orientation proof](../../../proofs/6columns/rotating_gradient_rank/ANTI_HALF_TURN_ORIENTATION.md)
and its finite exact certificate. Six positive coordinates, constant
opposite sums, no matrix-orbit query; solver variables/assertions0.

All four proof sections and the original checker were read in full.
The sorted cyclic orientations and the two exterior-gap orders exhaust
the admissible domain, including ties. Their common base is strictly
positive; both interior gaps are nonnegative. The two square anchors
give strictness whenever the interior gaps are not both zero. Equality
therefore means the profile has period at most two.

An independent implementation
[independent_orientation_audit.py](../../../code/6columns/rotating_gradient_rank/independent_orientation_audit.py)
imports none of the original checker or its cyclic numerator formula.
It substitutes the six actual half-coordinates directly into
`Σ_j (h_(j+1)−h_(j−1))*h_(j+2)*Π_(k≠j+1) h_k²` and expands only linear
factors. Since the actual coordinates are twice these half-coordinates,
the original degree-twelve numerator scales by2^12; the stored normalized
N coefficients equal the negatives of the direct half-coordinate
numerator coefficients. This gives an independent route to every
coefficient, bypassing the three-variable formula for N.

The complete comparison passed09:24:39.289582–.321246 UTC: all1176
coefficients,294 per branch, minimum1, degree12 and both coefficient2
anchors. See [AGENT4_ORIENTATION_INDEPENDENT_REPLAY.json](AGENT4_ORIENTATION_INDEPENDENT_REPLAY.json).
The frozen packet SHA256 is
`7b255b8bff9f76b11287b94e55e17bd8202ec06794caf03f17ec263b1e870f61`.
All arithmetic is exact unbounded integer arithmetic; no samples,
floating-point calculation, solver or external theorem is used.

This proves the universal skew sign and full equality case described in
the analytic proof. Its matrix application needs the separate exact
row-space hypotheses; no generic four-row or unrestricted rank-four
cycle exclusion is inferred. Specialized Lean coverage is separate.
