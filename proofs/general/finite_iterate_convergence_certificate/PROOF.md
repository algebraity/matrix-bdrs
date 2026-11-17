# A finite rational certificate for all-pairs global convergence

Coordinator, 2026-11-17 UTC. Complete derivation before implementation.
The certificate proves convergence of every trajectory by contraction
of one finite iterate on a global absorbing set. Its iterate length is
not a proposed orbit period. The completeness argument uses the
[universal local stability proof](../local_convergence/PROOF.md) and the
finite-entry mechanism in the fully reviewed
[rank-two neighborhood theorem](../rank_two_neighborhood_convergence/PROOF.md).
No numerical certificate or new matrix convergence instance is supplied
by this paper alone.

## 1. Physical parameters and exact rational state coordinates

Fix finite nonempty I,J, with n=|J|>=2 and one actual anchor j0.
Let theta=(K,rbar,cbar) be positive data. To specify physical equal-total
targets, for any C>0 set

    r=C*rbar/sum_i rbar_i, c=C*cbar/sum_j cbar_j.

Write Shat(Q)=cbar/[K^T(rbar/(KQ))]. The actual physical column map is
S(Q)=[sum rbar/sum cbar]*Shat(Q), so both have EXACTLY the same
normalized projective map. This permits ordinary positive parameter
boxes without silently requiring every box point to satisfy a marginal
mass equation. Both original physical targets are retained in the final
matrix reconstruction.

Let normalize(Q)=Q/Q_j0. Represent current and previous directions by
positive u,v with u_j0=v_j0=1, and define

    z=u^2/v,
    H_theta(u,v)=(normalize(Shat(z)),u).                 (1)

Every entry is a rational function of the positive entries of theta,u,v.
In the SAME anchored logarithmic space E={x:x_j0=0}, let

    F_theta(x,y)=(pi log Shat(exp(2x-y)),x),
    pi(w)=w-w_j0*1.                                    (2)

The coordinatewise exponential conjugates (2) and (1). F is smooth on
the whole real pair space, jointly in positive parameters. We use the
CURRENT-first order throughout. The pair dimension is d=2(n-1).

## 2. A rational common absorbing box and the actual log Jacobian

Take any closed rational parameter box P whose lower entry bounds are
strictly positive. For j!=j0 set

    L_j=(cbar_j^-/cbar_j0^+)*min_i(K_i,j0^-/K_i,j^+),
    U_j=(cbar_j^+/cbar_j0^-)*max_i(K_i,j0^+/K_i,j^-).

The signs +/- denote exact interval endpoints, not directional limits.
The positive weighted-mean ratio identity proves

    L_j<=normalize(Shat(Q))_j<=U_j                      (3)

for EVERY positive Q and EVERY theta in P. Choose any rational positive
box D with endpoints l_j<=L_j and h_j>=U_j, and anchor interval {1}.
Enlarging it, for example to l_j=L_j/2 and h_j=2U_j, is allowed.
The profile pair box D x D is invariant under (1), and every arbitrary
positive initial pair enters it in two iterations. Its logarithmic
image B is a fixed compact convex box in E x E, invariant under (2).

All derivatives can be evaluated rationally, WITHOUT exponentiating a
floating logarithm. At a positive extrapolated input z define

    m_i=sum_j K_ij*z_j,
    pi_ij=K_ij*z_j/m_i,
    nu_j=sum_i rbar_i*pi_ij,
    alpha_ij=rbar_i*pi_ij/nu_j,
    P_jh=sum_i alpha_ij*pi_ih.                           (4)

The exact ordinary log-column derivative is P. Each pi_i and alpha_.j
is a positive probability vector; no target lower bound is dropped.
After anchoring its derivative is the (n-1)-square matrix

    B_jh=P_jh-P_j0,h, j,h!=j0.

Consequently the actual log-pair derivative is

    J_theta(u,v)=[[2B,-B],[I,0]].                        (5)

