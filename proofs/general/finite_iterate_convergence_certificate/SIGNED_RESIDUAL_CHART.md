# A signed residual chart for the same diagonal perturbation target

Agent2, 2026-11-17 UTC. Complete derivation BEFORE a separate interval
graph version. The literal target is the reviewed
[calibration matrix box](CALIBRATION_ROUTE.md). This proof changes
the state coordinates and the derivative being certified: it uses an
ORDINARY rational chart derivative, not the old LOG-Jacobian product.
The frozen natural, centered and logarithmic graph sources and all
earlier candidate records remain unchanged.

## 1. The literal positive matrices and physical column map

For independent parameters 0<=d0,d1,d2<=delta<=1/2 set

    K_d=[[1+d0,11/2,10],
         [11/2,11/2+d1,11/2],
         [10,11/2,1+d2]].                              (1)

The actual row and column targets are both (C/3,C/3,C/3), where C>0
is the ORIGINAL total. Raw weights (1,1,1) give exactly the same
Sinkhorn column map, since both common factors C/3 cancel. Anchor
column2. For a positive extrapolated column z define

    m_i=(K_d z)_i, w_i=1/m_i,
    D_j=sum_i K_ij*w_i,
    S_d(z)_j=1/D_j,
    normalize(S_d(z))=(D2/D0,D2/D1,1).                (2)

Every denominator in (2) is positive. The actual projective inertial
recurrence has current profile u, previous profile v and extrapolated
input z=u^2/v. No literal periodic or convergent common scalar is
being assumed.

Put eta_i=K_i1-(K_i0+K_i2)/2. The exact small coefficients are

    eta=(-d0/2,d1,-d2/2),
    D1-(D0+D2)/2=sum_i eta_i*w_i.                     (3)

The second equality is an algebraic identity at the SAME input z.
It is not an interval subtraction rule: a new graph must evaluate
the right side using the small eta coefficients.

## 2. An exact chart and a thin global absorbing rectangle

For any positive anchored profile q=(q0,q1,1) define

    x=1/q0, e=1/q1-(x+1)/2.

This is a rational smooth bijection onto the open set

    A={(x,e): x>0, s(x,e):=(x+1)/2+e>0},
    q(x,e)=(1/x,1/s(x,e),1).                         (4)

Both maps are smooth, inverse and nonsingular everywhere on their
domains: differentiating q0=1/x and q1=1/s gives a triangular
Jacobian with determinant 1/(x^2*s^2)>0. Thus no direction has been
discarded by changing coordinates. The residual e may be NEGATIVE.

At an actual output of (2), equations (3),(4) give

    x_plus=D0/D2,
    e_plus=(sum_i eta_i*w_i)/D2.                      (5)

The first is a positive weighted average of K_i0/K_i2, with weights
K_i2*w_i. These three ratios are (1+d0)/10,1,10/(1+d2), all in
[1/10,10]. Also K_i2>=1, hence D2>=sum_i w_i. Since |eta_i|<=delta,

    1/10<=x_plus<=10, |e_plus|<=delta                (6)

for EVERY positive input and every parameter in (1). No reachable
subset, midpoint or finite sample is used to establish (6).

Let R_delta=[1/10,10] x [-delta,delta] and B_delta=R_delta x R_delta,
in CURRENT,PREVIOUS order (x,e,y,f). For delta<=1/2,

    s(x,e)>=(1/10+1)/2-1/2=1/20>0                   (7)

on the entire rectangle. Therefore B_delta is a compact convex
rectangle inside the open chart domain A x A. Every positive pair
enters B_delta after TWO updates, and it is forward invariant by
(6). Bounds (6),(7) hold uniformly, including all independent diagonal
parameters and all boundaries of the closed signed rectangle.

There are still FOUR free state coordinates. The two residual ranges
have width 2*delta; x and y have width 99/10. A positive delta never
allows deleting the e or f coordinates, setting them to zero, or
covering only a lower-dimensional slice.

## 3. The exact rational map and its ordinary state derivative

