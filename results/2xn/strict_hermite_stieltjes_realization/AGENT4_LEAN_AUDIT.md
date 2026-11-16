# Agent4 full strict-Hermite Lean semantic audit

Full read of all eleven new source bodies, the canonical driver and
the [verification document](../../../proofs/2xn/strict_hermite_stieltjes_realization/VERIFICATION.md):
**PASS**, 2026-11-16 16:09 UTC. Manifest
`a3c819e42e7f403a4677de21e34c988a93c1949fe4d7e31f7b6f7fd86304bd15`
pins 21 Lean modules and four drivers. All 25 file hashes match and
the local dependency order closes; [frozen check](AGENT4_LEAN_FROZEN_CHECK.json).
No Agent4 compiler was started. Independent compiler/axiom receipts
belong to Agent3 and the coordinator, separately from this source audit.

`PencilAlgebra` defines an actual inverse-pencil value and its B-quadratic
resolvent jet. It derives each selected interpolation column from positive
definiteness and proves the distinguished source's mass is B00.
`HermitePencilData` uses the correct opposite knot differences in G0/G1,
includes every diagonal case, and proves all columns at the SAME source
(R,q). Injective knots discharge all nonzero denominators.

`SchurPositive` explicitly completes the quadratic square using
G1^-1*(R-x*q), with upper-left entry r^T*G1^-1*r+1. A positivity
certificate for A is not silently added as a hypothesis. `PencilWhitening`
constructs a positive invertible symmetric square root and proves exact
inverse-congruence transport of the value, jet and mass. The same matrices
and source are used throughout, with all inverse obligations discharged.

`SpectralMoments` constructs the actual spectral representation using the
finite real Hermitian spectral theorem. Positive eigenvalues give finite
positive poles; squares of real orthonormal coordinates give nonnegative
weights. The value and squared-denominator jet formulas hold at every
positive x, and their mass is exactly the same source norm. No spectral
measure is assumed in order to prove one. The algebraic jet is then
literally the required finite squared-denominator moment; a separate
general analytic inverse-derivative theorem is not needed for the phase
binding used here.

`StrictInterpolation` transports those spectral moments back to the
original pencil, proves their prescribed values and jets at every knot,
and identifies total mass R. Its finite filter removes precisely zero
weights; nonnegativity proves no other term contributes to the removed
sums. Positive R proves the filtered set nonempty. `HermiteResponse`
uses that genuine finite column type, proves its cardinal bound n+1,
and obtains strictly positive poles and column masses. Equal spectral
pole values may remain; exactly seven DISTINCT poles is not asserted by
the final formal client.

The exact partial-fraction identity in `HermiteResponse` has the correct
previous/current/next signs. Together with the same jets and mass it
implies the actual physical scalarMap at k=1/s, with its positive
denominators. This binds one common physical kernel and measure across
ALL phases, rather than independently fitting each transition.

`HermitePeriodicWitness` selects from a distinct positive knot set using
a periodic natural-time map; repeated phase values are permitted in this
generic client. The nonconstant-word and positive-period assumptions are
explicit. `FiniteHermiteWitness` instead uses injective Fin p states and
proves the recurrence for all natural times by reduction modulo p.
`SixHermiteWitness` reindexes its center from i+1 to the query's current
index i, with predecessor i+5 and successor i+1. Every wrap is proved by
finite cases. This six-client still assumes distinct positive knots and
both strict matrix premises; it does not prove a feasible query point.

The inherited original-realization theorem is invoked on these SAME
positive k,c and rho. It constructs row masses
rho*R/(1+rho), R/(1+rho), the positive original input
K*diag(profile(X1)), and positive original auxiliary start
profile(X1)/profile(X0). Their totals agree with R, their row ratio is
rho, and actual iterated matrices fail to converge. There is no unrelated
initial-slice assumption. The generic support-distinctness needed for
profile injectivity is derived from the nonconstant scalar cycle by the
unchanged inherited theorem.

`CholeskyPositive` proves the certificate mechanism independently:
lower triangular positive-diagonal L is invertible, hence L*L^T is
positive definite. This does not constitute a parser-to-SMT-AST theorem;
the emitted query and its off-diagonal formulas have separate exact
source/input audits.

The resulting formal scope is conditional strict feasibility to finite
positive physical interpolation and valid original nonconvergence, with
at most p+1 columns for the finite p client and probability marginals
in the six-client. It asserts no feasible nonconstant word, singular
converse, rational physical parameters, exact distinct-pole count, least
matrix-tail period, stability, global convergence, solver verdict or
complete SMT-parser binding. All eleven new bodies contain no `sorry`,
`admit` or new axiom declaration; only the standard three axioms are
reported by the separate compilation records. Old frozen files were
not edited.
