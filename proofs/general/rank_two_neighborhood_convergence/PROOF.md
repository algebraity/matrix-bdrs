# Global convergence near every positive matrix of rank at most two

Coordinator, 2026-11-16 UTC. Complete analytic corollary of the new
[ordinary-rank-at-most-two theorem](../rank_two_arc_reflection/CHORD_GLOBAL_CONVERGENCE.md)
and the earlier [all-pairs openness argument](../global_convergence_openness/PROOF.md).
This proof supplies the stronger initial-pair premise, permits joint
perturbations of the targets, and gives a compact uniform low-rank
criterion. It is written before specialized implementation. Neighborhoods
and thresholds are qualitative; no numerical radius is asserted.

## 1. Parameters, one projective space and the claims

Fix finite nonempty row and column sets I,J. Normalize the positive
equal-total targets to sum one, and write theta=(K,r,c), where K is
strictly positive and r,c are positive probability vectors. A common
original marginal total C>0 does not change the column map

    S_theta(Q)=c/[K^T(r/(KQ))].                           (1)

All vector products, quotients, logarithms and exponentials here are
componentwise. Fix an actual column j0 and the SAME finite-dimensional
linear space E={x:x_j0=0}, with anchor pi(x)=x-x_j0*1. Define

    T_theta(x)=pi log S_theta(exp x),
    F_theta(x,y)=(T_theta(2x-y),x).                        (2)

The state order is CURRENT then PREVIOUS. The topology on parameters is
the ordinary finite-dimensional topology, restricted to positive K and
the two positive probability simplexes. Every finite iterate in (2) is
jointly smooth in these parameters and its real state.

The claims proved below are:

* For EVERY positive K0 of ordinary rank at most two and EVERY positive
  target pair r0,c0, some joint parameter neighborhood of (K0,r0,c0)
  has convergence from EVERY positive initial column pair, hence every
  positive original auxiliary start. Nearby matrices may have rank three.
* With shape, upper/lower entry bounds and positive lower target bounds
  fixed, a single positive Frobenius-distance threshold to rank at most
  two suffices for this all-pairs convergence. For m-by-3 or 3-by-n this
  gives a qualitative positive threshold on the smallest of the three
  singular values.

The second claim is not a computed singular-value bound. Neither claim
asserts convergence for every full-rank three-column matrix.

## 2. Derive ALL-pairs convergence from the actual rank-two theorem

Let K0 have rank at most two, and choose arbitrary positive CURRENT Qcur
and PREVIOUS Qprev. Set

    M0=K0 diag(Qcur), v0=Qcur/Qprev.                      (3)

M0 is strictly positive and has rank at most two, since its positive
diagonal column factor is invertible. The complete rank-two theorem
applies to the ORIGINAL input M0, targets r0,c0 and positive auxiliary
start v0. It gives a positive diagonal scaling limit of this SAME M0,
with both original prescribed marginals.

To identify its projective history, let U0=1/v0, U1=1 be the literal
original cumulative columns. Positive column-gauge cancellation gives

    S_M0(U)=Qcur^(-1)*S_K0(Qcur*U).

Consequently Qn=Qcur*Un starts at Qprev,Qcur and obeys

    Q_(n+2)=S_K0(Q_(n+1)^2/Qn).                          (4)

Thus (2) follows exactly from an actual rank-two original orbit. This
step does not infer all-pairs convergence merely from the original
current-one slice for a single fixed matrix.

We also need convergence of its column DIRECTIONS, rather than only of
the matrices. The exact cumulative reconstruction says that, for n>=0,
the (n+1)-st matrix of that orbit has the form

    M^(n+1)=diag(a_n) K0 diag(Q_(n+2)), a_n>0.            (5)

All common scalar factors are retained in a_n. Fix any actual row i0.
Cancelling its row factor in (5) gives

    Q_(n+2),j/Q_(n+2),j0
      =[M^(n+1)_i0,j/M^(n+1)_i0,j0]
                                *[K0_i0,j0/K0_i0,j].     (6)

Every entry of the limiting scaled matrix is positive. Its convergence
therefore makes every ratio in (6), and then every anchored logarithm,
converge to a finite positive-profile direction s*. Positive scalings
of a strictly positive K0 with the same target marginals have a unique
column direction: the usual strictly convex log-sum-exp objective on
the quotient proves uniqueness. Equivalently cancel any row in two
equal balanced scalings. Hence s* is independent of Qcur,Qprev.

Passing to the continuous recurrence identifies T_theta0(s*)=s*.
The pair history tends to y0=(s*,s*) for EVERY starting pair in E x E.
This also covers rank-one, repeated directions and one-row data. For
one column E is zero-dimensional and convergence is immediate.

## 3. A common compact absorber for joint parameter perturbations

For any positive input Q put w_i=r_i/(KQ)_i. Then

    S_theta(Q)_j/S_theta(Q)_j0
      =(c_j/c_j0) * [sum_i K_i,j0*w_i]/[sum_i K_i,j*w_i].