Write s=(x+1)/2+e and t=(y+1)/2+f. Applying (4) to the actual
current/previous extrapolation gives exactly

    z=(y/x^2,t/s^2,1).

With m,w,D as in (2) and N=sum_i eta_i*w_i, the chart pair map is

    G_d(x,e,y,f)=(X,E,x,e),
    X=D0/D2, E=N/D2.                                 (8)

Equations (2)--(5) prove exact conjugacy to the SAME physical inertial
column map. In particular G_d is smooth jointly in the parameters
and state on a neighborhood of [0,1/2]^3 x B_(1/2).

Here is an explicit rational derivative graph, with d held FIXED.
Use state-coordinate order xi=(x,e,y,f). The two nonconstant z rows
have derivatives

    dz0=(-2*y/x^3,0,1/x^2,0),
    dz1=(-t/s^3,-2*t/s^3,1/(2*s^2),1/s^2),
    dz2=(0,0,0,0).                                   (9)

For each state coordinate xi_h define

    dm_i,h=sum_j K_ij*dz_j,h,
    dw_i,h=-w_i^2*dm_i,h,
    dD_j,h=sum_i K_ij*dw_i,h,
    dN_h=sum_i eta_i*dw_i,h.

Then the two top rows of the ORDINARY Jacobian are

    dX_h=(dD0_h-X*dD2_h)/D2,
    dE_h=(dN_h-E*dD2_h)/D2,                           (10)

and its bottom rows are exactly

    (1,0,0,0), (0,1,0,0).                            (11)

All quantities are rational. The only reciprocal inputs in this
graph are positive x,s,m_i,D2. Signed values eta,e,f, derivative
entries, N and E must use full signed outward interval arithmetic.
There is no positive-lower-bound requirement on a residual or on a
diagonal increment itself.

A generic forward derivative implementation of the same rational
graph is equivalent. For each scalar value a and state gradient da,
the rules are d(a+b)=da+db, d(ab)=b*da+a*db and d(1/a)=-da/a^2
for a>0. Treat uncertain parameters as uncertain CONSTANTS with
zero state gradients. These rules derive (9)--(11); they do not
differentiate an interval intersection or its endpoints.

Keeping eta explicit is substantive. On the fixed compact domain
in (7), w_i and every dw_i,h are uniformly bounded, independently
of delta. Thus N and dN_h are O(delta), D2 has a uniform positive
lower bound, and E and all four dE_h are O(delta). This estimate
follows directly from |eta_i|<=delta. Subtracting large interval
D values in (3) would lose this automatic smallness. This fact alone
does not prove contraction of the whole four-dimensional map.

## 4. A finite certificate in ORDINARY chart coordinates

Fix a positive rational delta<=1/2 and integer M>=1. On the ENTIRE
parameter-state product

    [0,delta]^3 x B_delta

compute the actual states G_d^j(a) and the ordered product

    A_M(d,a)=DG_d(G_d^(M-1)(a))*...*DG_d(a).           (12)

This is D(G_d^M) in the SAME ordinary chart coordinates (x,e,y,f)
at every stage. It is NOT the old derivative in log profile space;
neither the old B block nor its companion multiplication may be
reused without a new change-of-coordinates identity. Equations
(9)--(11), or proved rational forward differentiation, specify the
literal derivative to be enclosed.

The sufficient acceptance condition is

    max_i sum_h |(A_M)_ih|<=1/2                       (13)

at every point of that product, proved by an exact complete interval
cover. Because B_delta is convex, the ordinary segment mean-value
integral makes G_d^M a 1/2-Lipschitz selfmap of B_delta. Banach gives
its unique fixed point there. G_d maps B_delta to itself and commutes
with its M-th power, so this point is also fixed by G_d itself.
Continuity of each of the finitely many residue iterates proves
convergence of the ENTIRE history, including aperiodic histories.
Two-step absorption supplies EVERY positive original pair.

