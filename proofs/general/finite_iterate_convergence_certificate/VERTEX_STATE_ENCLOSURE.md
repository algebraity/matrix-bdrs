# A direct vertex enclosure for the actual signed state values

Root, 2026-11-17 UTC. Complete derivation BEFORE a separate expression
graph. The literal independent-diagonal family, physical signed chart,
global absorber and local terminal basin are unchanged. This uses the
CORRECTED [cofactor identities](COFACTOR_DERIVATIVE_ROUTE.md), SHA16f498ee,
and the [complete terminal-entry theorem](SIGNED_TERMINAL_ENTRY_ROUTE.md).
It supplies an additional VALUE bound, not a derivative bound or an
already accepted full-cover certificate.

## 1. Actual parameters, full state rectangle and the reference value

Let K0=[[1,11/2,10],[11/2,11/2,11/2],[10,11/2,1]],
Kd=K0+diag(d), and
0<=d_i<=delta<=delta0=1/32768. The original targets are both constant
C/3 for arbitrary C>0; the same column map has raw weights all one.
For current/previous signed coordinates a=(x,e,y,f), put

    s=(x+1)/2+e, t=(y+1)/2+f,
    z0=y/x^2, z1=t/s^2, z2=1,
    mi(d,z)=sum_j Kd_ij*zj, Dj(d,z)=sum_i Kd_ij/mi(d,z).

The actual chart output is Gd(a)=(Xd,Ed,x,e), with Xd=D0/D2 and
Ed the unchanged small-eta numerator divided by D2. Let Y be a
closed rectangular enclosure of ALL FOUR state coordinates. Require
on its ENTIRE rectangle

    x>0, y>0, s>0, t>0, e>=-1/2, f>=-1/2.          (1)

Strict lower interval guards prove the first four conditions. The
last two are explicit extra guards. On exact actual prefixes in
the global Bdelta absorber they have a uniform positive margin,
since e,f>=-delta0. They are not positivity conditions on e,f.
Define X0(a)=D0(0,z(a))/D2(0,z(a)) at the SAME state a.

## 2. Derive all coordinate monotonicities of X0 on the physical box

At K0 the corrected minors obey M01=A/2, eta=0, and A is nonzero
for each of the three row pairs. Define the strictly positive scalar

    L(z)=sum_(i<l) A_il^2/(2*D2(0,z)^2*mi(0,z)^2*ml(0,z)^2)>0.

The exact cofactor derivative therefore gives

    partial X0/partial z0=-L*(z1+2),
    partial X0/partial z1= L*(z0-1).                (2)

Chain to the actual signed state, with e,f allowed to be nonzero.
Dividing the four partials by the SAME positive L gives

    X0_x/L=2*z0*(z1+2)/x-z1*(z0-1)/s
           =z0*z1*(2/x-1/s)+4*z0/x+z1/s >0,
    X0_y/L=-(z1+2)/x^2+(z0-1)/(2*s^2)
           =-(1/2+f)/(s^2*x^2)-2/x^2-1/(2*s^2)<0,
    X0_e/L=-2*t*(z0-1)/s^3,
    X0_f/L= (z0-1)/s^2.                            (3)

For the first strict sign, 2/x-1/s=(1+2e)/(x*s)>=0 by(1),
and the remaining two terms are strictly positive. The second strict
sign uses f>=-1/2. The e/f signs depend only on z0=y/x^2, hence are
constant as e,f vary with x,y held fixed. All these derivatives are
actual ordinary derivatives; no independent channel is substituted.

## 3. Every reference extremum occurs at a state vertex

Write the coordinate intervals of Y as [xL,xU], [eL,eU],
[yL,yU], [fL,fU]. Holding e,f fixed, the first two signs give

    X0(xL,e,yU,f)<=X0(x,e,y,f)<=X0(xU,e,yL,f).

At either displayed x/y corner, the last two signs in(3) are fixed.
Minimizing or maximizing over e,f therefore selects their endpoints.
This proves that the minimum and maximum of X0 on Y occur among
the sixteen ordinary vertices of Y. Degenerate coordinates and
z0=1 cause no exception: duplicated vertices are harmless, and in
the latter case X0 is constant in e,f.

