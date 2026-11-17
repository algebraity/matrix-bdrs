# A parametric centered enclosure for positive profile states

Agent2, 2026-11-17 UTC. Complete companion BEFORE a new graph version.
The actual map, dyadic arithmetic and complete cover are the reviewed
[finite-iterate proof](PROOF.md), [dyadic route](DYADIC_INFINITY_ROUTE.md)
and [adaptive route](ADAPTIVE_COVER_ROUTE.md). All existing sources and
candidate records remain unchanged. This note supplies an additional
STATE enclosure; it does not replace the actual LOG-Jacobian product
or claim that any earlier inconclusive candidate will pass.

## 1. The same physical map and a positive state rectangle

Let theta=(K,rbar,cbar) range over the actual positive parameter box P.
Use the fixed actual anchor j0 and normalized current/previous profiles
u,v, with u_j0=v_j0=1. Write k=n-1 and y=(u_free,v_free) in R^(2k).
The literal positive-profile map is

    H_theta(u,v)=(h_theta(u,v),u),
    h_j=normalize(Shat_theta(u^2/v))_j, h_j0=1.         (1)

No target normalizer or uncertain parameter is replaced by a point.
The physical targets of original common total C remain
r=C*rbar/sum rbar and c=C*cbar/sum cbar. They give the same normalized
map (1) as the raw weights.

At a stage suppose Y=U x V is a rectangle of dyadic state intervals
at the current evaluation scale S=2^p. All its lower endpoints must
be strictly positive, with the two anchor intervals exactly {1}.
The actual prefix is known to be enclosed by Y. The full positive
rectangle Y, not just a sample or its reachable subset, is used for
the state derivative bounds below.

The source validator has already proved the global positive output
box D from the weighted-ratio inequalities, for every theta in P
and EVERY positive input pair. Thus h_theta(y) belongs to D even
when a rounded Y endpoint or a state center lies slightly outside
the exact source D. This global fact justifies using D in the
top-output derivative bounds on the entire segment.

## 2. Derive the actual positive-profile state Jacobian

Put z=u^2/v. Retain the actual finite probabilities at this input:

    pi_ij=K_ij*z_j/(Kz)_i,
    nu_j=sum_i rbar_i*pi_ij,
    alpha_ij=rbar_i*pi_ij/nu_j,
    P_jh=sum_i alpha_ij*pi_ih,
    B_jh=P_jh-P_j0,h, j,h!=j0.                       (2)

These are the SAME quantities as the existing natural interval graph.
The anchored derivative of log h with respect to log z is B. Since
log z=2 log u-log v, the chain rule gives the actual state derivative
in POSITIVE profile coordinates:

    partial h_j/partial u_h = (h_j/u_h)*2B_jh,
    partial h_j/partial v_h = -(h_j/v_h)*B_jh.          (3)

Here h_j is the NORMALIZED output component in (1), not an unnormalized
Sinkhorn column. Both input denominators are positive. The bottom
component of H has derivative (I_k,0) and is exactly the old u.
The anchor output is identically one, with zero free-coordinate
derivatives. B may have signed entries; no monotonicity of its
anchored rows is assumed.

Equation (3) is also the diagonal change-of-coordinates identity

    D_y H=diag(H(y))*J_log(y)*diag(y)^(-1),

on the free pair coordinates, with J_log=[[2B,-B],[I,0]]. The bottom
identity follows because its output and current input coincide.
This derives a state-enclosure Jacobian only. The certificate continues
to accumulate the actual LOG Jacobians J_log, in their original order.

## 3. Natural bounds and an exact dyadic state center

On P x Y, first run the existing natural interval stage evaluation.
Retain its OLD anchored block interval B(P,Y). Compute its natural
normalized top-output interval, intersected with the independently
proved D; denote the result N_j(P,Y). Every actual h_j(theta,y), for
theta in P,y in Y, lies in N_j by the global output property in
Section1. An empty intersection is a failed guard, never an accepted
or omitted cell.

