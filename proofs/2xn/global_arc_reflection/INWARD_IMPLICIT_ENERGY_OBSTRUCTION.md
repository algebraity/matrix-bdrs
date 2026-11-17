# A compatible inward step can increase the SAME implicit arc energy

Agent2, 2026-11-16 UTC. Complete analytic finite construction before
implementation. It concerns precisely the SAME extended-diagonal
implicit potential from IMPLICIT_ENERGY_TARGET.md. It is not the
previously rejected static-arc or raw-log OUTPUT energy. The argument
uses explicit uniform error bounds, no quadrature or numerical sign.
It rejects a one-step energy inequality, not unequal-row convergence
or a full-excursion payment. All earlier frozen sources are unchanged.

## 1. Exact positive finite data and one actual compatible history

Fix the integer n=8192, put u=2^n, and define

    L=8log u=8n log2,
    k=(u^-8,1,u^8), c=(1/2,2/5,1/10),
    rho=u, r=(u,1)/(1+u),
    o=u^-5, y=u^-4,
    x=F(y,o), z=F(x,y).                         (1)

F is the actual positive two-row quotient at the stated k,c,rho.
All physical data and o,y,x,z are positive rational; L is only an
analytic length scale. There is no infinite column ratio or zero mass.
The exact absorbing interval has closure

    I=[rho/max k,rho/min k]=[u^-7,u^9].

Both o and y lie strictly in I, so `(x,y)=G(y,o)` is a genuine
point of `D1=G(I^2)`. This is compatible after an actual positive
history, rather than two separately admissible coordinates.

## 2. Coarse exact bounds on the two raw scalar outputs

The following bounds hold already for u>=64:

    u^-2/16<x<128u^-2,
    u/512<z<32u.                               (2)

Here are elementary estimates proving them. At (y,o), the three
positive numerator weights are

    (1/2)*(1+u^-13)/(1+u^-12)^2,
    (2/5)*(1+u^-5)/(1+u^-4)^2,
    (1/10)*(1+u^3)/(1+u^4)^2.

The first two exceed respectively 1/8 and 1/10. Their total plus
the third is less than 2. After insertion of the ratios k in the
denominator, its total is between u^3/40 and 2u^3. Therefore

    (9/80)u^-2<x<80u^-2,

which implies the first half of (2). In particular x<1/2 and
`u^6/16<u^8*x<128u^6`.

At (x,y), the first numerator weight exceeds 1/8 and is below 1.
The second exceeds 8/45 and is below 4/5. The last is below
`(256/5)u^-8<1`. Thus the new numerator is greater than 1/4
and below 3. Its ratio-weighted denominator is greater than
8/45>1/8 and below `1+4/5+256/5=53<54`. Hence

    u/216<z<24u,

which gives the second half of (2). No transcendental estimates
or cancellation of uncertain signs occur in these comparisons.

Write t_x=log x, t_y=log y, t_z=log z. Since log2<1, (2) gives

    |t_x+L/4|<8, t_y=-L/2, |t_z-L/8|<12.      (3)

For our n, log2>2/3 gives

    L>131072/3>40000.                          (4)

In particular every later requirement L>=100 and u>=64 holds.
The same rational bounds also give y<x<z, since u^2>16 and
u^3>65536. Thus both actual raw-log velocities are positive.

## 3. The SAME physical arc is uniformly close to a broken line

For raw positive row log coordinate t put

    P_j(t)=k_j*exp(t)/(1+k_j*exp(t)),
    a_L(t)=sqrt(Var_c(P(t))),
    h_L(t)=integral_0^t a_L(s)ds.

This is the restriction of the established intrinsic column arc,
with its additive constant fixed at raw t=0. Always 0<a_L<=1/2.
Replace each P_j by its step at its logistic transition, located
at raw t=L,0,-L respectively. The resulting centered norm is

    a_0(t)=0 outside[-L,L],
           3/10 for -L<t<0,
           1/2 for 0<t<L.

Indeed the lower plateau has Bernoulli mass1/10 and variance9/100;
the upper has mass1/2 and variance1/4. Define

    H_L(t)=integral_0^t a_0(s)ds.