At a pair fixed point the current and previous chart coordinates
coincide. Its inverse profile q* is positive and satisfies
normalize(S_d(q*))=q*. Write S_d(q*)=lambda*q*. For the original
r=c=(C/3,C/3,C/3), let a*=r/(K_d q*). The matrix
diag(a*) K_d diag(q*) has row sums r and column sums c/lambda.
Equality of totals forces lambda=1. The exact limiting matrix is

    diag(r/(K_d q*)) K_d diag(q*),                    (14)

with BOTH original marginals and the SAME original K_d. For any
positive original auxiliary v0, the cumulative column seeds are
Q0=1/v0,Q1=1. Normalize them and apply (4); they are arbitrary
positive chart-domain inputs covered by absorption and the proof.
The actual original matrix output is the continuous homogeneous
expression in the finite-iterate proof, so its convergence follows
from the profile pair convergence. No literal convergence of
cumulative or auxiliary scalars is asserted.

## 5. Completeness from a FIXED thick box at the rank-two source

The narrowing absorber alone must not be used as an unjustified
dimension reduction in a completeness argument. First FIX

    delta_bar=1/2, B_bar=B_(1/2).

It is a compact convex invariant box for every d in [0,1/2]^3,
with the uniform positive lower bounds (7). At d=0, K0 has ordinary
rank two and row/column sums 33/2. Its unique balanced profile is
(1,1,1), hence the chart pair fixed point is a0=(1,0,1,0), in the
INTERIOR of B_bar.

The completed rank-at-most-two theorem, with its actual all-pairs
bridge, says that EVERY positive profile pair converges at K0.
The smooth chart conjugacy proves that every a in B_bar converges
under G0 to a0. The universal local stability theorem transfers
through this nonsingular smooth change of coordinates: there is a
fixed norm ||.||_*, a convex ball about a0 inside B_bar, and q<1
such that ||DG0||_*<=q there. A smaller ball is forward invariant.
This uses the proven local result including zero modes, not an
assumption that all derivative eigenvalues are positive.

For each point of B_bar, eventual entry into that smaller ball is
stable under a neighborhood of the starting point. A finite cover
of compact B_bar gives a single entry time N, since earlier entries
remain in the invariant ball. Let

    L=max(1,sup_(a in B_bar)||DG0(a)||_*).

Invariance and the chain rule imply

    sup_(a in B_bar)||D G0^(N+k)(a)||_*<=q^k*L^N.

Fixed finite-dimensional norm equivalence makes the SAME supremum
tend to zero in coordinate infinity norm. Choose one finite M>=1
for which it is at most 1/4. Joint continuity of the finite product
(12) on compact [0,1/2]^3 x B_bar gives some positive delta<=1/2
such that

    sup_([0,delta]^3 x B_bar)||A_M||_infty<=1/3.       (15)

Only NOW restrict the state domain to B_delta, a subset of B_bar.
It keeps (15) and is the thin true absorber from Section2. The
parameter box may be chosen dyadic delta=2^(-k), k>=1. This proves
existence of a strict certificate margin for SOME finite M and
positive delta; it supplies no numerical choice of either one.

## 6. Exact signed interval evaluation and complete adaptive coverage

The reviewed fixed-p dyadic primitives apply unchanged to signed
values. Evaluate (8)--(12) with outward rounding after EVERY node.
Prove the required x,s,m_i,D2 reciprocal guards before division;
a failed guard is INCONCLUSIVE, never a positive epsilon replacement.
Independently prove (6),(7) from the exact source before intersecting
top-state enclosures with R_delta. Copy OLD current (x,e) for the
bottom output. Rounding may widen a state interval, but every actual
prefix remains in the proved absorber. Valid intersections cannot
discard an actual prefix or skip an unresolved cell.

If entry intervals for A_M are [l_ih/S,u_ih/S], the exact test is

    2*sum_h max(abs(l_ih),abs(u_ih))<=S               (16)

for ALL four rows. A certificate needs a complete cover of ALL
three parameter intervals and ALL four state intervals; signed
residual coordinates and boundary points are included.

Relative width hi/lo-1 is INAPPLICABLE to e,f or to a diagonal
parameter whose lower endpoint is zero. Instead declare fixed
positive rational scales t_j for every free source coordinate and
split an interval of maximal weighted width

    width_j=(hi_j-lo_j)/t_j.

