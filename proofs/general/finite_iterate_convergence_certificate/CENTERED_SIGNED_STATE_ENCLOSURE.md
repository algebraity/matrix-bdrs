# Centered state enclosure in the ordinary signed residual chart

Agent2, 2026-11-17 UTC. Complete companion BEFORE a new expression
graph. The main [signed chart proof](SIGNED_RESIDUAL_CHART.md),
SHA400d26de, is unchanged. This is the ordinary-chart counterpart of
the reviewed [positive-profile centered proof](CENTERED_STATE_ENCLOSURE.md),
SHA01d3156a. It changes state enclosures, never the actual derivative
whose ordered product proves contraction. No code or run is supplied.

## 1. Full signed input domain and OLD natural evaluation

Use independent diagonal parameters d=(d0,d1,d2) in the SAME box
P contained in [0,delta]^3, delta<=1/2. The actual map is

    G_d(x,e,y,f)=(X_d(x,e,y,f),E_d(x,e,y,f),x,e),

with the literal small-eta graph of the main proof. The profile
anchor2 is identically one; it is not a free chart coordinate.
Let Y be a dyadic rectangle in ordinary current-first coordinates
(x,e,y,f). Before a stage can be evaluated, prove that its ENTIRE
rectangle is in the positive profile chart:

    x>0, y>0,
    s=(x+1)/2+e>0, t=(y+1)/2+f>0                    (1)

throughout Y. Interval lower bounds suffice; since s,t are affine
with positive coefficients, their minima occur at the corresponding
lower endpoints. No positivity condition is imposed on e,f or d_i.
The region in (1) is convex, so every segment inside Y is physical.

First evaluate the existing natural graph on P x Y. Retain the OLD
ordinary Jacobian interval Jold(P,Y) enclosing DG_d at EVERY point
there, using the explicit state derivatives of the main proof. Let
A(P,Y) be its first two rows. Retain the natural top-output intervals
N=(N_X,N_E), intersected with the independently proved global range

    R_delta=[1/10,10] x [-delta,delta].

This intersection is valid even if an outward Y is slightly outside
the exact absorber: condition (1) suffices for the global output
bound. Empty intersections or unproved positive denominators make
the cell INCONCLUSIVE. In particular a signed N_E is allowed.

## 2. Exact signed dyadic centers and displacement intervals

At working precision p write S=2^p. For EACH free state coordinate
interval [l/S,u/S], with arbitrary signed integers l<=u, choose

    c=(l+u)/(2S),
    [l/S,u/S]-c=[(l-u)/(2S),(u-l)/(2S)].              (2)

The center is an exact dyadic of precision at most p+1, lies inside
its coordinate interval, and is not replaced by a rounded endpoint.
The center vector c therefore lies in Y and satisfies (1).
At the working precision use the outward point enclosure

    center_interval=(floorDiv(l+u,2),ceilDiv(l+u,2))/S,

and the outward displacement interval

    Delta=(floorDiv(l-u,2),ceilDiv(u-l,2))/S.          (3)

The signed floor and ceil rules of the frozen dyadic proof apply
also when l+u is negative. The displacement is symmetric; it is
exactly zero for a degenerate coordinate. Midpoints and subtraction
are STATE operations only. Keep the physical anchor exactly one.

Naturally evaluate (X_d(c),E_d(c)) using the four point enclosures
in (3) and the WHOLE SAME uncertain parameter box P. Call this
interval result C(P,c). Do not replace P by its midpoint, identify
its three independent diagonal parameters, or recursively center
this center evaluation. Its own full chart/physical reciprocal
guards must pass. An outward point enclosure may slightly extend
beyond Y; this does not change the exact center or allow skipping
those guards.

## 3. Fixed-parameter segment enclosure and the new top range

Fix d in P and a in Y. The exact segment c+tau*(a-c), 0<=tau<=1,
lies in Y and in the chart domain. Ordinary differentiation gives

    (X_d(a),E_d(a))-(X_d(c),E_d(c))
      =integral_0^1 D_top G_d(c+tau*(a-c))*(a-c) dt.   (4)

Each derivative entry and its integral average is enclosed by its
OLD full-domain entry in A(P,Y). The true displacement is enclosed
by Delta from (3). Signed outward interval matrix-vector arithmetic
therefore proves

    (X_d(a),E_d(a)) in C(P,c)+A(P,Y)*Delta.            (5)

