# Agent3 finite-period completeness audit

**PASS full analytic review.** I read all three parts of the
[finite-completeness proof](../../../proofs/2xn/stieltjes_periodic_search/FINITE_COMPLETENESS.md),
the complete cited column-compression and Stieltjes-structure proofs,
the original search derivation, and the frozen production query source.
All five source hashes match the original source receipt. The
[independent exact receipt](AGENT3_FINITE_COMPLETENESS_CHECK.json)
records the checked hashes and arithmetic controls.

The augmented response vectors have dimension p+1 and last coordinate
one. Every nonzero dependence therefore has coefficients of both signs.
The minimum positive mass ratio removes a column while preserving
every response equation and the positive total. Finite iteration
retains at most p+1 original columns with strictly positive masses.
Normalizing their common total does not change the scalar recurrence.
A single distinct surviving ratio would make that recurrence constant,
so a nonconstant cyclic word retains at least two distinct ratios.

For d distinct retained ratios, the reciprocal sum has exactly d−1
simple interlacing negative zeros. Its cleared numerator has degree
d−1, so no additional poles are missing. The reciprocal identity for
T gives exactly d−1 positive Stieltjes terms. Consequently their
number lies between one and p. Replacing one positive coefficient by
equal positive pieces at its existing pole pads the representation to
exactly p terms, preserving both T and T' and hence the entire actual
second-order recurrence at the same rho.

The query permits equal poles and repeated phase values. Rotating a
minimum phase to zero and scaling all phase values and a, b, t by
that minimum preserves rho and the recurrence. The frozen source uses
only these gauges: x0=1, all other phases at least one, weak pole
sorting, positivity, and a nonconstant-word witness. Its auxiliary
polynomials identify T and T' exactly and do not divide by a phase
difference. Thus p=6, N=6 covers every finite-column positive two-row
nonconstant scalar six-word, including words of smaller least period.

As independent finite algebra controls, exact rational elimination
reduced eleven arbitrary response columns to seven in four steps
without changing any of their seven weighted coordinates. The test
word was not asserted to be a periodic orbit. Thirty-six additional
exact controls verified term padding, derivative preservation,
minimum-phase scaling, and the polynomial/rational transition identity.
The verifier imports neither the production query nor a solver.

This is completeness of the mathematical constraint family. The
combined specialized Lean binding remains pending. No solver verdict,
global two-row convergence, exclusion of another period, or conclusion
about nonperiodic trajectories is supplied by this audit. No frozen
proof, query, launch gate, or running process was changed.