For a positive integer M, compute the literal states H_theta^t(u,v)
and the ordered product

    J_M(theta,u,v)=J_theta(H^(M-1)(u,v)) ... J_theta(u,v).
                                                               (6)
This is D(F_theta^M) at (log u,log v), by the chain rule. Its entries
are rational functions of theta,u,v. In particular the column masses
affect subsequent states in (6), even though they cancel from a single
stage derivative at a specified input. They may not be omitted from
the finite-iterate certificate.

One convenient exact state update is

    u_j^+=(cbar_j/cbar_j0)*z_j*nu_j0/nu_j, v^+=u,        (7)

since z_j0=1. Every division in (4),(7) has a strictly positive
denominator on the positive domain. Thus these formulas form a finite
rational expression using only exact sums, products and positive
quotients, followed by the signed derivative products in (5),(6).

## 3. The finite certificate and its exact acceptance rule

A certificate contains the following FINITE rational data:

* the positive parameter box P and a rational profile box D satisfying
  the checked output inequalities (3);
* an integer M>=1 and a rational symmetric positive definite d-square
  matrix Q;
* a finite closed rational rectangular cover of P x D x D;
* on each cover cell, exact rational interval evaluation of (4)--(7)
  and (6), followed by all leading principal minors of

        R(theta,u,v)=(3/4)Q-J_M(theta,u,v)^T Q J_M(theta,u,v).

The checker must reconstruct every interval expression and verify that
EVERY leading principal minor interval has strictly positive LOWER
endpoint on EVERY cell. It also checks Q itself by its exact positive
leading principal minors, positivity of the parameter/profile lower
endpoints, all box-cover inclusions and output bounds. Supplied interval
claims are not trusted without recomputation. A uniform dyadic grid is
one simple finite cover format; adaptive cells require an exact cover
check and may not leave uncovered boundary points.

Rational interval arithmetic encloses addition, subtraction and
multiplication by endpoint operations; division by a positive interval
uses its reversed reciprocal endpoints. No rounding or floating point
is needed. Leading minors can be evaluated by the finite determinant
expansion. Dependency overestimation makes a cell inconclusive rather
than unsound. A zero or negative lower bound causes rejection or further
subdivision, not a negative conclusion about convergence.

By the exact Sylvester criterion, acceptance proves at every actual
point in P x D x D

    R>0, hence J_M^T Q J_M <=(3/4)Q.                    (8)

The positive-leading-minors criterion itself follows by symmetric
elimination: its successive Schur pivots are Delta_k/Delta_(k-1)>0,
with Delta_0=1. Congruence with the resulting positive diagonal matrix
proves positive definiteness. Conversely a positive definite matrix
has positive principal determinants. No numerical eigenvalue estimate
replaces this exact test.

The actual matrix R is symmetric. Intervals need not infer that
symmetry independently: they enclose the literal symmetric expression.
Acceptance therefore gives the UNIFORM derivative bound
||D F_theta^M||_Q<=sqrt(3/4)<1 on the whole logarithmic B, for every
actual theta in P.

## 4. Soundness: one certificate covers every entire trajectory

Because B is convex, the mean-value integral on each log segment and
(8) prove that F_theta^M is Lipschitz on B with factor sqrt(3/4).
The set B is closed in a finite-dimensional normed space, is nonempty
and complete, and F_theta^M maps B into itself by its invariance.
Banach contraction gives a unique M-return fixed point y* in B,
with convergence of all M-step histories in B to y*.

It is also a ONE-step fixed point. Indeed F_theta(y*) belongs to B,
and commutation of iterates gives

    F_theta^M(F_theta(y*))=F_theta(F_theta^M(y*))=F_theta(y*).

Uniqueness of the M-return fixed point in B implies F_theta(y*)=y*.
Every residue class modulo M tends to y* by continuity of the fixed
finite maps F_theta^s, 0<=s<M. Since there are finitely many residues,
the ENTIRE one-step history tends to y*. Arbitrary initial pairs first
enter B after two steps, so they are all included.

