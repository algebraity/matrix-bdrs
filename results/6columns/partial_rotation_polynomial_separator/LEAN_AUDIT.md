# Four-moving/two-fixed profile exclusion

Agent3, **2026-11-16 05:37:53 UTC**. Started05:37:18UTC; final source
compiled05:37:39.901253UTC. Shape every positive m×6; period4;
q=(2^14,2^13,1,2^10,1,1), c uniform1/6, arbitrary positive r/gauges.
Lean4.35.0, exact arithmetic, standard three axioms. Solver, variables,
assertions and interval precision:N/A.

[FixedProfile6](../../../lean/6columns/partial_rotation_polynomial_separator/FixedProfile6.lean)
merges the two fixed input columns by addition, proves exact row and
gradient denominator relations, and binds the actual reduced equations
to the complete five-column polynomial exclusion. No proportionality,
covariance, equal-total or probability-row-mass premise is used.
See the [full verification](../../../proofs/5columns/partial_rotation_polynomial_separator/VERIFICATION.md)
and [frozen import closure](../../5columns/partial_rotation_polynomial_separator/LEAN_SOURCE_MANIFEST.json).
This excludes only this direction profile, not arbitrary six-column
four-cycles or convergence failures.