Choose the exact midpoint of EACH free STATE interval, without
centering the parameters. For an interval [l/S,u/S] set

    center=(l+u)/(2S),
    state-center=[(l-u)/(2S),(u-l)/(2S)].              (4)

The center is a positive exact dyadic at precision at most p+1 and
lies inside the original interval. Degenerate intervals have their
own exact point as center. Keep both actual anchor centers equal
to one, with displacement identically zero.

No floating midpoint or point obtained by rounding toward an endpoint
is substituted for this control value. To evaluate at precision p,
the center point enclosure has integer endpoints

    (floorDiv(l+u,2),ceilDiv(l+u,2)),                  (5)

and the displacement enclosure has endpoints

    (floorDiv(l-u,2),ceilDiv(u-l,2)).                  (6)

Both pairs are interpreted over S. These are exact outward enclosures
of (4), with signed floor/ceil as in the frozen dyadic proof. In
particular (6) is symmetric, and remains exactly zero for a point
interval. One may instead use a proved wider outward subtraction,
but its different rounding graph must be declared. Equations (5),(6)
specify the first proposed version.

Let yCenter be the vector of exact centers in (4). Compute an interval
enclosure C_j(P,yCenter) of h_j(theta,yCenter), retaining the WHOLE
original parameter uncertainty P in that evaluation. Use natural
point-state evaluation with the outward point enclosures (5); do
not recursively call the centered-state enclosure on itself.

## 4. A fixed-parameter segment proof of the centered form

Let U_h,V_h be the full original positive input intervals. From (3),
the following interval matrix encloses the top state derivative on
P x Y:

    Acur_jh = 2* N_j(P,Y)/U_h * B_jh(P,Y),
    Alag_jh = - N_j(P,Y)/V_h * B_jh(P,Y).              (7)

All operations in (7) use the reviewed signed outward arithmetic,
including a strict positive lower endpoint for each U_h,V_h reciprocal.
Multiplication by a signed B interval uses both endpoint signs.
N_j and B in (7) are established BEFORE the centered form is built;
using an unproved refined output bound there would be circular.

Fix an actual theta in P and an actual y in Y. The entire segment
yCenter+t*(y-yCenter), 0<=t<=1, remains in the positive convex Y.
The ordinary segment fundamental theorem gives

    h_theta(y)-h_theta(yCenter)
      =integral_0^1 D_y h_theta(yCenter+t*(y-yCenter))
                                             *(y-yCenter) dt.      (8)

Every derivative entry along that segment is in the corresponding
interval of A=[Acur,Alag]. Its integral average is still in that
interval. With Delta the outward displacement vector (6), (8) proves

    h_theta(y) in C(P,yCenter)+A(P,Y)*Delta.            (9)

This is an interval matrix-vector operation, with outward rounding
after every signed arithmetic node. It does not require one common
mean-value point for all vector components.

The parameter theta is FIXED along the segment. Its uncertainty is
retained both in C(P,yCenter) and A(P,Y), so no parameter derivative
is missing. Replacing C(P,yCenter) by h_(midpoint P)(yCenter) would
be unsound: even h_theta(y)=theta, independent of y, would lose the
parameter range. Only state coordinates have been centered here.

The final proposed top-state enclosure is

    Nnew_j=N_j(P,Y) intersect [C_j+(A*Delta)_j]
                                      intersect D_j.               (10)

All intersected intervals enclose the actual output, hence (10) does
too. A disjoint intersection is unresolved/invalid, never PASS. The
new previous-state enclosure is the OLD current enclosure U, copied
exactly. This is tighter than needlessly reevaluating its identity
derivative. Anchor outputs stay exactly one.

The global D fact is needed only for the top map, which sends every
positive input into D. If a separate bottom intersection with D is
used, it requires the actual input-prefix membership in D already
proved by the source/absorber; it is not asserted for arbitrary
points of a rounded Y extending outside D. Copying OLD U avoids
that extra step.

## 5. The LOG-Jacobian certificate is unchanged

