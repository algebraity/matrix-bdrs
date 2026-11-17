# Actual convergence on the aligned three-class rank-two family

The [complete theorem](../../../proofs/general/rank_two_arc_reflection/ARC_MINIMUM_CONVERGENCE.md)
proves convergence of the SAME original BDRS matrices from every
positive auxiliary start for a positive rank-two kernel whose
three-class column-arc minimum is its balanced ordinary fixed point.
The prescribed positive row/column marginals can have any common
total. Contrast is unrestricted within this aligned class.

The new step is a global bound for the actual mixed-row diagonal.
The logarithmic derivatives of its two positive coefficient sums
are convex averages of the same posterior averages in `[0,1]`.
This gives the endpoint derivative bound `1-l/b`; it does not
replace the mixed-row response by a two-row formula. Alignment
then decreases the same arc speed, and the inverse-diagonal
strongly convex potential gives geometric decay of the actual
arc-pair energy. The general-shape cumulative-factor completion
retains the original matrix, auxiliary start and marginal total.

The [explicit uniform 3-by-3 application](../../../proofs/3x3/symmetric_rank_two_convergence/PROOF.md)
has largest cross-ratio `M^2` for every real `M>1`, and actual limit
`K_M/(9a)`, where `a=(M+1)/2`.

The [exact fixed calibration](../../3x3/symmetric_rank_two_convergence/exact_check.json)
passed at 2026-11-16 20:20:06 UTC. It checks 11 symbolic identities,
eight fixed rational models, 56 extended-chart derivative/speed
controls by two rational derivative formulas, 20 literal original
updates with all cumulative factors, four scalar-prefix identities,
and six exact symmetric-family rank/contrast/limit calculations.
The models include five actual rows, repeated column classes and
a common marginal total `7/3`. No solver, quadrature, approximate
logarithm, root solve, orbit search or compiler is used.

The [source manifest](../../3x3/symmetric_rank_two_convergence/SOURCE_MANIFEST.json)
pins the proof, actual checker and receipt. Independent review
records are separate. The first calibration attempt used longer
exact prefixes, was stopped by its author with actual exit 130
before any completion receipt, and is preserved with its executed
source under `.work/agent4-rank-two-prefix-control-initial-20261116-2019`.
The successful checker explicitly bounds its finite prefix depth;
the convergence proof does not use a finite-orbit test.

This is a complete analytic all-start theorem on a specified class.
It proves neither unrestricted rank-two nor general rank-three
`3-by-3`, `3-by-n` or `m-by-3` convergence. A specialized Lean
binding is not asserted. No production query or README is changed.
