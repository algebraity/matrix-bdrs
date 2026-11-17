# A deterministic adaptive binary cover for the dyadic certificate

Agent2, 2026-11-17 UTC. Complete companion BEFORE cover implementation.
The fixed-precision arithmetic, literal physical LOG Jacobian,
invariant profile box and exact row-norm test are those of
[DYADIC_INFINITY_ROUTE.md](DYADIC_INFINITY_ROUTE.md), frozen SHA27357a72.
That source is unchanged. This note proves deterministic refinement,
complete closed coverage and the exact companion-product identity.
No interval/search code, certificate or execution is supplied here.

## 1. Root domain and one deterministic decision at every node

Fix strictly positive rational raw parameter bounds P and an invariant
strictly positive rational profile box D, with the actual anchor equal
to one. The root is the EXACT rational rectangle

    X=P x D x D.

Its coordinates are the actual K entries, raw row/column weights and
the nonanchor current/previous profile entries, in one prescribed
order. Degenerate coordinates are retained as constants. No derived
Jacobian entry is an independent input coordinate. In the diagonal
calibration, use the positive K_ii coordinates, not the increments
d_i with lower endpoint zero; delta defines the source box.

For fixed integers M>=1 and p>=0, evaluate the prescribed physical
interval graph afresh on EACH node. Its arithmetic has common dyadic
scale S=2^p, positive reciprocal guards, any declared proved range
intersections and the actual ordered LOG-Jacobian return product.
Accept the node only if every guard passes and every row satisfies

    2*sum_j max(|lower_ij|,|upper_ij|)<=S.              (1)

These lower/upper quantities are the integer endpoint numerators.
They are not derivatives of the profile map in profile coordinates.
If the norm test or a reciprocal guard is unresolved, select a
nondegenerate exact input interval [l_j,h_j] maximizing

    R_j=h_j/l_j-1=(h_j-l_j)/l_j.

Ties use the first coordinate in the fixed source order. Since all
l_j are positive, comparisons require only exact positive-rational
cross products. Split at the EXACT rational midpoint m_j=(l_j+h_j)/2
and recurse on BOTH closed children [l_j,m_j] and [m_j,h_j]. All other
intervals stay unchanged. A deterministic first implementation uses
left child before right child.

The splitting endpoints are exact CONTROL data; they are not rounded
to the evaluation precision p. Only their copies supplied to interval
evaluation are rounded outward. Otherwise a narrow interval could
receive an endpoint midpoint and refinement could silently stall.

## 2. Maximum relative width decays along every unresolved branch

Let R=(h-l)/l>0 for the selected interval. Its left child's relative
width is R/2. The right child's relative width is

    (h-l)/(h+l)=R/(2+R)<=R/2.                          (2)

Exact midpoint splitting keeps both child intervals nondegenerate and
strictly positive. Every other relative width is unchanged. Let s be
the number of nondegenerate FREE input coordinates at the root; this
includes nondegenerate parameters as well as state coordinates.
Assume s>0. Their number stays s at every finite descendant.

At any node let Rmax be the current maximum. Whenever a coordinate
has width ratio greater than Rmax/2, a maximal-width split removes
one such coordinate: the selected ratio was at most Rmax and its
child ratio is at most Rmax/2. Ratios never increase. Thus after at
most s further splits along ANY branch, every ratio is at most
Rmax/2. Repeating this argument proves that at depth t

    max_j R_j <= Rroot*2^(-floor(t/s)).                (3)

Let U be the largest upper endpoint in the finite root rectangle.
The absolute width of a descendant interval is l_j R_j<=U R_j.
Hence its total maximum coordinate width is at most

    U*Rroot*2^(-floor(t/s)),                           (4)

which tends uniformly to zero with depth. The s here is the number
of free root INPUT coordinates, not merely the log-state dimension
2(n-1). Using only that smaller dimension would omit parameter widths.

If s=0, the root is a point. There is no legal split; its single
evaluation either passes or remains inconclusive. Increasing precision
or changing the outer iterate/box candidate is then a separate action.

## 3. A full finite tree covers its root exactly

The two closed children of an exact midpoint split have union equal
to their parent. They overlap at the midpoint, which causes no gap.
Induction on a finite full binary tree therefore proves that its
leaf rectangles cover the entire root X, including every boundary
point. This proof is independent of the split choices or early accepted
leaves. A valid accepting tree must have BOTH children at each internal
node and an accepted norm test at EVERY leaf.

Combining the cover with the dyadic enclosure theorem gives the
uniform actual bound ||D F_theta^M||_infty<=1/2 on the entire convex
log absorber for every theta in P. The previously proved invariant
absorber, Banach/commutation/residue argument and SAME-original
reconstruction then cover every initial pair, periodic or aperiodic.

A maximum depth H>=0 makes every attempted tree finite, with at most
2^(H+1)-1 nodes. If an unresolved node is at depth H, or a separate
node/time/memory budget is exhausted, the WHOLE candidate is
INCONCLUSIVE. Accepted siblings do not fill that missing branch.
Malformed source data or arithmetic failures cannot produce PASS.
An empty interval intersection cannot justify discarding a node.

The only PASS condition is that the traversal has finished with a
full finite accepted-leaf cover and no unresolved branch. No finite
failure or budget exhaustion implies divergence, a periodic orbit,
or absence of some other convergence certificate.