If sound point-state interval evaluation at each such vertex v
gives [lv,uv], then

    X0(Y) subset [min_v lv,max_v uv].                (4)

These are ALL vertices justified by monotonicity, not a sampled
subset or a claim that a general rational map is vertex-monotone.
Vertices are the exact dyadic ENDPOINTS of Y, not state centers.
Their full physical guards follow from(1) and are still checked.

## 4. A uniform relative parameter bound retains all independent d

Put kappa=1+delta. Every entry of K0 is at least1, so for ALL
independent 0<=d_i<=delta and every matrix entry,

    K0_ij<=Kd_ij<=kappa*K0_ij.

At every positive z this gives mi(0,z)<=mi(d,z)<=kappa*mi(0,z),
and consequently for every column j

    Dj(0,z)/kappa<=Dj(d,z)<=kappa*Dj(0,z).

Taking the positive quotient proves the actual SAME-input bound

    X0(a)/kappa^2<=Xd(a)<=kappa^2*X0(a).            (5)

Combine(4),(5) to obtain on the whole parameter/state product

    Xd(P,Y) subset [ (min lv)/kappa^2,
                                      kappa^2*(max uv) ].         (6)

Every parameter remains independent. Evaluating the REFERENCE K0
is justified by the proved error allowance(5), not an unaccounted
replacement of uncertain parameters by a point. The actual Ed
must still use its SAME actual uncertain parameters and small-eta
formula; setting Ed to its reference value zero is forbidden.

## 5. Versioned value-only stage and the exact entry conclusion

First compute the OLD natural top output N(P,Y) on the whole uncertain
P and full Y, without computing its derivative. Retain every old
physical/positive-reciprocal guard and proved global range intersection.
Check(1). At precision p, evaluate all sixteen EXACT state vertices
with the natural K0 graph, using outward arithmetic. Collect(4).
Evaluate the exact positive kappa=1+delta and the endpoint scaling
in(6), with outward operations and mandatory positive guards.

Intersect ONLY the actual first output component:

    Xnew=N_X(P,Y) intersect bound(6) intersect [1/10,10].

Retain the OLD actual small-eta N_E(P,Y), and copy OLD current x,e
as the next previous state. Every intersected bound contains the
same actual output for each fixed d in P, so this is sound.
Empty intersections or failed guards are INCONCLUSIVE.

This first version is a VALUE-only terminal-entry graph. It neither
computes nor claims to bound a derivative RETURN product. Test the
literal x,s,y,t terminal inequalities at stages0 through N, with N
actual state updates if needed. A complete accepted closed cover,
including the possible single leaf equal to the ENTIRE root box,
then proves SAME-original all-start convergence by the unchanged
local-basin theorem. No cover or numerical delta is supplied here.

## 6. Consistency, controls and scope before use

Bound(5) has residual width proportional to the GLOBAL delta; it
does NOT by itself become exact under state/parameter subdivision
at fixed delta. The OLD natural enclosure is therefore retained.
Its valid intersection with(6) is a subinterval and preserves the
OLD uniform finite-expression consistency. The extra vertex graphs
have positive denominator minima on the common physical compact
domain, and all their guards pass under sufficiently fine mesh and
large precision. Condition(1)'s residual guards also pass uniformly
because delta<=delta0<1/2. Thus fixed-prefix refinement completeness
is preserved without pretending that the reference approximation
alone is strongly consistent. Both mesh and precision still refine.

A new graph version/source packet must specify the full vertex order,
reference point graph, exact kappa/scaling graph, actual uncertain-P
natural bound and small-eta E, intersections, guards and OLD-current
copy. Independent exact controls must verify the monotonicity signs,
all sixteen vertex bounds against actual interior rational states,
the relative perturbation bound for unequal independent d, signed
residuals, endpoint and failed-guard cases, and the whole state-prefix
enclosures against original-profile Fraction calculations. A single
root-box prefix may be tried only after all mathematical/source and
control gates. Success, entry time, speedup and a positive GLOBAL
parameter radius are deliberately left to that exact checked run.