At the CURRENT stage, the interval block used in the return product
remains the OLD B(P,Y) from (2). It encloses the actual log derivative
at every current actual prefix. The block from a center evaluation
must NOT replace it. Update the accumulated product by the already
proved OLD-block rule

    Wnext_top=B(P,Y)*(2Wtop-Wbottom),
    Wnext_bottom=OLD Wtop.                            (11)

Then use (10) only to enclose the next physical state for the NEXT
factor. Its Jacobian is again recomputed from the literal physical
probabilities on that new state interval. No derivative of the
interval intersection, midpoint choice or centered bounding program
is substituted for the physical derivative. As before, only M-1
state updates are needed for M ordered log-Jacobian factors.

Consequently the final interval product encloses D(F_theta^M), and
the same exact row-sum condition proves the same all-history
contraction theorem. This method changes the enclosure expression
graph, not the map, norm, global absorbing set or final conclusion.
The new top enclosure is a subinterval of the natural top bound on
the same input Y. No general speedup or successful candidate is
inferred from that fact; the additional evaluations have a cost.

## 6. Enclosure consistency and refinement completeness

All new division guards must be proved, including the explicit input
u_h,v_h guards in (7). If a rounded state lower endpoint is zero,
the stage is inconclusive even though the true profile is positive.
Refinement or a larger p is required; replacing it by an arbitrary
positive epsilon is forbidden.

Fix a finite M and the compact positive parameter/profile domain used
in the frozen completeness proof. Every actual state prefix lies in
the common D, whose true lower endpoints are positive. Let omega be
the original free input-cell mesh plus 2^(-p). Induct on the stages.
The natural interval stage, on an input enclosure already strongly
consistent within O(omega), has the same uniform O(omega) enclosure
property as in the frozen finite-expression argument.

Exact centers of those input intervals stay in a common compact
positive neighborhood for sufficiently small omega. Their point
enclosures (5) have width at most 1/S; parameters still have their
original cell widths. Uniform continuity and the positive denominator
bounds for the finite natural center-evaluation graph therefore make
all its guards pass for sufficiently small omega. The extra u/v
guards pass for the same reason. The bounded derivative intervals
and displacement widths in (7)--(9) are consistent as well.

Most directly, (10) is a VALID subinterval of the natural output.
It cannot increase its distance from any actual enclosed value.
It therefore preserves the natural uniform O(omega) strong
consistency estimate. Copying OLD U preserves it for the bottom
state. This closes the stage induction. The unchanged log-Jacobian
expressions and finite signed product then have the same uniform
consistency as before. Empty intersections cannot occur in a sound
evaluation containing an actual positive point; they still must be
handled as guard failures rather than discarded branches.

Thus a true strict return-norm margin is still detected by sufficiently
small mesh AND sufficiently large p, with a finite adaptive full cover
as proved in the frozen route. All outer fairness requirements for
M, precision, depth and parameter-box/delta refinement remain. The
center evaluation does not remove parameter dependency: with a fixed
wide P, C(P,yCenter) can remain wide even when state widths vanish.
A state-only refinement cannot silently claim otherwise.

## 7. Versioned implementation contract and limits

The new expression-graph version must specify:

* the existing natural stage and OLD B(P,Y) evaluated first;
* exact p+1 midpoint controls (4), point enclosure (5), and outward
  displacement (6), with both anchors fixed at one;
* natural center evaluation using the SAME uncertain K,rbar,cbar
  intervals as the original stage, with no parameter midpoint;
* the positive-profile derivative bounds (7), their positive input
  guards and signed interval operations;
* the intersection order (10), OLD-current copying, and unchanged
  actual LOG-Jacobian product (11).

Source positivity, independently checked global D bounds, complete
cover/budget semantics and all input/source fingerprints remain
mandatory. A new source version and independent exact controls must
precede any claim that this centered implementation is certified.
One useful control must retain nonzero parameter uncertainty at a
point state center; it must not merely compare point parameters.

All old source-frozen candidate records remain valid records of their
own graph versions and INCONCLUSIVE outcomes. This proof gives no
new positive delta, accepted cover, numeric radius or unrestricted
rank-three convergence theorem. No interval code, state evaluation,
Jacobian control, numerical trajectory or search was run by Agent2.
