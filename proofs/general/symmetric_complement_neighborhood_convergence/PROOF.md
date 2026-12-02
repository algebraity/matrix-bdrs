# Open convergence neighborhoods of the positive complementary families

Root, 2026-11-17 UTC. Complete analytic derivation BEFORE use.
Independent full mathematical reviews and any specialized formalization
are separate gates. No numerical radius, solver, experiment, compiler
or README change is introduced by this source.

## 1. Precise scope and actual all-pairs base hypothesis

Fix finite nonempty row and column sets I,J. All norms below are on
finite-dimensional real spaces. A parameter is theta=(H,r,c), where
H is a strictly positive I-by-J matrix and r,c are strictly positive
target vectors. The ORIGINAL matrix conclusion is asserted only when
sum r=sum c, at their original common total, which may vary with theta.
An open neighborhood of parameters means open in the full ambient
entry/target space; the equal-total condition is imposed on the
parameters at which the original-matrix conclusion is used.

For a fixed column j0, put E={x:x_j0=0}, X=E times E, and let
F_theta be the ACTUAL current-first anchored log pair map:

    S_theta(z)=c/[H^T(r/(H z))],
    sigma_theta(x)=anchor_j0(log S_theta(exp x)),
    F_theta(x,y)=(sigma_theta(2x-y),x).

The base data theta0=(H0,r0,c0) are positive, with equal total.
Suppose a positive vector b0, normalized by b0_j0=1, satisfies
S_theta0(b0)=b0, and EVERY initial pair in X is attracted to
z0=(log b0,log b0). Both hypotheses will be DERIVED explicitly
for the complementary families in Section5; they are not supplied
local-entry, work, velocity or scalar-tail premises there.

We prove the following generic implication: theta0 has an ambient
OPEN parameter neighborhood U of positive data such that, for EVERY
theta in U, every anchored pair converges to one fixed pair z_theta.
For each equal-total theta in U, every ORIGINAL positive auxiliary
start therefore gives convergence of the SAME original H to positive
row/column factors with BOTH original prescribed marginals r,c.
No rank or preserved symmetry is required of the nearby matrix.

For one column the original matrix reaches r after its first row
projection; the sole column sum is the equal total. The conclusion
is immediate. We give the general anchored argument, which is also
consistent with a zero-dimensional X.

## 2. A derived common local ball at the base fixed pair

The previously proved universal positive-matrix local theorem applies
to H0,r0,c0,b0. Its hypotheses are precisely positivity and the
literal balanced fixed column. It constructs a fixed linear change
of pair coordinates and a Euclidean operator norm in which

    ||D F_theta0(z0)||<=q0<1.

It derives the reversible balanced channel, all transverse eigenvalue
bounds and a contracting pair frame. No rank, supplied spectral gap
or local attraction assumption is retained. This is the theorem
`positive_fixed_column_has_contracting_pair_frame` in
[PhysicalLocalCoordinates.lean](../../../lean/general/rank_two_neighborhood_convergence/PhysicalLocalCoordinates.lean).
Use its fixed coordinates throughout this proof.

The actual positive-data map is jointly C1 in theta and state;
its state derivative is jointly continuous. Choose q with q0<q<1.
Derivative continuity gives a parameter neighborhood V and R>0
such that

    ||D F_theta(z)||<=q for theta in V, ||z-z0||<=R.

Here a closed ball is obtained by halving a state radius inside the
open derivative neighborhood. The mean value theorem on its convex
segments proves the true q-Lipschitz bound on the SAME closed ball
B_R about z0. Joint continuity and F_theta0(z0)=z0 allow V to be
shrunk further so that

    ||F_theta(z0)-z0||<=(1-q)*R/4, theta in V.

For z in B_R, the triangle inequality now gives

    ||F_theta(z)-z0||<=q R+(1-q)R/4<=R.

Banach's theorem on this closed complete ball yields a unique
fixed point z_theta in B_R and convergence of EVERY orbit starting
there. Its distance to z0 is at most R/4: apply the fixed-point
identity and the Lipschitz bound to obtain
(1-q)||z_theta-z0||<=(1-q)R/4. At the base, z_theta0=z0.
The base open ball of radius R/2 is forward invariant because
the base center is exactly fixed and q<1.

These are derived statements for the physical family. In particular
the all-pairs openness theorem is not used to derive its own local
stability premise. The actual C1/derivative and fixed-ball steps are
also realized in the unchanged
[ConjugatedPhysicalFamily.lean](../../../lean/general/rank_two_neighborhood_convergence/ConjugatedPhysicalFamily.lean)
and [FixedBallAttraction.lean](../../../lean/general/rank_two_neighborhood_convergence/FixedBallAttraction.lean).

## 3. One common compact absorber and a finite uniform entry time

For EVERY positive input z, the quotient of the ordinary column
denominators at j and j0 is a positive weighted average of
H_ij/H_i,j0. Consequently every produced anchored column obeys

    log(c_j/c_j0)-log(max_i H_ij/H_i,j0)
       <=sigma_theta(log z)_j
       <=log(c_j/c_j0)-log(min_i H_ij/H_i,j0).