## 4. Exact factored multiplication of a companion Jacobian

Let k=n-1. At a physical stage the log Jacobian and an accumulated
return product are partitioned by CURRENT-first row blocks as

    J(B)=[[2B,-B],[I_k,0]],
    W=[Wtop; Wbottom],

where Wtop,Wbottom each have k rows and 2k columns. Ordinary block
matrix multiplication and distributivity give the exact identity

    (J(B)W)top = 2B*Wtop-B*Wbottom
               =B*(2Wtop-Wbottom),
    (J(B)W)bottom = Wtop.                              (5)

Thus begin with W=I_(2k), compute T=2Wtop-Wbottom using the OLD
blocks, then newtop=B*T and newbottom=OLD Wtop. Do not overwrite a
source block before both right-hand sides have been formed. After
M stages this has exactly the required order J_(M-1)...J_0.

The interval program may evaluate (5) with the already proved
outward primitives: doubling, subtraction, rounded signed products
and exact sums. It encloses the SAME real matrix by the exact identity
and expression induction. Its intervals need not coincide with the
unfactored program's intervals, nor are they always tighter. The
expression-graph version must therefore specify this factoring.

The top multiplication uses 2k^3 scalar products, rather than the
4k^3 products in separately forming 2B*Wtop and B*Wbottom; the bottom
block is copied. This is an arithmetic-count observation, not a
runtime or certificate-size bound. All signed bounds and common
precision requirements remain in force.

## 5. Completeness needs sufficient precision as well as depth

Suppose one outer candidate has the actual uniform return norm at
most 1/3 on X. The dyadic proof supplies, for its fixed finite graph,
a positive omega0 and finite entry-error constant C, uniformly on
this compact positive domain. Every guard passes and every node
accepts whenever its input width eta and precision obey a sufficiently
small bound on eta+2^(-p); for example the row-error part is ensured
by C*(eta+2^(-p))<1/(6d), d=2(n-1).

Choose p sufficiently large and then eta0>0 so this condition and all
positive denominator conditions hold whenever eta<=eta0. Equation
(4) supplies a finite H for which every depth-H node has that small
width. Every branch either accepts earlier or accepts by depth H.
The whole tree is finite. A node budget at least 2^(H+1)-1 suffices
if one is imposed. If s=0, the sufficiently precise point evaluation
already supplies the conclusion without splitting.

This proves existence of an accepting finite adaptive recipe under
the same strict uniform norm condition as the nonadaptive proof.
It does not prove termination at an arbitrary fixed p or for a true
bound merely equal to 1/2 with no room for rounding. Long finite
powers provide the stronger 1/3 margin under the all-pairs premise.

For the full semidecision procedure, enumerate fairly the iterate
length M, dyadic precision p, maximum depth H and rational parameter
boxes shrinking around the input, with source positivity and a fixed
coarse positive absorber. Increase operational budgets fairly as
well, if checks are interrupted. Each finite recipe is replayable.
The all-pairs theorem supplies some M and some sufficiently small
parameter box with strict margin; the argument above supplies p,H.
Fair enumeration must eventually reach and finish such a candidate.

For the diagonal calibration one may instead enumerate delta=2^(-a)
and its P_delta boxes. A true margin on some positive P_delta is
needed; subdivision alone cannot remove genuinely bad parameters.
The generic tree here splits nondegenerate parameters and states.
A distinct STATE-ONLY variant needs separate control of the excluded
parameter dependency for a general completeness proof. Outer box/delta
refinement making those widths small is one sufficient mechanism.
Such a variant needs its own explicit split-mask schema; state mesh
refinement alone gives no automatic control of fixed nonzero parameter
uncertainty.

## 6. Finite recipe, replay and exact control requirements

A finite adaptive certificate recipe extends the dyadic schema with:

* exact rational positive root P,D, shape, actual anchor and fixed
  free-coordinate order; the anchor intervals are exactly {1};
* integers M>=1,p>=0,H>=0 and the fixed threshold 1/2;
* cover method deterministic_relative_midpoint_binary_v1, maximal
  relative-width choice with first-coordinate tie break, closed
  children, and left-first traversal;
* the precise physical interval expression-graph version, including
  factored companion multiplication if used and every proved range
  intersection;
* any operational node budget and its INCONCLUSIVE semantics.

The verifier reconstructs the exact tree from this recipe; it must
not trust producer leaf bounds, a claimed coverage flag or an omitted
branch. Re-evaluation uses the SAME p on every node and recomputes
the full physical finite-iterate interval product. Control comparisons
and midpoints remain exact rational operations even when their
denominator precision exceeds p. No floating width comparison or
rounded midpoint may choose the split.

The committed result can remain a small recipe plus source/input
fingerprints, actual execution attribution, counts and a final status.
Raw traversal traces and temporary evaluation data belong under
.work. Independent replay checks the mathematics afresh, rather
than trusting a raw trace. A trace digest alone is not a coverage
proof. A timeout, crash or unfinished stack never becomes PASS.

This is a before-code companion only. The fixed dyadic proof27357a72,
general finite-certificate proof5349e18c and all earlier frozen proof
sources are unchanged. No adaptive implementation, interval run,
actual positive delta, matrix certificate or general rank-three
convergence theorem has been produced here. Full independent root,
Agent3 and Agent4 paper gates must precede specialized cover code.
