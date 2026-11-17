# Three classes can have arbitrarily large diagonal arc expansion

Agent2, 2026-11-16 UTC. Complete analytic guard requested by the
coordinator. This prevents treating the sufficient
[speed-transport conditions](PROOF.md) as automatic in the general
three-class case. It proves expansion of the ordinary diagonal in
the SAME global column arc, and negative curvature of its implicit
potential at a point in the scalar absorbing interval. It proves
no energy increase, periodic orbit, or failure of convergence.

## 1. Exact physical derivative identity

For positive normalized column probabilities `c_j`, positive physical
ratios `k_j`, and target row ratio `rho>0`, put

    P_j(x)=k_j*x/(1+k_j*x), p_x=sum c_j P_j(x),
    V_x=Var_c(P_j(x)), Q_x=sum c_j k_j/(1+k_j*x),
    W_x=sum c_j/(1+k_j*x)=1-p_x,
    G_x=Var_c(k_j/(1+k_j*x))=V_x/x^2.

The ordinary diagonal is `T(x)=rho*W_x/Q_x`. The SAME centered
column arc has derivative `sqrt(G_x)` in this positive row chart.
Since `T'(x)=rho*G_x/Q_x^2`, its conjugated diagonal derivative at
the arc point corresponding to `x` is

    D_arc'=rho*sqrt(G_x)*sqrt(G_(T(x)))/Q_x^2.

Fix any positive desired output `z`, and choose the positive physical
target `rho=z*Q_x/W_x`, so `T(x)=z`. As `p_x=x*Q_x`, the exact
squared derivative simplifies to

    D_arc'^2=V_x*V_z/[p_x^2*(1-p_x)^2].          (1)

This coordinate derivative is invariant under the fixed physical
column gauge and the reparametrization to the global extended chart.
It is not a derivative of an unrelated reference map.

## 2. A positive three-class asymptotic family

For real `0<epsilon<1/2` set

    k=(epsilon^2,1,epsilon^(-2)),
    c=(epsilon,(1-epsilon)/2,(1-epsilon)/2),
    x=epsilon^(-2), z=epsilon,
    rho=z*Q_x/W_x,
    r=(rho,1)/(1+rho).

All kernel entries, marginals and the three distinct ratio classes
are positive. At the input state,

    P(x)=(1/2,1/(1+epsilon^2),1/(1+epsilon^4)).

Consequently the exact expression

    (1-p_x)/epsilon
      =1/2+(1-epsilon)/2*
          [epsilon/(1+epsilon^2)+epsilon^3/(1+epsilon^4)]

tends to `1/2`, and `p_x->1`. The finite variance pair expansion
gives `V_x/epsilon->1/4`: the low-versus-two-high pairs tend to
that limit, while the pair of the two high logistic values has
difference of order `epsilon^2`, whose squared contribution divided
by `epsilon` tends to zero. These claims follow directly from the
displayed rational logistic expressions.

At the output state,

    P(z)=(epsilon^3/(1+epsilon^3),
                         epsilon/(1+epsilon),1/(1+epsilon)).

Together with the positive masses, finite continuity gives
`p_z->1/2` and `V_z->1/4`. Equation(1) therefore proves

    epsilon*D_arc'^2
      =(V_x/epsilon)*V_z/
                    [p_x^2*((1-p_x)/epsilon)^2] ->1/4. (2)

Thus the ordinary arc derivative is unbounded over positive
three-class physical models. No universal arc contraction follows
from merely having three distinct classes.

## 3. One exact rational control: epsilon=1/16

Take exactly

    k=(1/256,1,256), c=(1/16,15/32,15/32),
    x=256, z=1/16,
    p_x=1/32+(15/32)*(256/257+65536/65537),
    rho=p_x/[4096*(1-p_x)]>0.

This still gives `T(256)=1/16` exactly. The following small rational
inequalities prove `D_arc'^2>2` without approximate differentiation
or a square root.

Both high input logistic values exceed `63/64`, while the low
value is `1/2`. The low-high pair contributions alone give

    V_x>(1/16)*(15/16)*(31/64)^2
       =14415/1048576>1/75.

The output middle/high logistic values are `1/17` and `16/17`.
Their pair contribution gives

    V_z>=(15/32)^2*(15/17)^2
        =50625/295936>1/6.

The input complement satisfies

    1-p_x=1/32+(15/32)*(1/257+1/65537)
         <1/32+15/(32*250)=53/1600<1/30.

Here `1/257+1/65537<257/65536<1/250`. Since `0<p_x<1`,
the denominator in(1) is strictly below `1/900`. Therefore

    D_arc'^2>(1/75)*(1/6)/(1/900)=2.             (3)

All inequalities in this control are exact positive rational
comparisons. The accompanying single-control checker can reproduce
the raw moments, physical target and squared derivative. No search
over epsilon or any other parameter is needed.

## 4. Locate the negative potential curvature and retain scope

The target chosen above makes `z=T(x)` a point in the full open
absorbing interval `(rho/k_max,rho/k_min)`: `Q_x/W_x` is a
strict positive weighted mean of the physical ratios. The extended
implicit potential is consequently defined there. Its curvature
at that OUTPUT arc point is

    V_implicit''=1/D_arc'-1<0.                   (4)

This is a failure of convexity on the relevant scalar potential
domain, rather than only a reference point outside that domain.
The positive input `x=256` itself need not belong to a later actual
pair image; no assertion of that kind is made.

The one-sided localization also checks explicitly. Here the middle
beta is `s=1/257`; with the displayed endpoint masses the endpoint
Hilbert anchor is `X0=1920`. Its physical row scalar is

    x_anchor=(1920-1)/(256-1920/256)=3838/497.

Since `z<x` and `T` is strictly increasing, `T(z)<T(x)=z`.
The unique balancing fixed scalar therefore satisfies `x_star<z`.
Also `z=1/16<x_anchor`. Thus the negative curvature in(4) lies
strictly between the balancing fixed point and the arc minimum,
as predicted by the transport proof. No numerical fixed-point
approximation was used.

This guard rejects automatic strong convexity of the extended
implicit potential for ALL three-class data. It leaves the actual
reflected-input square losses intact and does not reject a finite
or full-excursion energy compensation. It is not an energy-sign
control, an actual periodic orbit, an original-input counterexample,
or a divergence result. The unrestricted two-row and three-class
questions remain open outside the proved sufficient classes.