No common mean-value point for every vector component is required.
The parameter d is fixed along the segment, but ranges over all P
in BOTH the center and derivative evaluations. Hence no parameter
derivative is missing. Centering parameters instead would already
be wrong for a state-independent output depending on d.

Intersect the two top coordinates separately:

    Nnew=N intersect [C(P,c)+A(P,Y)*Delta]
                                               intersect R_delta. (6)

Every term encloses the same actual output, so (6) does as well.
The new bottom state is EXACTLY the OLD current (x,e), copied
without an interval mean-value reevaluation. It must not copy the
new X,E instead. Any bottom absorber intersection needs the known
actual input-prefix membership; plain OLD-current copying avoids
adding that requirement on arbitrary points of an outward Y.

## 4. The ordered derivative remains the OLD ordinary derivative

The CURRENT return factor stays Jold(P,Y), never a derivative at
c or a derivative of the bounding program. With W the accumulated
product, use

    Wnext=Jold(P,Y)*W,

in current-first order and with OLD operand values. If the OLD top
derivative is partitioned A=[Acur,Alag] and W=[Wtop;Wbottom], this is

    Wnext_top=Acur*Wtop+Alag*Wbottom,
    Wnext_bottom=OLD Wtop.                           (7)

There is no special 2B,-B relation in this nonlinear signed chart.
Only the bottom copy identity is reused. The state enclosure (6)
feeds the NEXT stage, whose actual ordinary DG is recomputed from
the literal physical chart graph on its full input rectangle.
As before only M-1 state updates are needed for M factors.

Thus the final product encloses D(G_d^M), and its exact ordinary
row-norm test proves the SAME all-history theorem as in the main
signed-chart proof. No LOG-Jacobian factor, center derivative,
midpoint derivative, or derivative of an interval cap is substituted.

## 5. Guards, consistency and refinement completeness

All affine chart and positive reciprocal guards in (1) and in both
natural evaluations are mandatory. The signed variables and small
eta numerators are never forced positive. Coarse rounding can make
a true positive denominator unproved; the result is inconclusive,
not a replacement by an arbitrary epsilon.

Fix finite M and the compact parameter/source-state box of the main
proof. Actual prefixes remain in B_delta, with x,y>=1/10 and
s,t>=1/20. For input-cell mesh eta and omega=eta+2^(-p), its natural
state/derivative graph has the reviewed uniform O(omega) strong
consistency. Induct on stages. Once the OLD state enclosure is
consistent, its exact centers and outward point enclosures stay in
a common compact positive chart neighborhood for small omega.
All extra center-evaluation guards then pass uniformly, since its
finite graph denominators have positive lower bounds there. The
center box retains the original parameter-cell widths.

Most simply, (6) is a VALID subinterval of the natural output on
the SAME input. It cannot increase its distance from any actual
enclosed value. It therefore preserves the natural O(omega) state
bound, while OLD-current copying preserves the bottom bound. The
unchanged ordinary derivative graph and finite product preserve
the corresponding return-entry bound. This closes the induction.

Hence every strict finite-power margin supplied by the main proof
is still detected by sufficiently fine full input mesh and large p.
The signed absolute/weighted-width closed cover, budget semantics
and fair enumeration of M,delta,depth and precision are unchanged.
Wide parameter intervals may still keep C(P,c) wide; state-only
centering does not remove parameter dependency. No efficiency or
successful-cover conclusion follows from the subinterval property.

## 6. Version and independent-control obligations

A new graph version must pin (2),(3), the unchanged uncertain-P
center evaluation, OLD full-Y ordinary derivative, intersection
order (6), OLD-current state copy and product order (7). It must
keep the small eta expression of the main chart. A required
independent control has nonzero parameter uncertainty at a point
state, including unequal independent diagonal intervals. Signed
nonzero e,f, negative midpoint sums, degenerate displacement,
uncertain center output, derivative/product containment and failed
positive guards need their own exact controls before use.

All source positivity, global absorber, full seven-input closed
coverage, original-map binding and source hashes remain mandatory.
No code, interval evaluation, candidate cell, search or actual
certificate was produced here. Main400d26de, centered01d3156a and
all earlier implementation/candidate versions remain unchanged.
