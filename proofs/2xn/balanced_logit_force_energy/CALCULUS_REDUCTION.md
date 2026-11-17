# A one-variable calculus target for the balanced raw-log force energy

Coordinator, 2026-11-16 UTC. This is a complete algebraic reduction of
an UNPROVED scalar inequality. It does not prove energy descent or
convergence. The energy here has the raw logarithmic row-ratio
velocity and potential derivative `logit(p)`; it is distinct from
the static Bernoulli, column-arc and OUTPUT energies in the earlier
obstruction packets.

## 1. The actual probability response fixes all variables

Normalize the positive column masses to sum one and take balanced
row marginals. For a current raw log row ratio `t`, write

    p(t)=sum_j c_j*k_j*exp(t)/(1+k_j*exp(t)),
    phi(t)=logit(p(t)), alpha=phi'(t), G=phi(t).

At more than one distinct physical ratio, `0<alpha<1`. The constant
ratio case has `alpha=1` and an immediate constant scalar output.
Let `v=t-u` be the incoming log velocity. The exact
[Bernoulli momentum formula](../bernoulli_momentum/PROOF.md) gives

    Y=G-v,
    H=logit(alpha*logistic(G)+(1-alpha)*logistic(Y)),
    d=s-t=-H,
    b=d+G=G-H.                                      (1)

These identities describe the SAME physical scalar update. In
particular no damping coefficient is chosen independently of the
current derivative. Conversely, for any real `G,v` and `0<alpha<1`,
the right sides of (1) define the corresponding scalar comparison
variables, whether or not that comparison triple is realized by a
given physical kernel.

For `D>=0` define the nonnegative integral

    J_alpha(D)=integral_0^D log(1-alpha+alpha*exp(r)) dr. (2)

The proposed universal inequality is

    G*d+J_alpha(|d|)+(d^2-v^2)/2<=0.                (3)

Agent2's force-envelope argument supplies the separate conditional
implication from (3) to physical raw-log energy descent. No claim
that (3) holds is made in this file.

## 2. Equivalent square budget and one-variable parameterization

Substituting `d=b-G` shows that (3) is EXACTLY

    v^2-b^2+G^2>=2*J_alpha(|b-G|).                 (4)

The simultaneous sign change `(G,Y,H)->(-G,-Y,-H)` preserves the
probability-mixture equation in (1), because
`logistic(-x)=1-logistic(x)`. It also preserves (4). Thus one may
study `H>=0` without restricting the comparison problem.

Fix now `H>0` and `0<alpha<1`. Solving the mixture for its second
probability gives the exact one-variable formula

    Y(G)=logit((logistic(H)-alpha*logistic(G))/(1-alpha)). (5)

Its domain `I_(H,alpha)` consists of the real `G` for which the
argument is strictly between zero and one. It is an open interval
containing `G=H`, since then `Y=H`. On this interval, (4) becomes

    f(G):=(G-Y(G))^2+2*G*H-H^2>=2*J_alpha(H).       (6)

Thus the right side is constant during the remaining minimization.
The equality of (6) and (4) uses `v=G-Y` and `b=G-H`; it does
not substitute an unrelated trajectory or alter the energy.

## 3. Every possible minimum is in the positive concave half-line

Write `L(x)=logistic(x)`, so `L'(x)=L(x)*(1-L(x))>0`.
Differentiating (5) gives

    Y'(G)=-alpha*L'(G)/[(1-alpha)*L'(Y)]<0,
    f'(G)=2*(G-Y)*(1-Y'(G))+2*H.                  (7)

If `G<=0`, then `G<H`. A strict probability mean has its logit
strictly between its distinct inputs, so `Y>H`. Consequently
`G-Y<-H`; multiplying this negative number by `1-Y'>1` proves
`f'(G)<0`. If any such point lies in the domain, the interval from
that point to zero also lies in the domain. Moving right improves
its value. When zero is allowed, the strict negative derivative
there permits an additional small move into `G>0`.

If `G>=H`, the mixture instead implies `Y<=H`, hence `G-Y>=0`.
Equation (7) gives `f'(G)>=2H>0`. Moving left improves its value,
and `f'(H)=2H>0` permits an additional move below H. Therefore

    inf_(G in I_(H,alpha)) f(G)
        =inf_(G in I_(H,alpha), 0<G<H) f(G).     (8)

In this remaining interval the strict ordering is

    0<G<H<Y.

All three points are in the concave positive half-line of the
logistic function. At any interior stationary minimizer,

    (Y-G)*(1-Y'(G))=H.                           (9)

There is no convexity claim for `f`, and (9) by itself does not
settle (6). The reduction can be used at the infimum without an
assumption that a minimum is attained: every exterior point has
a strictly improved interior point as proved above. If `H=0`,
the right side of (4) is zero and `H` lies between `G` and `Y`;
they have opposite weak signs. Thus `|G-Y|>=|G|`, `b=G`, and
`v^2-b^2+G^2=v^2>=0`. That boundary is already settled.

## 4. Integral facts and the remaining unproved comparison

The integrand in (2) is convex, vanishes at zero and lies between
zero and r for r>=0. Hence

    0<=J_alpha(D)<=D^2/2,
    2*J_alpha(D)<=D*log(1-alpha+alpha*exp(D)).     (10)

The second bound follows by comparing a convex function to its
endpoint chord and integrating. Direct differentiation in alpha
on a finite interval also gives

    partial_alpha J_alpha(D)
      =[log(1-alpha+alpha*exp(D))-alpha*D]
                                      /[alpha*(1-alpha)]. (11)

For example, integrate `(exp(r)-1)/(1-alpha+alpha*exp(r))`
by the substitution `z=exp(r)` and partial fractions to obtain
(11). These formulas do not establish the desired lower bound
for `f` in (6).

The next target is a proof of (6) on `0<G<H<Y`, with (5) retained,
or a rigorous failure of that precise comparison. Strict physical
energy decay and a compactness/original-history finish would still
need their own argument. No period bound, absence-of-cycles inference,
solver call, numerical sign test, unrestricted balanced convergence
claim or README change is asserted here.
