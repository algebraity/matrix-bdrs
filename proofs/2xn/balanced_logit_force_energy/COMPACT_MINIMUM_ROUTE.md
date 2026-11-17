# A compact-minimum proof of the balanced scalar budget, without an implicit function

Agent2, 2026-11-16 UTC. Complete alternative implementation route.
It proves the SAME strict scalar inequality as GLOBAL_CONVERGENCE.md,
using only the explicit scalar derivatives and comparison point from
its Sections 2--4. It uses neither the differentiability of a chosen
minimizer nor an implicit-function theorem, nor the already completed
scalar inequality as a premise. All original frozen sources remain
unchanged. No new Lean body or compiler result is asserted.

## 1. Explicit scalar facts and notation

Fix 0<a<1, L(t)=exp(t)/(1+exp(t)), and define

    ell(H)=log(1-a+a*exp(H)),
    J(H)=integral_0^H ell(r)dr.

The positive-H target is the strict inequality

    Objective(H,G,Y):=(Y-G)^2+2GH-H^2-2J(H)>0   (1)

whenever H>0 and `L(H)=aL(G)+(1-a)L(Y)`.
At every such finite triple the inverse

    Y(H,G)=logit([L(H)-aL(G)]/(1-a))           (2)

is defined on an open neighborhood. It equals Y by the mean
constraint. Write Delta=Y-G and

    k=a*L'(G)/[(1-a)*L'(Y)]>0,
    C(H,G)=H-Delta*(1+k).

The explicit derivatives already proved by differentiating (2) are

    Y_G=-k, Y_H=L'(H)/[(1-a)*L'(Y)],
    partial_G Objective=2C,
    partial_H Objective=2Delta*Y_H+2G-2H-2ell(H). (3)

On the ordered domain `0<G<H<Y`,

    k_G=k[(1-2L(G))+k*(1-2L(Y))]<0,
    C_G=(1+k)^2-Delta*k_G>0.                  (4)

The explicit point `G0=ell(H)` is feasible and ordered, and

    C(H,G0)<0.                                (5)

For clarity, (5) is the independent comparison calculation from
GLOBAL_CONVERGENCE Sections 3--4: with R=exp(H),
`exp(Y0)=R+a(R^2-1)/2`, z=exp(Y0-G0),
`zmin=1+(R-R^-1)/2`, A=a(R+1)^2/[4(1-a)], and
tau=(R-1)/(R+1), one has

    1<zmin<z<R, k0=A/z,
    A/(R-z)>=1/(2tau^2), log(z)>2tau^2,
    R-z>z*log(R/z).

Thus `(1+k0)*log(z)>H`, exactly (5). These facts require no
chosen stationary root or minimum function.

The exterior derivative signs from (3) are strict: for a feasible
G<=0, the mean gives Y>H and partial_G Objective<0; for G>=H
it gives Y<=H and partial_G Objective>0. Consequently any
nonpositive feasible value outside the ordered region has a strictly
smaller feasible value inside `0<G<H<Y`. The feasible G-slice is
an interval containing H, so these improving motions stay feasible.

Finally ell(r) lies strictly between 0 and r for r>0. Therefore
J is increasing on [0,infinity), J(0)=0, and

    0<J(H)<H^2/2 when H>0.                    (6)

All derivatives and continuity here concern the explicit inverse
(2), not an implicitly chosen stationary point.

## 2. A closed compact set contains any hypothetical negative value

Suppose first that a negative value of (1) exists. By the exterior
improvement above choose one with `0<G<H<Y`, and call its H
coordinate Hbar>0. Put

    Kbar=2J(Hbar)+Hbar^2>=0,
    Ycap=Hbar+Kbar+1.

Define the closed set of triples

    Cset={ (H,G,Y): 0<=H<=Hbar, 0<=G<=H,
             G<=Y<=Ycap, L(H)=aL(G)+(1-a)L(Y) }. (7)

All constraints are closed in a bounded rectangular box, since L
is continuous. Thus Cset is compact. It is nonempty because it
contains (0,0,0). It also contains the chosen negative triple:
negativity implies

    (Y-G)^2<2J(Hbar)+Hbar^2=Kbar,

so `Y-G<Kbar+1` and `Y<Ycap`. The objective is a continuous
function on all triples. It therefore attains a strictly negative
global minimum on Cset. Denote a minimizing triple by (h,g,y).
This is one compact minimum, not a family of moving minima.

