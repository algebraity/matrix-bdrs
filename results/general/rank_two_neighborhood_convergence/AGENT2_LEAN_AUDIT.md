# Agent2 full actual neighborhood Lean source gate

PASS, 2026-11-17 01:33:19 UTC. The frozen manifest is
`9c083099f0731ec3f9785ab1779aa6b159f8253617fc7388dbd184fdea14bc2c`.
All 29 new bodies, 2,530 lines, were read in full, as were both the
canonical driver and shared Lean wrapper. The exact 132-file pin,
123-module order, 180-edge closure and 16 named-top checks are in
[AGENT2_LEAN_FROZEN_CHECK.json](AGENT2_LEAN_FROZEN_CHECK.json).
All 100, 85 and 11 inherited package pins remain unchanged. No gap
was found. No compiler or driver was run by Agent2.

## Actual map, smooth family and common state space

AnchoredLogDynamics, PhysicalSmoothFamily, PhysicalPairSmooth,
CoordinateConjugacy, ConjugatedPhysicalFamily, UniformAbsorber and
ParameterBox retain one actual anchor and CURRENT,PREVIOUS order.
The literal anchored recurrence and every-pair positive history are
proved. The joint C1 family is in raw K,r,c and the full log state;
rank deficiency causes no division or differentiability assumption.
The state Frechet derivative continuity is derived from joint C1,
including after one FIXED continuous linear coordinate change.
Finite entry/target bounds give a common compact convex two-step
absorber. The positive parameter-box subtype is open in the actual
ambient raw parameter space, and its later image is genuinely open.

## Compact entry, fixed-center perturbation and finite-power helper

CompactFiniteEntry derives one finite entry time from the compact
source and an invariant OPEN target, then transfers that finite
iterate uniformly under parameters by the tube lemma. FixedBallAttraction
derives its closed-ball selfmap from the strict Lipschitz estimate
and small center drift; it assumes no nearby fixed point.
GenericNeighborhood combines these with the common absorber and
derived base attraction. It uses one fixed norm, center and local
ball throughout parameter changes. Its only explicit abstract
premises are discharged by the later physical clients.
FixedPowerConvergence handles every residue of a positive iterate
modulus and a complete closed invariant subtype. That generic helper
is conditional, while the final neighborhood tops are unconditional
under the stated original physical and source-rank assumptions.

## Exact physical derivative and zero-safe contracting coordinates

PhysicalLogDerivative first has actual C1 regularity and then
identifies its Frechet derivative from the frozen exact path
formula. BalancedDerivative and BalancedSymmetric derive the SAME
balanced scaling's reversible, strictly positive stochastic Gram
channel, with the true c-weighted square-root similarity and original
margin totals. PositiveStochasticSpectrum, BalancedMeanZero and
BalancedSpectralCoordinates derive real projective eigenvalues in
[0,1), using strict positive averaging for the upper endpoint and
the Gram form for nonnegativity. No invertibility or positive lower
spectral bound is added.

WeightedAnchorCoordinates is an actual linear equivalence between
the anchored quotient and the correctly weighted mean-zero space;
its formulas use sum c explicitly. WeightedDerivativeConjugacy and
AnchoredPairDerivative retain the actual block (2A,-A;I,0).
ModalEnergy and ModalCoordinates add a strictly positive d to the
lag square and use the shear-scale frame
(x-lambda*y,sqrt(lambda*(1-lambda)+d)*y). This remains invertible at
lambda=0. The spectral maximum explicitly contains zero, so a
one-column zero-dimensional projective space is included. The
physical fixed-column client constructs the balanced matrix,
channel and contracting frame instead of assuming them.

## All-pairs base basin and common limiting direction

RankTwoAllPairs applies the frozen original rank theorem to the
literal gauged matrix K diag(Q1), with auxiliary Q1/Q0. Column
scaling preserves the rank bound. The same positive actual matrix
row recovers the normalized cumulative Q ratios, including the
finite prefix shift, and R1_original gives its true fixed column.
PositiveFixedDirection proves normalized uniqueness by strict
maximum-ratio weighted averaging, with the reciprocal inequality
in the correct direction. RankTwoGlobalAttraction therefore
derives one limiting diagonal pair for EVERY anchored real pair;
an original-current-one slice or a supplied common basin is not
substituted. PhysicalLocalCoordinates constructs the positive
balanced scaling from that fixed column and derives the universal
fixed contracting frame, including all zero modes.

## Ambient neighborhood and SAME-original completion

PhysicalNeighborhood discharges the generic openness theorem using
the actual raw positive family, derived local frame, common compact
absorber and full base basin. Its source rank premise is only
Matrix.rank K<=2. The nearby data in the open ambient U may have
full rank and need not have equal raw target sums for projective
attraction. OriginalNeighborhood imposes equal ORIGINAL totals
precisely where both prescribed limiting margins are concluded.
It constructs the SAME original positive cumulative history via
original_has_recurrence, exponentiates its actual limiting anchored
profile, and invokes the frozen R1_original. The returned factors
scale the SAME nearby K; every original positive auxiliary start
and every nonunit common marginal total are retained. No supplied
factorization, trajectory, scalar limit, local norm, basin or work
budget remains in the principal final tops.

UniformNeighborhood derives a qualitative fixed-coordinate norm
radius and a uniform positive thickening about any supplied COMPACT
positive rank-two equal-total family. Its conclusion explicitly
retains positivity and quantifies all original starts; equal totals
remain an antecedent for the actual two-margin limit. Its scope
does not assert a numerical radius, a bounded-locus Frobenius or
smallest-singular-value specialization, an accepted interval
certificate, a particular diagonal perturbation, or unrestricted
rank-three convergence. Those specializations are accurately
separated in IMPLEMENTATION.md.

## Driver and attribution

The literal driver matches all 123 dependency paths in manifest
order, with unique local basenames and every one of 180 local imports
resolved earlier. It uses the inherited fail-fast shared wrapper,
produces each local object in order and passes -j 1 to Lean. Every
named top is defined in the new source and has an axiom print.
Static proof-token inspection found no added axiom or admission.
The separately owned cold rebuilds must still establish the actual
compiled axiom outputs; this source audit does not impersonate them.
Agent2 performed only text and standard-library source/hash/graph
inspection, changing none of the 132 frozen files. No interval,
numeric, solver, compiler or production-driver execution occurred.