This holds without any bound on the input and without a rank premise.
Restrict each matrix and target entry to an open neighborhood inside
[one half, twice] its positive base value. Every matrix column ratio
and every c_j/c_j0 ratio varies by a factor between1/4 and4.
Thus a fixed finite closed box D in E contains EVERY produced
column for EVERY nearby theta. The row targets only enter as
positive weights, so their variation does not spoil these bounds.

The box product B=D times D is compact. Every F_theta maps B
into B, and F_theta^[2](X) is contained in B. After two updates
both current and previous coordinates are actual ordinary outputs.
All points of B are finite log directions, including its boundary,
so the base all-pairs convergence hypothesis applies to EVERY one.

For each x in B, base convergence gives a finite m_x with
F_theta0^[m_x](x) in the open radius-R/4 ball about z0.
Continuity of this finite iterate gives a relative open neighborhood
W_x of x in B whose points enter the radius-R/2 ball at time m_x.
Choose a finite subcover and let N be the largest of its entry
times. Base forward invariance of that smaller ball proves

    ||F_theta0^[N](x)-z0||<R/2 for EVERY x in B.

Thus a uniform finite entry time was DERIVED from compactness and
local invariance, rather than assumed as a consequence of pointwise
convergence alone. Joint continuity of the finite iterate on the
compact B gives, after shrinking the parameter neighborhood,

    ||F_theta^[N](x)-F_theta0^[N](x)||<R/4
                                  for EVERY x in B.

The usual finite-cover proof of this uniform estimate uses only
joint continuity at theta0 and compactness of B; no quantitative
modulus or convergence rate outside the local ball is needed.
It follows that every such theta sends B inside B_R after N steps.
Every arbitrary starting pair first enters B after two steps and
therefore enters B_R after N+2 steps. Section2 proves convergence
of its ENTIRE forward history to z_theta.

## 4. Same-original reconstruction with both varying target marginals

A fixed state of F_theta has identical current and previous
coordinates. Write z_theta=(ell_theta,ell_theta) and put
b_theta=exp ell_theta>0. The pair convergence just proved gives
convergence of both normalized cumulative directions and their
actual square-over-lag extrapolations to b_theta.

Take ANY positive ORIGINAL auxiliary v for this SAME H,r,c.
The unchanged original recurrence construction supplies canonical
Q0=1/v,Q1=ones and its exact matrix history. It is among the
all-pairs histories just treated. At equal target totals,
the literal projective reduction `R1_original` derives the exact
fixed column and convergence of that SAME matrix history to

    Mstar_ij=[r_i/(H b_theta)_i]*H_ij*b_theta,j.

Both factors are positive. The reduction proves BOTH original
row sums r_i and column sums c_j, at their ORIGINAL common total.
No renormalized input, changed original auxiliary, supplied
stationary coupling or assumed scalar convergence is substituted.
The exact formal reconstruction from all-pair attraction is already
in `original_converges_of_all_pairs_attracted` in
[OriginalNeighborhood.lean](../../../lean/general/rank_two_neighborhood_convergence/OriginalNeighborhood.lean).

This completes the joint-parameter openness implication. It is the
same finite-cover mechanism as the earlier
[fixed-target openness proof](../global_convergence_openness/PROOF.md),
with target coordinates included explicitly in the C1 family,
positive box and final equal-total reconstruction.

## 5. Actual new bases and honest limitations

First let I=J={0,1,2}, H0=J-aI with0<=a<1, and both targets
uniform C/3 at ANY C>0. Its ordinary response fixes ones, so
b0=ones and z0=0. The complete
[all-pairs complementary theorem](../../3x3/symmetric_complement_convergence/PROOF.md)
DERIVES base convergence from EVERY positive pair. Sections1--4
therefore give an ambient open neighborhood of EACH such datum
where every equal-total positive target pair and every positive
original start converges. Nearby matrices may be nonsymmetric,
need not be circulant and need not retain any equal-entry relation.
Nearby targets need not be uniform.

More generally take ANY positive three-block lift from
[the complete lift theorem](../three_block_symmetric_complement_convergence/PROOF.md):

    H0_ij=d_i*(J-aI)_(pi(i),tau(j))*e_j,

with three nonempty blocks on each side, positive gauges d,e,
and each of the six target block masses C/3. That theorem
DERIVES all-pair convergence and the positive profile

    p_j=3*c0_j/(C*e_j).

Its exact ordinary grouped-output formula gives S_theta0(p)=p;
normalizing p at j0 gives the required b0 and the actual base
fixed pair. All hypotheses of Sections1--4 are thus discharged.
There is a full ambient open convergence neighborhood of EACH
such positive datum, including for shapes3-by-n and m-by-3.
Nearby data need not retain the block structure, gauges, equal
block masses or uniform targets. Only positivity and equality of
their two ORIGINAL target totals remain in the nearby conclusion.

This supplies open nonsymmetric rank-three convergence regions;
it does NOT prove convergence for every rank-three datum. The
radius depends on the base matrix and targets; no numerical or
uniform radius is asserted. The nonnegative a=1 boundary is
excluded from this openness corollary. Its separate analytic
base convergence theorem is not a positivity premise for the
local physical APIs used here. No unrestricted3x3/3xn/mx3
theorem, new counterexample, experiment or formal closure is
claimed in this proof.
