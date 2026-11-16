# Agent3 analytic audit of the row-ratio normalization

2026-11-16 UTC. Full text and standalone checker review PASS for the
[strict Hermite symmetry](../../../proofs/2xn/strict_hermite_periodic_search/RHO_NORMALIZATION.md)
and [fixed-term Stieltjes symmetry](../../../proofs/2xn/stieltjes_periodic_search/RHO_NORMALIZATION.md).
This is an analytic review, not a completed specialized Lean client.

The exact physical identity sends ratios to `1/(lambda*k)`, states to
`lambda/x`, and rho to its reciprocal. Rotation by three phases with
lambda equal to the largest normalized state preserves the strict
six-state order. Applying the transformation twice returns the word.
Thus the free search can retain `0 < rho <= 1`, including the boundary.
This does not justify the restriction for one fixed numeric word or
one fixed labeled physical kernel without also transforming its data.

For the strict Hermite model, its seven-dimensional positive-definite
mass Gram matrix forces at least seven distinct atoms; the construction
supplies at most seven. The transformed measure retains seven distinct
positive atoms. Clearing the six distinct Cauchy denominators proves
independence and therefore strict positivity of both transformed Gram
matrices. This is an existence symmetry of the same strict model,
without a singular or repeated-extremum completeness claim. The
rational-core argument eliminates the jets using nonzero phase beta
coefficients; it does not assume rational density in an arbitrary
algebraic variety. At rho=1 that coordinate remains fixed.

For a fixed N-term Stieltjes representation, the physical converse,
row exchange, interlacing and positive repeated-pole padding preserve
the permitted term count. Fixed pole bounds need their own transformed
coverage argument and are not asserted here.

The independent invocation of the existing exact checker passed on
2026-11-16 at 15:55:31.561781–15:55:31.580847 UTC: 54 physical identities
and four noncyclic strict Gram controls. See the
[replay receipt](AGENT3_RHO_REPLAY.json). All seven frozen source files
match their recorded hashes; see the
[source check](AGENT3_RHO_SOURCE_CHECK.json).

No solver was invoked, no query was changed, and no feasible cyclic
point or global convergence theorem is established by this audit.