The denominator ratio in the reciprocal expression is a positive
weighted average of K_i,j/K_i,j0. Thus every anchored log output lies
in the finite closed box with coordinate endpoints

    ell_j(theta)=log(c_j/c_j0)-log max_i(K_i,j/K_i,j0),
    u_j(theta)=log(c_j/c_j0)-log min_i(K_i,j/K_i,j0).       (7)

These endpoints are continuous in K,c. The target r enters only through
positive weights and imposes no additional output-bound assumption.
Restrict entries and target coordinates near theta0 to between half
and twice their base values, within their probability simplexes.
The K ratios change by factors between 1/4 and 4; the c ratios do the
same. Hence a single box D with endpoints ell_j(theta0)-log16 and
u_j(theta0)+log16 contains all these output boxes. Its j0 coordinate
is fixed at zero.

The pair set B=D x D is compact, is forward invariant for EVERY nearby
F_theta, and absorbs EVERY initial pair after two iterations. Its
closed boundary still consists of finite log coordinates and therefore
strictly positive profiles. No convergence premise for a zero profile
or a zero-containing matrix is introduced.

## 4. A fixed local contraction norm, including the zero modes

We recall the full local calculation from the
[universal local proof](../local_convergence/PROOF.md), to make its use
under target perturbations explicit. Let P0 be the balanced scaling of
K0, with row sums r0 and column sums c0. On the weighted-mean-zero
space H={z:c0 dot z=0}, the derivative of the ordinary log-column map
at its balanced fixed point is

    A=diag(c0)^(-1) P0^T diag(r0)^(-1) P0.                (8)

It is self-adjoint positive semidefinite in the c0 inner product.
Moreover

    <z,(I-A)z>_c0
      =(1/2) sum_(i,j,h) P0_ij*P0_ih/r0_i*(z_j-z_h)^2.

Strict positivity makes every projective eigenvalue lie in [0,1).
Let mu<1 be their maximum (zero when A vanishes on H). For mu<rho<1
choose 0<d<=(rho-mu)*(1-mu), and set

    E0(x,y)=||x||_c0^2-2<x,A y>_c0+<y,A y>_c0,
    E(x,y)=E0(x,y)+d*||y||_c0^2.                         (9)

This is positive definite, including zero eigenmodes. For the actual
pair derivative L(x,y)=(2A x-A y,x), modal substitution proves

    E0(Lz)<=mu E0(z), E0(x,y)>=(1-mu)||x||_c0^2,
    E(Lz)<=rho E(z).                                    (10)

Use the fixed anchor/weighted-mean-zero linear isomorphism, and the
fixed positive scaling conjugacy at K0, to pull this norm back to the
SAME E x E used in (2). Neither coordinate space nor norm varies with
theta. Thus ||D F_theta0(y0)||_*<1, including at rank-deficient K0.

The equation F_theta(y)=y has invertible state derivative I-D F at
(theta0,y0). The finite-dimensional implicit function theorem gives
a smooth nearby fixed state y*(theta), with y*(theta0)=y0. It is
necessarily a diagonal pair (s*(theta),s*(theta)). A projective fixed
column is an exact fixed column: equal target totals force its positive
eigenvalue to be one. It therefore represents the unique balanced
scaling direction, not an extraneous fixed state.

Joint derivative continuity now supplies a common radius a>0 and
q<1 on the balls ||y-y*(theta)||_*<=a such that

    ||D F_theta(y)||_*<=q,
    ||F_theta(y)-y*(theta)||_*<=q ||y-y*(theta)||_*.        (11)

To obtain a common radius, first choose a product neighborhood of
(theta0,y0) with derivative norm below q, then use continuity of
y*(theta) and halve the state radius. The second inequality is the
mean-value integral on its convex ball. All smaller concentric balls
are invariant and attracting. The one-column case is treated separately
and does not require a maximum over an empty projective spectrum.

## 5. Uniform finite entry follows from the all-pairs premise

Every z in the common compact B tends under F_theta0 to y0 by Section2.
Choose an integer n_z for which the distance is below a/4. Continuity
of that finite iterate gives a relatively open neighborhood O_z in B
whose image at time n_z lies in the radius-a/2 ball. Take a finite
subcover and let N be the maximum of its finitely many entry times.
Local invariance from (11) at theta0 shows

    ||F_theta0^N(z)-y0||_*<=a/2 for EVERY z in B.          (12)

No uniform convergence was assumed; the invariant local ball is what
permits the different covering times to be replaced by their maximum.

The finite iterate (theta,z)->F_theta^N(z) is jointly continuous and
B is compact. Shrinking the parameter neighborhood gives, uniformly
for z in B,

    ||F_theta^N(z)-F_theta0^N(z)||_*<a/8,
    ||y*(theta)-y0||_*<a/8.

Together with (12), the N-th image of B lies within 3a/4 of y*(theta),
strictly inside the common local basin. All initial pairs first enter B
in two steps, enter that local ball after N further steps and converge
by (11). The finite entry time and local rate are common to the chosen
parameter neighborhood, though no numerical values are supplied here.

