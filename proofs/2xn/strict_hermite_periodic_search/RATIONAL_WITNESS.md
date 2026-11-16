# Rational core certificates suffice for the strict ordered query

Coordinator, 2026-11-16 UTC. Complete analytic companion to the
[strict query](PROOF.md), whose frozen source is unchanged. This
proves a conditional certificate property, not existence of a cycle.
Independent review remains separate.

Suppose the query has a real feasible point. Its temporal states
are all distinct, rho>0, and its matrices B and G1 are positive
definite. For each phase define

    A_i=x_(i+1)-rho*x_(i-1)+2*rho*x_i,
    beta_i=(x_(i-1)-x_i)*(x_(i+1)+rho*x_i).

All beta_i are NONZERO: the first factor is nonzero by distinctness
and the second is positive. Hence the exact phase equation is
equivalent to

    d_i=(rho-A_i*q_i)/beta_i.                         (1)

Take the five free states, rho and the six q_i as independent
coordinates, keeping x_0=1. Formula(1) defines the six d_i
continuously in a neighborhood of the feasible point, since its
denominators remain nonzero there. All divided differences defining
G0 and G1 are also continuous in that neighborhood, because the
strict temporal order keeps their knot differences nonzero.

Positive definiteness is open. For completeness, a symmetric SPD
matrix C has a strictly positive minimum of z^TCz on the unit sphere,
by compactness. Any symmetric perturbation of operator norm below
half that minimum stays SPD, since |z^T*Delta*z| is bounded by that
norm for every unit vector. Entrywise convergence in a finite matrix
implies operator-norm convergence, for example by the bound of the
operator norm by the sum of absolute entries. Thus sufficiently
small changes in the independent coordinates preserve BOTH strict
matrix conditions, the strict state order and rho>0.

Rational points are dense in this finite-dimensional coordinate
space: each real coordinate can be independently approximated by a
rational interval endpoint. Choose rational coordinates sufficiently
near the feasible point and compute d_i by(1). Every d_i is rational,
the phase equations hold EXACTLY, and both rational matrices remain
SPD. No rationality of a Cholesky square root is needed.

Consequently every real feasible point in this strict ordered model
has a nearby witness with rational temporal word, rho, q_i and d_i.
Its full validity can be checked using exact rational phase equations,
divided differences and positive-pivot LDL elimination of B and G1.
For a rational SPD matrix that elimination has positive rational
pivots; conversely a unit-lower LDL factorization with all positive
pivots proves SPD by its quadratic-form identity.

The strict realization theorem then supplies positive finite physical
poles and masses, generally algebraic real even for this rational
core. Their actual original input and initialization retain that
algebraic-real status. No rational physical-matrix claim follows.

This is an existence and exact-certificate lemma. It supplies no
uniform rounding tolerance, no actual feasible point and no solver
answer. A numerical approximation must still pass the exact rational
checks before being accepted. Singular interpolation matrices or
repeated adjacent states do not satisfy this argument's hypotheses.