This is a globally 1/2-Lipschitz broken line, equal to
`(3/10)t` on[-L,0] and `t/2` on[0,L].

The centered L2(c) projection has norm at most one, and the norm
is 1-Lipschitz with respect to its argument. Thus

    |a_L(t)-a_0(t)|
       <=sum_j sqrt(c_j)*|P_j(t)-step_j(t)|
       <=sum_j |P_j(t)-step_j(t)|.

For each logistic transition its difference from the step is
bounded by exp of the negative distance from that transition.
The integral of that bound on the entire real line is 2.
Finite summation therefore proves the UNIFORM estimates

    integral_R |a_L-a_0|<=6,
    |h_L(t)-H_L(t)|<=6 for every real t.        (5)

The integral bound can equivalently be proved on every finite
interval by integrating the three exponential tails; no probability
limit theorem or approximate integration is needed. Values at the
three step discontinuities do not affect the integrals.

## 4. Prove every diagonal inverse evaluation is in its positive domain

Let p_L(t)=sum c_j P_j(t), phi_L=logit p_L, and let the actual
ordinary diagonal in raw log coordinate be

    sigma_L(t)=t+L/8-phi_L(t).

For `-3L/4<=t<=L/2`, the high-ratio probability exceeds 1/2
and the low-ratio probability is below 1/2. Consequently

    1/20<p_L(t)<3/4, -log19<phi_L(t)<log3,
    |phi_L(t)|<4.                              (6)

The final bound follows, for example, from
`exp4>1+4+8+64/6=71/3>19`. Thus sigma_L differs from
the translation `t -> t+L/8` by less than 4 on that interval.
Its derivative is the strictly positive physical damping, so it
is strictly increasing.

For every t between t_x and t_z, the two raw arguments
`t-L/8-4` and `t-L/8+4` lie in[-3L/4,L/2] by (3),(4).
Equation (6) shows that their sigma_L values strictly bracket t.
The intermediate value theorem therefore supplies a unique
POSITIVE-ROW diagonal inverse there, satisfying

    |sigma_L_inverse(t)-(t-L/8)|<4.            (7)

This step is important: the old positive-row inverse need not
exist at arbitrary output states. Here its existence is proved on
the ENTIRE interval of integration. It coincides with the extended
inverse used in the frozen implicit potential by uniqueness.

Let D be the established extended arc diagonal and
`g(q)=D_inverse(q)-q`. For all t in the displayed interval,

    g(h_L(t))=h_L(sigma_L_inverse(t))-h_L(t).  (8)

Since H_L is 1/2-Lipschitz, (5),(7) imply

    |g(h_L(t))-[H_L(t-L/8)-H_L(t)]|<=14.       (9)

No unknown fixed point is used in (6)--(9).

## 5. A complete error bound for the implicit-potential change

Use exactly the frozen potential V, with `V'=g` and zero at its
unique fixed point. Its additive constant cancels. Changing raw
coordinate in its increment gives

    V(h_L(t_z))-V(h_L(t_x))
       =integral_(t_x)^(t_z) g(h_L(t))*a_L(t)dt. (10)

Let `g_0(t)=H_L(t-L/8)-H_L(t)`. It has absolute value at most
L/16 everywhere. The interval in (10) has length at most
`3L/8+20<=L`. By (5),(9), replacing g by g_0 costs at most
7L, and replacing a_L by a_0 costs at most 3L/8. Replacing the
two integration endpoints by `-L/4` and `L/8` costs at most
`(8+12)*(L/16)*(1/2)=5L/8`. Thus the total error is at most 8L:

    |V(h_L(t_z))-V(h_L(t_x))
       -integral_(-L/4)^(L/8) g_0(t)*a_0(t)dt|<=8L. (11)

The last integral is exact. For t in[-L/4,0],
`g_0(t)=-(3/10)*(L/8)` and a_0=3/10. For t in[0,L/8],
`g_0(t)=(3/10-1/2)*t-(3/10)*(L/8)` and a_0=1/2.
Integrating these two affine functions gives

    integral_(-L/4)^(L/8) g_0*a_0
                         =-(19/3200)*L^2.    (12)