## 6. Restore the SAME original matrix, targets and initialization

For any original positive auxiliary v use Q0=1/v,Q1=1. Its normalized
pair follows (2). If w=2x-y, the next matrix is the smooth expression

    X_theta(w)=diag(r/(K exp w)) K diag(S_theta(exp w)).   (13)

It is unchanged by adding a common scalar to w. Pair convergence
therefore makes the actual matrix history tend to the balanced scaling
of the SAME K. At an exact fixed direction b>0, S_theta(b)=b, so its
positive factors can be written a_i=r_i/(Kb)_i and b_j. Both row and
column marginals are exactly r,c. For original equal total C>0, (1)
and its projective dynamics are unchanged, while (13) and the row
factor are multiplied by C. Both ORIGINAL unnormalized targets are
thus retained. Every original positive v is covered uniformly after
the absorbing prefix; no bound on its size is assumed.

This proves the joint-neighborhood theorem in Section1. It covers
aperiodic histories and uses no period bound or period-exclusion result.

## 7. Compact uniform low-rank criterion and genuine rank-three points

Fix m,n, 0<alpha<=beta, and target lower bounds eta_r,eta_c>0 with
m*eta_r<=1 and n*eta_c<=1. Consider the compact parameter set

    C2={theta: rank K<=2, alpha/2<=K_ij<=2beta,
               sum r=sum c=1, r_i>=eta_r, c_j>=eta_c}.    (14)

The rank condition is closed, since it is equivalent to vanishing of
all 3-by-3 minors (and automatic for smaller shapes). Every point of
C2 has the joint open neighborhood just proved. A finite subcover,
or the elementary positive-distance lemma for a compact subset of an
open set, gives a single radius d0>0 whose parameter tube is contained
in the all-pairs convergent set.

Choose epsilon>0 less than min(d0,alpha/2). Suppose the actual positive
K has alpha<=K_ij<=beta, the targets satisfy the same lower bounds,
and there exists a real matrix Khat of rank at most two such that

    ||K-Khat||_F<epsilon.                                (15)

Then each entry of Khat is between alpha/2 and 2beta. With the SAME
r,c it belongs to C2, and the parameter distance to (K,r,c) is below
d0 (take the Euclidean product norm, so only the matrix changes).
Thus every positive initial pair converges for this actual K and these
targets. The epsilon is uniform over all these bounded parameters.

For m-by-3, let sigma=min_(||v||=1)||Kv||. A minimizer exists on the
unit sphere. Set Khat=K-(Kv)v^T. Then Khat v=0, so rank Khat<=2,
and ||K-Khat||_F=||Kv||=sigma. Hence sigma<epsilon suffices in (15).
For 3-by-n use a unit minimizer of ||K^T u|| and Khat=K-u(u^T K).
These are precisely the smallest of the three singular values. For
m,n>=3 the criterion therefore includes full-rank three-column and
three-row matrices, without an explicit computed singular-value cap.

Genuine rank-three points occur near EVERY rank-exactly-two K0. Choose
a nonzero 2-by-2 minor on rows i1,i2 and columns j1,j2, and a third
distinct row i3 and column j3. Add t>0 to entry (i3,j3) only. The
selected 3-by-3 determinant is exactly t times that nonzero 2-by-2
minor, since its value at t=0 is zero. The update has rank one, so
the whole updated matrix has rank exactly three. It remains positive,
and for sufficiently small t lies in the convergence neighborhood.
The same statement for a rank-one base follows by two sufficiently
small entry updates on two distinct rows/columns, or first passing
to a nearby positive rank-two base.

Positive rank-two bases can have arbitrarily large cross-ratios.
For example the positive 3-by-3 family in the
[earlier symmetric construction](../../3x3/symmetric_rank_three_convergence/PROOF.md)
has rank-two base cross-ratio M^2 for arbitrary M>1. Continuity of
cross-ratios and the rank-three entry perturbation preserve, say, more
than half that value for sufficiently small perturbations. Thus the
new full-rank three-column convergence region has unbounded contrast.
This is an existence statement, not a quantitative improvement of a
universal projective-diameter threshold.

## 8. Verification scope and the remaining rank-three problem

The essential new input is the complete unrestricted rank-two theorem.
Section2 supplies the exact ALL-pairs quantifier required by the earlier
openness proof. Sections3--5 justify joint target perturbations and
compact uniformity without assuming that global stability is always
open or that an arbitrary original-slice theorem implies it.

No numerical experiment, solver, witness search, interval calculation,
finite-cover computation or perturbation radius was used. The result
does not settle all full-rank 3-by-3, 3-by-n or m-by-3 data. It proves
a full open neighborhood around their entire positive rank-two locus,
and a qualitative uniform criterion on bounded positive parameter sets.
All source reviews and complete specialized Lean verification of this
new perturbation client remain separate gates. The completed rank-two
formal package is not silently attributed to this larger theorem.
No README edit is made.
