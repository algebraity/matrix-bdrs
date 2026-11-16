# A cubic strict-Hermite periodic witness query

Coordinator, 2026-11-16 UTC. Complete query derivation before use.
This is a sufficient-model search, not a complete periodic exclusion
model. It uses the independently reviewed
[strict realization theorem](../strict_hermite_stieltjes_realization/PROOF.md).
No running solver source is changed.

For period six choose positive temporal states x_0,...,x_5 and
rho>0. Normalize x_0=1 and require

    1<x_5<x_1<x_4<x_2<x_3.

These are six distinct knots, ordered by the permutation
I=(0,5,1,4,2,3). The query deliberately searches this strict word
order. Repeated extrema, other periods and singular interpolation
data are outside its exclusion scope. No completeness claim is
needed: every feasible point below supplies an actual physical word.

Introduce real q_i,d_i and, for i<j in the ORDERED knot list,
real g_ij. Use symmetric g_ij with diagonals d_i and impose

    (x_j-x_i)*g_ij=q_i-q_j.

Every knot difference here is strictly positive. Thus the symmetric
matrix G0 has exactly the divided differences of q and the prescribed
Hermite diagonal d. Define a second symmetric matrix by

    G1_ii=q_i-x_i*d_i,
    G1_ij=q_i-x_j*g_ij  (i<j in the ordered list).

The displayed g equation shows this equals
(x_i*q_i-x_j*q_j)/(x_i-x_j). There are no variable denominators.
Reordering both matrices by the same I changes no definiteness sign.
The augmented matrix B has B_00=1, B_0i=B_i0=q_i and lower block G0.

Introduce lower triangular real matrices L of size seven and H
of size six, with EVERY diagonal entry strictly positive, and impose

    B=L*L^T,  G1=H*H^T

entry by entry in the lower triangle. Both matrices are then positive
definite. For any nonzero vector z, z^T*L*L^T*z=||L^T*z||^2>0
because a triangular matrix with nonzero diagonal is invertible;
the same proof applies to H. Conversely every real SPD matrix has
such a Cholesky factor, by successive positive-pivot elimination.
The latter fact identifies the encoding's strict-model coverage;
only its elementary forward implication is needed for a SAT witness.

For each cyclic phase put y=x_(i-1), x=x_i, z=x_(i+1), and introduce
an unrestricted-sign real beta_i with

    beta_i=(y-x)*(z+rho*x),
    (z-rho*y+2*rho*x)*q_i+beta_i*d_i=rho.

These are the exact phase equations with total mass R=1. Neither
y-x nor beta_i is assumed positive. Every polynomial assertion has
degree at most three: the beta definition has degree at most three,
the phase equation at most three, the divided difference at most two,
and the Cholesky equations at most two.

There are 88 real variables: five free states, rho, six q, six d,
fifteen off-diagonal G0 entries, six beta, twenty-eight L entries
and twenty-one H entries. Only the states, rho and Cholesky diagonals
need explicit positivity. Other signs follow from the SPD realization
theorem; no unproved positive floor or finite parameter box is used.

At any exact feasible point, the strict realization theorem constructs
a positive finite measure with mass one and at most seven finite
positive poles, matching all q_i,d_i. Setting physical k_j=1/s_j,
using its positive column masses and row masses (rho,1)/(1+rho),
all six actual scalar transitions hold. The complete scalar-cycle
realization then supplies a positive original matrix and start with
a nonconstant periodic matrix tail. The physical matrix entries are
generally algebraic real, not asserted rational.

A solver SAT model still requires independent assertion, matrix
positivity, source and original-realization verification before any
counterexample claim. A solver UNSAT is unverified without a checked
proof and, even if checked, excludes only this strict ordered model.
It would not rule out singular measures, repeated extrema, other
periods, aperiodic failure or arbitrary two-row convergence.