All t_j=1 is the absolute-width version. Compare widths by exact
cross multiplication, break ties by fixed source order, and split
at the exact rational midpoint. Recurse on BOTH closed children.
The selected weighted width exactly halves in either child. If s
root coordinates are nondegenerate, after at most s splits on any
branch its maximum weighted width halves: each coordinate still
above half the old maximum must be selected before a narrower
one, and cannot remain above it after that selection. Thus at
depth h the maximum is at most R0*2^(-floor(h/s)). Finite positive
fixed scales make the actual mesh tend to zero. Degenerate inputs
are not split, and s=0 is a single point case.

The two children union to their parent, including the midpoint.
Induction proves that accepted leaves of a complete finite binary
tree cover the root. Budget/depth/time exhaustion with any unresolved
node is INCONCLUSIVE. PASS requires every leaf accepted by (16),
not just the first successful path. No signed coordinate is omitted.

## 7. Refinement completeness and fair finite recipes

For fixed finite M, every rational state and derivative node in
(8)--(12) is smooth on the compact parameter-state domain and each
required denominator has a positive minimum. Negative or zero
NUMERATORS do not obstruct interval consistency. The same finite
expression induction as in the dyadic proof gives uniform strong
consistency O(mesh+2^(-p)), including all signed derivatives and
ordered products. For sufficiently fine mesh and large p every
positive denominator guard passes. Proved absorber intersections
only tighten this enclosure.

For the M,delta of (15), choose mesh and precision so that every
return entry enclosure is within less than 1/24 of its actual value,
uniformly on a cell. Then each computed row sum is strictly below
1/3+4/24=1/2; use a strict error less than 1/24. A finite grid or
the deterministic weighted-width full tree detects (16). In
particular the tree has a finite successful depth once the actual
input mesh threshold and precision have been reached.

A complete semidecision enumeration must fairly vary M, positive
dyadic delta, precision p, cover depth and resource budgets. For
example enumerate delta=2^(-k), k>=1, with increasing bounds on ALL
these integers. No unresolved candidate may block the others
forever. State-only splitting is also complete for this calibration
when delta itself is allowed to shrink: for the fixed M, the finite
graph is uniformly continuous near d=0, so a sufficiently small
whole parameter box contributes arbitrarily small interval widths,
and then state mesh and precision remove the remaining widths.
At a fixed wide delta, only shrinking state cells is not generally
complete; the all-input weighted-width cover avoids that omission.

## 8. Separate schema, controls and unchanged scope

A new method/schema must declare ORDINARY signed-residual chart
coordinates, actual current-first order (x,e,y,f), the independent
diagonal source box, anchor2, and equal uniform original targets of
total C. It reconstructs (1), eta in (3), positive chart bounds (7),
the small-numerator update (8) and the literal derivative (9)--(12).
It must record M,p, exact rational delta/root endpoints, fixed split
scales/order/depth/budgets and all input/source hashes. It must
enforce dimension/order/positivity guards without incorrectly
requiring signed residuals or zero diagonal increments to be positive.

Independent exact controls must compare this rational chart update
against direct positive-profile physical updates, at zero and
nonzero independent perturbations and signed nonzero residuals.
They must verify the derivative with an independent exact quotient
rule or rational automatic derivative, the ordered multi-step
product, and preservation of both residual and previous-state
coordinates. Nonzero uncertain parameter intervals, endpoint
cases, signed interval containment and complete-cover failure
semantics require their own controls before use. Point controls
alone do not prove coverage or a positive perturbation radius.

For equal positive increments d0=d1=d2=epsilon, the exact rank-three
and balanced-limit identities in the calibration paper remain
unchanged. A future PASS would certify every independent diagonal
increment in its stated box, not merely that correlated subfamily.
No accepted certificate, actual positive delta, interval evaluation,
new source graph or numerical trajectory has been produced here.
The original and centered papers, all old900/f548 implementations
and all earlier INCONCLUSIVE records are preserved.