A fixed pair has form (s*,s*) and gives Shat(b) proportional to b,
where b=exp s*>0. For the ACTUAL equal-total physical targets let
S(b)=lambda b and a=r/(Kb). The positive matrix diag(a)K diag(b)
has row sums r and column sums c/lambda. Equality of their total masses
forces lambda=1. Thus the limiting matrix is exactly

    diag(r/(Kb)) K diag(b),                              (9)

with BOTH original prescribed marginals. The exact original cumulative
start is Q0=1/v0,Q1=1 for EVERY positive original auxiliary v0.
Its pair follows (2), and the actual matrix after a step is

    diag(r/(K exp(2x-y))) K diag(S(exp(2x-y))).           (10)

This expression is continuous and invariant under common column scale.
Pair convergence therefore proves original matrix convergence to (9),
with positive factors of the SAME original K. No literal convergence
of auxiliary scalars or cumulative scales is asserted.

The integer M has bounded the derivative of a finite ITERATE. It is
not a bound on possible periods. Acceptance excludes every nonfixed
periodic orbit and every aperiodic failure on the absorbing set at once.

## 5. Why all-pairs convergence implies a contracting finite power

Fix positive parameters theta0, and suppose EVERY positive initial pair
converges to its unique balanced direction. Use ANY common compact
absorbing log box B as in Section2, including one built from a larger
positive parameter box around theta0. All its points are finite log
states and are covered by that all-pairs premise.

The universal local stability proof supplies a positive definite
quadratic norm ||.||_* and a convex ball around the fixed state y0
on which ||D F_theta0||_*<=q<1. It includes rank-deficient matrices;
zero derivative modes are not discarded. A smaller concentric ball
is forward invariant. Global attraction and a finite cover of B give
one integer N for which EVERY F_theta0^N(z), z in B, lies in that
smaller invariant ball. The finite-cover maximum works because points
entering earlier stay in it; pointwise convergence alone is not being
assumed uniform.

Set L=max(1,max_(z in B)||D F_theta0(z)||_*), which is finite by smoothness
and compactness. Since B is invariant, the first N derivative factors
along any orbit have norm at most L. The remaining k factors have norm
at most q. The actual chain rule therefore gives

    sup_(z in B)||D F_theta0^(N+k)(z)||_* <=q^k L^N.      (11)

Choose k sufficiently large that the right side is at most 1/4, and
M=N+k>=1. Thus one FINITE power contracts the entire B. No orbit-period
exclusion, finite return graph or unproved bound on periods appears.

Write its quadratic norm matrix as Q*. It may have irrational entries.
Choose a rational symmetric Q with

    (3/4)Q* <= Q <= (5/4)Q*.

Such Q exists by density of rational matrices and openness of the
positive definite cone. Equation (11) gives uniformly

    J_M^T Q J_M <= (5/48)Q < (1/4)Q.                    (12)

For example the first inequality follows from
(5/4)*(1/16)Q* <=(5/48)Q. Only a strict margin is needed.
Joint continuity of the finite-iterate derivative on compact B
then gives a positive parameter neighborhood on which

    J_M^T Q J_M <= (1/2)Q.                              (13)

The SAME B remains invariant if this neighborhood is kept inside the
coarse parameter box that supplied its output bounds. Its center fixed
point need not be computed or rational. The certificate checks the
derivative on B and then derives the fixed point in Section4.

## 6. Rational interval refinement is complete for a strict certificate

The base theta0 may have REAL positive entries. Choose a coarse positive
rational parameter box with theta0 in its interior, and a smaller closed
rational box P around theta0 inside the strict neighborhood in (13).
Retain the coarse rational profile box D from above. Density of rational
endpoints supplies these boxes even when theta0 is irrational. The
matrix R in Section3 then satisfies uniformly

    R >=(1/4)Q>0

on the compact positive P x D x D. Its finitely many leading principal
minors have strictly positive minima on that compact set.

