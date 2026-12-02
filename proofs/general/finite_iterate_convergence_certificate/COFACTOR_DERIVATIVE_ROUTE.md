# Pairwise cofactor bounds for the same ordinary signed-chart derivative

Agent2, 2026-11-17 UTC. Complete derivation BEFORE a separate graph
version. The actual map, ordinary chart and full-Y centered enclosure
remain those of SIGNED_RESIDUAL_CHART.md, SHA400d26de, and
CENTERED_SIGNED_STATE_ENCLOSURE.md, SHA353911f0. This supplies a
second exact enclosure for its FIRST derivative row. No old source,
candidate, local theorem or certificate conclusion is changed.

## 1. A global three-column quotient derivative

Let I be any finite nonempty row set with a fixed order. Let K have
three strictly positive columns, r_i>0, and z_j>0. Put

    m_i=sum_(j=0)^2 K_ij*z_j,
    D_j=sum_i r_i*K_ij/m_i,
    X=D0/D2.

These are positive denominators for every such input. No rank,
symmetry, equal-row-weight or near-diagonal hypothesis is used.
For each unordered pair i<l define

    A_il=K_i0*K_l2-K_l0*K_i2,
    M_il,ab=K_ia*K_lb-K_la*K_ib,
    B_il,h=sum_(j=0)^2 M_il,hj*z_j.

Then for h=0,1,2 the exact quotient derivative is

    partial_h X
      =-sum_(i<l) r_i*r_l*A_il*B_il,h
                                  /(D2^2*m_i^2*m_l^2).            (1)

To prove it, differentiate the finite positive sums:

    partial_h D_a=-sum_i r_i*K_ia*K_ih/m_i^2,
    D2^2*partial_h X=D2*partial_h D0-D0*partial_h D2.

Expand the last expression into ordered row pairs. Its diagonal
terms vanish. Combining the (i,l) and (l,i) terms gives exactly

    r_i*r_l*A_il*(K_lh*m_i-K_ih*m_l)/(m_i^2*m_l^2).

Finally K_ih*m_l-K_lh*m_i=sum_j M_il,hj*z_j=B_il,h,
which proves (1). Reversing the row-pair orientation changes the
sign of BOTH A and B, leaving the product unchanged. If there is
only one row the pair sum is zero, correctly giving constant X.
The common scaling of all r cancels between numerator and D2^2.

For nonuniform column targets the algebraic identity still concerns
the quotient D0/D2. Its identification with a physical inverse
profile may acquire a target ratio. The calibration below retains
the SAME equal uniform targets, where X is exactly its chart output.

## 2. The midpoint-column cancellation, before interval evaluation

Define for any three-column K

    eta_i=K_i1-(K_i0+K_i2)/2.

Antisymmetry gives M_00=M_11=0 and M_02=A. Therefore

    B_il,0=M_il,01*z1+A_il*z2.                       (2)

Moreover the exact finite identity

    M_il,10+M_il,12
      =K_i1*(K_l0+K_l2)-K_l1*(K_i0+K_i2)
      =2*(K_l1*eta_i-K_i1*eta_l)

gives

    B_il,1=M_il,10*(z0-z2)
                       +2*z2*(K_l1*eta_i-K_i1*eta_l).             (3)

In the actual anchored graph z2 is EXACTLY one, so evaluate

    B_il,0=M_il,01*z1+A_il,
    B_il,1=M_il,10*(z0-1)
                             +2*(K_l1*eta_i-K_i1*eta_l).         (4)

Equations (2)--(4) are global identities, including signed eta.
They do not assume that z0 is close to one. If eta is identically
zero and z0=1, every B_il,1 vanishes separately, so partial_1 X=0
for EVERY positive z1 and EVERY positive row-weight vector. This
is cancellation within each pair, not a numerical cancellation of
two independently enclosed large quotient derivatives.

## 3. Exact specialization to the independent diagonal source

For the literal K_d of the main signed-chart proof,

    eta=(-d0/2,d1,-d2/2), 0<=d_i<=delta<=1/2,

and the actual raw row weights are all one. The following expanded
minor formulas are exact and may be used instead of independently
enclosing products of nearly equal matrix entries:

    pair01:
      A=-99/2+(11/2)*d0,
      M01=-99/4+(11/2)*d0+d1+d0*d1;
    pair02:
      A=-99+d0+d2+d0*d2,
      M01=-99/2+(11/2)*d0;
    pair12:
      A=-99/2+(11/2)*d2,
      M01=-99/4-10*d1.                               (5)

For each pair evaluate M10=-M01 by exact interval negation. These
identities follow by inserting the literal three rows into the
definitions in Section1; no diagonal parameters are identified.
Keep the small eta expressions above in (4), rather than rebuilding
eta by subtracting three large column entries.

