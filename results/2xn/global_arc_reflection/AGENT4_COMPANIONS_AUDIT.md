# Agent4 full Fenchel and information-split audits

2026-11-16 UTC. Full four-section `FENCHEL_REDUCTION.md` and full
four-section `EFFECTIVE_INFORMATION_SPLIT.md` analytic reads PASS.
No exact replay, energy-sign calculation, solver or compiler was run.

The Fenchel companion explicitly constructs the maximum defining Astar
from the increasing onto derivative A'=Dinv; it does not import an
unverified duality theorem. I checked its derivatives, unique equality
case, static gap W, oriented Bstar expression and exact actual energy
change. The negative-input integral has its proper orientation. The
lambda derivative and finite damping improvement are correct and hold
even with nonconvex V. Neither Bstar nor the finite improvement alone
pays the undamped reference's excess; the remaining SAME-kernel bound
is explicitly unproved.

The information companion constructs the actual positive row-projected
matrix and its precise column marginal m_z. Its target rows and total
mass are unchanged, and the affine chart yields the exact normalizer
D_z. The same effective mean match proves D_t/D_R equals the ordinary
positive profile-ratio mean. Subtracting the two KL expressions then
gives the stated Pythagorean split without assuming global convexity
in the raw chart. Both terms use the same c,k and effective input.

The three-class strictness proof retains the nonzero concave quadratic
and all support/diagonal guards. With two classes pi_R=c always; with
at least three, actual column loss vanishes only at the fixed pair.
The original-positive-row guard is explicitly retained when V0 and
the old binary work identity are invoked, so signed reference row
coordinates are not passed into a positive original-row formula.

Both documents correctly identify the existing implicit-energy and
projective information mechanisms rather than introducing new decreasing
potentials. No cumulative work budget, generic global convergence,
maximal period or production assertion is supplied by these identities.