## 3. Every relevant boundary is excluded by explicit inequalities

At h=0 the constraints force g=0 and then y=0, giving objective
zero. Hence h>0 at the negative minimum.

At g=h the mean forces y=h. Its objective is `h^2-2J(h)>0`
by (6), a contradiction. Therefore g<h and the strict mean puts
y>h. In particular y>g.

At y=Ycap, using g<=h<=Hbar, J(h)<=J(Hbar), and gh>=0,
the objective is at least

    (Kbar+1)^2-Hbar^2-2J(Hbar)
      =(Kbar+1)^2-Kbar=Kbar^2+Kbar+1>0.

Thus y<Ycap as well.

If g=0, then y>h>0 and the first exterior derivative sign is
strictly negative. Increase G slightly, keeping H=h and defining
the new Y by (2). The inverse's domain is open, Y varies
continuously and remains strictly between h and Ycap, and G
remains below h. This produces an admissible triple with smaller
objective, contradicting minimality. Consequently

    0<g<h<y<Ycap.                              (8)

No compactness of an open feasible G-slice or boundary limit of
Y is assumed. The only H boundary still possible is h=Hbar;
the next step permits a motion to SMALLER H at that boundary.

## 4. Stationarity in G and a positive H derivative contradict the minimum

Near (h,g), formula (2) parametrizes admissible triples by H,G.
Keeping H=h and varying G in a small open interval stays in
Cset by (8). Fermat's one-variable derivative criterion at the
minimum and (3) give

    C(h,g)=0, (y-g)*(1+k)=h.                  (9)

The ordered feasible G-domain is an interval. By (4),(5), C is
strictly increasing there and negative at G0=ell(h). Hence

    g>ell(h).                                 (10)

The exact mixture variance identity is

    L'(h)-aL'(g)-(1-a)L'(y)
        =a(1-a)[L(g)-L(y)]^2>0.               (11)

Both derivative denominators are positive. Using (9),

    (y-g)*Y_H
      =h*L'(h)/[aL'(g)+(1-a)L'(y)]>h.

Equations (3),(10) now give

    partial_H Objective(h,g)>2[g-ell(h)]>0.    (12)

Decrease H slightly while keeping G=g and defining Y by (2).
Openness and continuity preserve `0<g<H<Y<Ycap`. Also H remains
positive and no greater than Hbar, EVEN IF h=Hbar initially.
The strictly positive derivative (12) implies that this leftward
motion strictly lowers the objective. It remains in Cset and
contradicts the global minimum. This contradiction proves

    Objective>=0 at every feasible H>0.        (13)

The only differentiation of a minimum used is ordinary Fermat
stationarity along the explicit G-slice; neither its location as
a function of H nor an implicit root was differentiated.

## 5. Equality is excluded by the same local variations

Suppose a feasible H>0 has objective zero. The strict exterior
improvement excludes G<=0 or G>=H using (13). Thus it is an
ordered triple `0<G<H<Y`.

If partial_G Objective is nonzero, one of the two sufficiently
small G motions, with Y defined by (2), gives a negative feasible
value. This contradicts (13). Hence C=0. The argument
(9)--(12) applies without a compact minimum: its H derivative
is strictly positive, so decreasing H slightly gives a negative
feasible value, again contradicting (13). This proves the strict
inequality (1) for every feasible positive H.

Complementing all three logistic probabilities handles H<0 by
the simultaneous reversal `(G,Y,H)->(-G,-Y,-H)`. At H=0 the
original scalar budget is exactly `-v^2/2<=0`. These are the
same guards as in the frozen analytic theorem.

## 6. Implementation consequence and unchanged global scope

This supplies the strict scalar budget without differentiating
the selected minimizer G_star(H), forming M'(H), proving M's
continuity at zero, or invoking a bivariate implicit-function API.
Required tools are explicit one-variable derivatives on an open
inverse domain, continuous functions on one closed bounded set,
Fermat's criterion and small one-variable improving motions.

The weak physical curvature envelope, strict pair-energy descent,
compact aperiodic completion and SAME-original matrix transfer
from FORMAL_GLOBAL_ROUTE Sections 6--8 are unchanged. This route
proves no new unequal-row sign, uniform rate, restricted-family
replacement or formal source gate. Its independent full review
and any implementation remain separate from this mathematical
alternative, and the original global proof83a99e25 is untouched.
