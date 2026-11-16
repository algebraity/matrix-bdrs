# Complete opposite-order source audit

Agent4, **2026-11-16 08:13 UTC**: full semantic review **PASS** for
[OppositeOrderAlgebra6.lean](../../../lean/6columns/rotating_gradient_rank/OppositeOrderAlgebra6.lean),
[OppositeOrder6.lean](../../../lean/6columns/rotating_gradient_rank/OppositeOrder6.lean)
and [OppositeOrderConsequences6.lean](../../../lean/6columns/rotating_gradient_rank/OppositeOrderConsequences6.lean),
including their newly compiled generic GradientEquality dependency.
The previously audited primitive sources and dynamics dependencies
retain their frozen hashes.

All 12 frozen files / 10 Lean modules match manifest SHA256
`132a3e33303f1dfd3730de2b8907685faad8c2230da484e8d4d841aa054aa437`
at **08:13:19.974264 UTC**, recorded in
[AGENT4_ORDER_MANIFEST_CHECK.json](AGENT4_ORDER_MANIFEST_CHECK.json).
The compiled final object is dated 08:06:00.866329 UTC, standard three
axioms. Parent owns the independent fresh rebuild; none was duplicated
by this audit. Its isolated fresh rebuild passed at
**08:14:06.396745 UTC**, with all 12 frozen hashes matching.

The algebra module orders positive fractions in the correct direction
for each of the three opposite pairs. Its scaled-value equality uses
the positive sum of h to identify independent gauges, without an
unnecessary Euler premise. The half-turn changes all three contrast
signs as required by the nonpositive-cone reduction.

The actual Sinkhorn module reconstructs gradients as c_j h_j/lambda and
c_j h_(j+3)/mu. Half-turn-invariant c yields the paired positive factor
`1/lambda+1/mu`. The three nonnegative coordinate products give a
nonnegative complete pairing. GradientEquality then enforces equality
of gradients, covering singular kernels and zero-coordinate-product
boundaries. Positive c cancels, the gauges agree, and h is half-turn
fixed. No false strict coordinate assertion is used.

Both weak cones are excluded for a non-half-turn profile. Reciprocation
is positive and commutes with half-turn, so the q interface is valid.
The ordinary contrasts (q3-q0,q1-q4,q5-q2) have exactly the displayed
positive denominator factors. The full-six client uses injection of
the six rotations only to exclude half-turn equality. Independent
positive gauges, arbitrary positive row masses and no kernel covariance
are all retained.

The consequences module proves the symmetric mixed-sign quadratic
identity and strict bound for the alternating component. Its strict
example and zero-pairing boundary exclusion use actual equations and
positive half-turn column masses. Neither example is presented as an
actual positive periodic kernel. The full analytic proof and independent
Bareiss example checks are recorded separately in
[AGENT4_ORDER_AUDIT.md](AGENT4_ORDER_AUDIT.md).

This completes the stated rotating-order constraint. It does not
promote the new three-row harmonic arguments, non-permutation profiles
or global convergence.
