# Agent3 analytic audit of the secular operator form

2026-11-16 UTC. Full five-section proof and complete checker review
PASS on [PROOF.md](../../../proofs/2xn/secular_operator_form/PROOF.md),
SHA-256 `bf94a226a042544d187b6d1306d9cf94f57cb6a122d05be7170da8fd083e7d1d`.
Specialized Lean binding remains separate.

With weights mu=c*s, the numerator and denominator of the exact
physical scalar map are precisely the two displayed weighted
quadratic forms. The quotient is a generalized Rayleigh quotient
with the lag-dependent metric I+y*A^-1. The current resolvent
always has right-hand side one. The text correctly does not treat
this reset or the changing lag metric as ordinary inverse iteration.

The secular function H decreases from the exact total R to zero.
The diagonal fixed point is therefore the unique solution of
alpha*H=1. The rank-one self-adjoint perturbation has exactly one
negative direction by the displayed invertible congruence. The
congruent negative eigenvalue -rho is not identified with an
eigenvalue of C. The residual equation instead proves that C's
unique negative eigenvalue is exactly -x_star and its eigenspace
is the fixed-point resolvent line.

The shifted operator C+x_star*I is positive semidefinite with the
specified one-dimensional kernel. Expanding its quadratic form
gives both static error identities. The second one needs only
annihilation of the fixed-point vector, not an unproved commutation
between C and A. Equality for two distinct poles forces x=x_star;
the single-pole degeneration is explicit. A current state at the
fixed point with a different previous state correctly demonstrates
why this one-state form alone is not a Lyapunov function.

The fresh exact replay passed on 2026-11-16 at
16:14:31.799911–16:14:31.814112 UTC: 110 actual quotient identities
and six static-error nonmonotonicity controls. See the
[receipt](AGENT3_EXACT_REPLAY.json). Arithmetic was exact Fraction
matrix algebra, without a numerical eigenvalue, solver or new
trajectory search. No coupled dissipation, periodic exclusion or
global convergence theorem follows from this static framework.