Equations (10)--(12) use the SAME inverse diagonal and potential;
the latter was not replaced by a static Bernoulli or reference
potential. The estimate covers the whole path, including its
middle-column transition.

## 6. Kinetic change and a strictly positive finite energy increment

Put q=h_L(t_x), r_old=h_L(t_y), s=h_L(t_z). From (3),(5),

    |q-(-3L/40)|<=10,
    |r_old-(-3L/20)|<=6,
    |s-L/16|<=12.

Therefore incoming and outgoing velocities differ respectively
by at most16 and22 from

    v_0=3L/40, d_0=11L/80.

The elementary squared-difference bound gives

    |[(s-q)^2-(q-r_old)^2]/2
                         -[d_0^2-v_0^2]/2|
       <=(169/40)*L+370<=8L,                 (13)

where L>=100 was already established. The ideal kinetic change is

    [d_0^2-v_0^2]/2=(17/2560)*L^2.            (14)

Combining (11)--(14), the SAME implicit energy satisfies

    Delta E_imp
      >=[17/2560-19/3200]*L^2-16L
       =(9/12800)*L^2-16L.

Since L>40000, the coefficient `(9/12800)*L-16` exceeds one.
Consequently this FINITE positive rational model has the strict
analytic energy increase

    E_imp(s,q)-E_imp(q,r_old)>L>40000.          (15)

There is no asymptotic-only sign or numerical arc integral in
(15). The explicit logistic tail and inverse bounds control all
errors at the displayed n=8192.

## 7. Literal original initialization, gauge and interpretation

Let Kbar have rows k and one and let

    Q_j(v)=c_j/(1+k_j*v),
    M0=diag(y,1)*Kbar*diag(Q(y)),
    auxiliary_initial=Q(y)/Q(o).

All entries and targets are positive rational, with exact column
marginals c. The first literal original update has cumulative row
ratio F(y,o)=x and cumulative column output proportional to Q(x).
The second has cumulative row ratio F(x,y)=z. This follows directly
by substituting the cumulative row vector
`r/[Kbar*(Q(y)^2/Q(o))]` in the first row normalization; the next
extrapolate is the same Q(x)^2/Q(y) up to a harmless scalar.
Thus (15) occurs after a valid original update, and its predecessor
was in I by Section 1.

In M0's own canonical ratio coordinate, replace k by y*k and raw
log states by t-log y. The arc primitive is the same intrinsic
column arc up to an additive constant, the ordinary diagonal and
its inverse conjugate by that translation, and the implicit arc
potential translates with its fixed point. Hence both potential
and kinetic differences in (15) are unchanged. The energy is not
transferred to a different physical trajectory.

The same-side inward guard is finite and explicit. At the next
output, `u^-8*z<32u^-7<1`, so the low-ratio column contributes
more than1/4 to `1-p_L(t_z)`. Hence `p_L(t_z)<3/4`, whereas
the target first-row probability `u/(1+u)>3/4`. Strict increase
of p_L gives z<x_star. Together with y<x<z, this puts both
states strictly below the fixed point and both velocities strictly
inward. No value or approximation of that fixed point is needed.
This is exactly the sector left open by the correlation work law.

## 8. What is rejected and what remains open

This rejects universal one-step nonincrease of the SAME implicit
arc energy, and therefore any universal pointwise reflection-loss
inequality that would force that nonincrease. It does not reject
the exact reflection SOS, the signed implicit-potential identity,
the correlation/outward/crossing losses, or genuine full-excursion
compensation. Those formulas remain valid, with signed inward work.

No convergence or divergence conclusion about this unbalanced
2-by-3 model is asserted. The balanced-row all-column theorem is
unaffected. No deeper-image energy series, new restricted
convergence family, fixed-period search, numerical energy probe,
root solve, solver or README change is introduced. Independent
full peer reads and exact algebra/binding calibration are separate
gates from this complete finite analytic proof.