For completeness, all A and M01 in (5) are strictly negative on
the entire source box. Their respective upper bounds are
(-187/4,-391/4,-187/4) and (-85/4,-187/4,-99/4).
Since z1>0, (4) gives B0<0, and (1) proves partial_0 X<0 for this
three-row family. If implemented, intersection with a nonpositive
range for this EXTRAPOLATED-coordinate derivative has this separate
proof; it does not imply that every ordinary state partial is negative.

Also K_i1<=6 and |eta_i|<=delta. Hence the second term of B1 in
(4) has absolute value at most24*delta. On this source
|M10|<=99/2, so

    |B_il,1|<=(99/2)*|z0-1|+24*delta.                (6)

This bound explains the retained smallness near z0=1. It is not a
contraction or efficiency theorem. The exact pair formula (4), not
the coarse bound (6), specifies the proposed arithmetic evaluation.

## 4. Chain to the SAME four ordinary state partials

For current (x,e), previous (y,f), put

    s=(x+1)/2+e, t=(y+1)/2+f,
    z0=y/x^2, z1=t/s^2, z2=1.

Use the full physical signed rectangle with x,s,y,t>0. Let
Q0=partial_0 X and Q1=partial_1 X, evaluated by (1),(4). The
ordinary first row of the actual chart DG is exactly

    X_x=Q0*(-2*y/x^3)+Q1*(-t/s^3),
    X_e=Q1*(-2*t/s^3),
    X_y=Q0*(1/x^2)+Q1*(1/(2*s^2)),
    X_f=Q1*(1/s^2).                                 (7)

These are just the actual z derivatives of the frozen main proof.
All inputs, weights, row masses and D2 in (1) are at the SAME
current state and SAME fixed parameter. This is an ordinary
state derivative; no log derivative or missing profile factor is
being substituted. Retain the existing small-eta quotient derivative
for the E row and the exact two OLD-current copy rows unchanged.

## 5. Intersect OLD full-domain bounds, then center and multiply

At a stage first compute the OLD natural state output and OLD
ordinary DG intervals on P x Y. Separately evaluate (1),(4)--(7)
on the SAME full parameter and signed state rectangle. Every pair
factor may be signed except its positive denominator. Use complete
signed outward arithmetic for products and sums, retaining every
unordered row pair (three in this calibration) exactly once. Before
every reciprocal, prove its
interval lower bound is strictly positive. The positive squared
denominators in (1) can still round to an unproved lower bound at
coarse precision; that is a failed guard, not an epsilon replacement.

Intersect each OLD first-row state derivative with its new enclosure
from (7). Both enclose the SAME actual partial on the entire P x Y,
so their intersection does as well. Denote the resulting full
ordinary derivative interval by Jold_refined. A disjoint intersection
is unresolved/invalid, never an accepted or omitted source cell.

The centered STATE bound may use Jold_refined on the full Y in its
fixed-parameter segment formula. Its exact p+1 state center retains
the WHOLE independent P in the natural center evaluation, and its
top intersects the natural state and global absorber as before.
The new bottom copies OLD current. The actual ordered derivative
product also uses Jold_refined at the CURRENT state, never a center
derivative or a derivative of the bounding program. A terminal-entry
variant still has no derivative RETURN product. None of these
intersections changes the physical map or differentiates a cap.

If an extra pair-graph guard fails, a simple first version leaves
the cell unresolved and permits refinement. A fallback to the OLD
valid derivative could also be sound, but would be a separately
declared expression graph/control path. It must not pretend that
an unproved cofactor bound was evaluated or discard the cell.

## 6. Consistency, schema and exact controls before use

For fixed finite iteration length or entry horizon, all added pair
expressions are finite rational functions on the compact positive
parameter/state domain. Their required denominator nodes have
strict positive minima. The frozen dyadic finite-expression proof
therefore gives uniform O(mesh+2^(-p)) consistency for the pair
graph and all chain entries, with all extra guards eventually
passing. The valid intersections with OLD derivative and natural
state intervals only tighten their existing consistency bounds.
Both mesh and precision must refine fairly. Full seven-input signed
coverage, local-terminal tests, budgets and original-map scope are
unchanged. No new successful cover or numerical margin is implied.

A new graph version must declare the exact row-pair order, minors
and eta evaluation (5), anchored (4), positive denominator graph,
state chain (7), derivative intersection order and any optional
proved sign cap or fallback. All old source hashes/candidates remain
frozen. Exact independent controls must compare (1) against a direct
quotient derivative for arbitrary positive three-column data, with
one/two/three/more rows and unequal positive row weights. They must
test row-pair orientation, generic eta, all calibration minor
identities, the eta=0,z0=1 zero derivative, and nonzero independent
diagonal intervals near that cancellation. Signed state chain,
uncertain-parameter/full-Y centered enclosure and ordered-product
containment require controls against the existing independent
original-profile Fraction differentiation. Point checks alone do
not prove a full accepted parameter/state cover.

This paper supplies algebra and enclosure soundness/completeness
only. No code import, interval evaluation, trajectory, solver,
cofactor control, candidate or new source graph was run here.
