# Agent2 full finite-iterate certificate review

Full eight-section analytic/source PASS, 2026-11-17 00:12:11.312386 UTC.
Proof5349e18ca2fb622294ed9c1135debd3c739311e0cbd583b8e9bba1f293ee8849.
All six source-packet inputs match. The exact source/scope record is
[AGENT2_ANALYTIC_AUDIT.json](AGENT2_ANALYTIC_AUDIT.json).

The rational positive-profile map and the derivative used by the
certificate are correctly distinguished. The tested Jacobian is that
of the anchored LOG map, with current-first blocks (2B,-B;I,0), not the
ordinary derivative of the rational profile update. Every finite step
retains the column targets in its states. Independent positive target
weights correctly normalize to equal-total physical marginals; their
common Sinkhorn scalar cancels only projectively.

The rational output ratio bounds give a common positive compact profile
rectangle, whose logarithmic image is convex and absorbs every pair
after two steps. Literal rational interval evaluation with positive
denominators and complete closed-cell coverage encloses the symmetric
matrix (3/4)Q-J_M^T Q J_M. Positive lower endpoints for all its leading
principal determinants prove the stated uniform Q-norm bound. The
checker must reconstruct these expressions rather than trust supplied
interval claims. No numerical eigenvalue approximation is needed.

Soundness covers all trajectories: the finite power is a contraction
and a self-map on the entire log box. Uniqueness of its fixed point,
commutation with the one-step map and invariance identify that point
as a one-step fixed point. Finitely many residue classes then give
full-sequence convergence. Equality of original target totals forces
the projective Sinkhorn eigenvalue to one, and the exact reconstruction
retains the same K, every positive auxiliary start and both prescribed
marginals.

Completeness is also justified under the deliberate ALL-pairs premise.
Universal local stability includes zero eigenmodes. A finite cover and
local invariance give uniform entry of the entire absorber, so the
ordered derivative bound is q^k L^N. Choosing it at most 1/4 and
approximating the quadratic form between 3Q*/4 and 5Q*/4 gives exactly
5Q/48. This has room for joint parameter perturbations and the final
Sylvester margin. Uniform natural-interval convergence for each fixed
finite positive rational expression ensures that some finite grid
certifies all minors. Fair enumeration must dovetail iterate length,
rational form, parameter box and grid depth, as stated.

For the effectively open cover, take the INTERIORS of accepted rational
parameter boxes. The completeness proof supplies such a box containing
each globally convergent real base in its interior. This interpretation
does not require an algorithmic representation of arbitrary real input.
For a specified rational globally convergent input the fair certificate
enumeration terminates; failure to finish gives no negative conclusion.

No mathematical gap found. This proof supplies a sound finite
all-history certificate direction and completeness theorem, not a
concrete new full-rank convergence certificate or a universal rank-three
theorem. No solver, interval run, numerical experiment, compiler or
specialized implementation was used for this independent review.