Every intermediate expression in the rational evaluation (4)--(7) and
(6) is continuous on this compact positive domain, and every denominator
is bounded away from zero. A finite-expression induction proves that
the widths of its natural rational interval evaluations tend uniformly
to zero as the input cell diameters tend to zero. Addition and products
preserve this property on bounded ranges; positive reciprocals preserve
it because of the uniform lower denominator bound. The same reasoning
applies to the finite determinant expansions. Correlations between
repeated variables can slow convergence of interval widths, but do not
prevent their convergence to zero for a fixed finite expression.

Therefore a sufficiently fine FINITE rational grid of P x D x D has
strictly positive lower endpoints for all these minors on every cell.
It supplies a certificate satisfying Section3. This proves existence
of finite rational certificate data whenever the input has all-pairs
global convergence. It proves an entire neighborhood of that input;
neither the base parameters nor the unknown fixed point are required to
be rational for this existence statement. It does not supply an efficient
grid size or M bound.

For n=1 the state is zero-dimensional and the original algorithm
reaches its prescribed one-column matrix directly. It needs no Q or
Sylvester test.

## 7. A semidecision procedure and the new rank-two application

An exact fair enumeration can search for these finite data. First
choose a coarse positive rational parameter box, for example entrywise
half-to-double the given rational positive input, and its enlarged
rational absorbing D. D remains fixed during the search. Enumerate
integers M>=1, rational symmetric positive definite Q, smaller positive
rational parameter boxes P around the input, and finite rational grids
of P x D x D. At stage h inspect a finite collection with bounded M,
bounded rational numerator/denominator heights and bounded grid depth,
and increase all bounds fairly. Each exact candidate check is finite.
No infinite search over Q or grid depth is allowed to block other M.

Soundness says that every accepted candidate proves all-pairs global
convergence and SAME-original convergence. Sections5--6 say that, if
the rational input has all-pairs convergence, some candidate eventually
passes. Thus this is a SEMIDECISION procedure for that stronger global
property. Failure to find a certificate in finite time proves nothing;
if the property fails the procedure may run forever. Convergence only
from the fixed original-current-one slice is not silently substituted
for the all-pairs premise in the completeness direction.

The completed ordinary-rank-at-most-two theorem supplies this all-pairs
premise by the exact original column-gauge and positive-matrix-ratio
bridge in the neighborhood proof. Consequently the procedure is
guaranteed to terminate for every positive RATIONAL rank-at-most-two
base with positive rational target weights. It also terminates at
rational full-rank inputs in the proven all-pairs neighborhoods.
Every all-pairs-convergent REAL positive base also belongs to the interior
of some rational certified parameter box by Section6. Enumerating all
accepted finite rational certificate data therefore gives an effectively
open cover of the entire all-pairs convergence set. Testing membership
of an arbitrary irrational input still requires an exact input interface;
no algorithm for representing arbitrary real numbers is asserted.

For m-by-3 and 3-by-3 the column-pair dimension is four. For 3-by-n
the direct column certificate has dimension 2(n-1); a four-dimensional
ROW-side client would require its separate exact row-map, derivative,
absorber and all-pairs bridges. The algorithm is not identified with
its transpose to obtain that reduction. No such row client is assumed
in this paper.

## 8. Status and implementation obligations

This proof turns a global trajectory assertion into a finite sufficient
certificate and proves completeness of exact rational refinement under
the deliberate all-pairs premise. It supplies neither a certificate
for a particular new full-rank matrix nor an actual numerical radius.
It does not prove convergence of every positive 3-by-3 matrix.

All mathematical/source reviews must precede specialized implementation.
A production checker must enforce positive denominators, the exact
anchor and current-first order, complete closed-cell coverage, the
literal ordered derivative product, exact rational arithmetic and
positive Sylvester lower bounds. Its claimed physical input box and
both equal-total marginals must match the original map. Guidance from
floating or high-precision numerical derivatives alone is not a result.
Complete Lean verification must separately bridge the rational profile
updates, actual log derivative, interval inclusions, contraction and
SAME-original reconstruction. No interval precision, solver verdict,
new numerical run, formal client or README change is claimed here.
