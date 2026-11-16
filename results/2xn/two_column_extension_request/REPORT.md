# Requested extension from two columns to two rows

Coordinator, 2026-11-16 UTC. User direction observed at 13:36:25 UTC;
verbatim prompt archived at 13:36:34 UTC in
[USER_PROMPTS.md](../../general/provenance/USER_PROMPTS.md).

Universal convergence for every positive two-row matrix is still open.
The complete two-column theorem covers every positive m×2 matrix,
all positive equal-total marginals and all positive starts. The
[two-column-direction theorem](../../../lean/mxn/two_column_directions/VERIFICATION.md)
also covers arbitrary shapes with at most two proportional column
classes. The outstanding requested extension is two rows with three
or more distinct column ratios. No obstruction below is a divergence
example or a proof that this extension is false.

## Why the same scalar proof does not transfer

The two-column proof uses

    t_next = sigma(2*t_current-t_previous),

with an increasing strict contraction sigma and an inverse-potential
energy. Normalizing a two-row kernel to rows (k_j) and (1), its
actual positive row-ratio recurrence instead is

    x_next = rho*(A(x)+y*B(x))/(B(x)+y*C(x)),
    (A,B,C)(x) = sum_j c_j*(1,k_j,k_j^2)/(1+k_j*x)^2.

It depends separately on the current ratio x and previous ratio y.
The [complete reduction](../../../proofs/2xn/row_ratio_reduction/PROOF.md)
binds this equation to actual original starts.

There is a precise obstruction to recovering the original proof by
a pointwise smooth coordinate change. If at least three k_j differ,
the [reviewed conjugacy calculation](../../../proofs/2xn/inertial_conjugacy_obstruction/PROOF.md)
rules out C³ functions h and sigma, with h' nonzero, satisfying

    h(F(x,y)) = sigma(2*h(x)-h(y))

on a neighborhood of a positive diagonal point. This analytic
obstruction has separate formalization scope; it is not labeled a
complete Lean theorem here.

For a small exact example, take K=[[1,2,3],[1,1,1]], uniform column
masses and equal row masses. Its diagonal and the slice fixing the current ratio to one are

    T(x)=F(x,x)=(11*x^2+12*x+3)/(18*x^2+22*x+6),
    F(1,y)=(61+95*y)/(95+181*y).

At x=y=1, T'=14/529 and F_y=-14/529. The Schwarzian derivatives
are respectively 9/392 and zero, as independently checked using
[exact rational Taylor arithmetic](ROOT_CONJUGACY_EXAMPLE.json)
at 13:44:58 UTC. The chain rule applied to the proposed identity
along the diagonal and along the frozen-y slice would require the
two Schwarzians to agree. Their mismatch gives a concrete instance
of the general obstruction.

## Current proof work

The theory team is pursuing a different energy or global stability
argument, preserving the running 3×3 SMT and larger numerical work.
The exact [Bernoulli-mixture momentum reformulation](../../../proofs/2xn/bernoulli_momentum/PROOF.md)
has passed 75 rational fixtures and full Agent3/Agent4 analytic
reviews. It exposes strict probability mixing and a state-dependent
momentum coefficient in [0,1); these facts alone do not prove
global convergence. Its specialized Lean binding remains separate.

A new fixed-row Bernoulli kinetic energy and its reverse orientation
have both been ruled out as globally decreasing candidates. The
[separate obstruction](../../../proofs/2xn/row_bernoulli_energy_obstruction/PROOF.md)
uses an exact positive update and 180-digit directed arithmetic;
it is an obstruction to those energies, with no failure of orbit
convergence inferred.

Already formal periodic restrictions rule out periods two and three
at every shape and periods four and five for all two-row matrices.
A periodic two-row failure, if one exists, therefore has least period
at least six. Ruling out these short periods is not a substitute for
the requested all-start convergence theorem.
