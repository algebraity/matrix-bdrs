# Exact conditional-moment sign factorization for two rows

Agent4, 2026-11-16 UTC. Complete before-use derivation, requested
after the new two-row crossing work. This supplements the exact
[conditional-information identities](../threshold_jump_energy/ROW_CONDITIONAL_INFORMATION.md)
without editing them. It establishes polynomial/sign structure,
not an energy inequality or a global convergence theorem.

## 1. Positive finite definitions and repeated-ratio grouping

Fix positive k_j,c_j and current/previous scalars x,y>0. Column
mass normalization is unnecessary. Put

    Aj=1+k_j x, Bj=1+k_j y,
    W1=sum_j c_j/Aj, W0=sum_j c_j k_j/Aj,
    vi=c_i/Ai²,

and use the two physical moment products

    kappa1=[sum_j c_j Bj/Aj²]*[sum_j c_j/Bj]/W1²,
    kappa0=[sum_j c_j k_j Bj/Aj²]*[sum_j c_j k_j/Bj]/W0². (1)

Each is a positive probability reciprocal product and is at least
one. The actual signed output defect is

    delta(x,y)=log kappa1-log kappa0.                (2)

These are the SAME physical products, so their sign difference is
the sign of the actual output defect for every positive row ratio.
The row ratio cancels; a different kernel or an independent reference
map must not be substituted.

Group equal physical k_j by replacing their masses by their positive
sum. Every sum in(1) is linear in those masses before the products
are taken. Thus W0,W1,kappa0,kappa1 and delta are preserved EXACTLY.
Write the resulting distinct ratios as k_1<...<k_d and their positive
grouped masses as c_i. All formulas below refer to those d groups.

## 2. An exact positive-factor reduction to a polynomial in the lag

For positive probability weights omega and positive s, finite expansion
gives

    (sum_i omega_i s_i)(sum_i omega_i/s_i)-1
       =sum_{i<j}omega_i omega_j(s_i-s_j)²/(s_i s_j).

For kappa1 take omega_i=(c_i/Ai)/W1 and s_i=Bi/Ai.
Since s_i-s_j=(y-x)(k_i-k_j)/(Ai Aj), this becomes

    kappa1-1=(x-y)²/W1²
        *sum_{i<j}vi vj(k_i-k_j)²/(Bi Bj).

For kappa0 the same formula replaces c_i by c_i k_i, so its pair
weights acquire the factor k_i k_j and its normalizer is W0².
Subtracting proves

    kappa1-kappa0=(x-y)²/(W0² W1²)
       *sum_{i<j}vi vj(k_i-k_j)²
                    *(W0²-k_i k_j W1²)/(Bi Bj).     (3)

Define the positive denominator Q(y)=product_l(1+k_l y) and

    P_x(y)=sum_{i<j}vi vj(k_i-k_j)²
         *(W0²-k_i k_j W1²)
         *product_{l notin{i,j}}(1+k_l y).           (4)

Then exactly

    kappa1-kappa0=(x-y)² P_x(y)/(W0² W1² Q(y)).      (5)

All factors in the denominator are strictly positive. For d>=2,
P_x is a real polynomial of degree at most d-2 in y, with the
physical current x fixed. If k,c,x are rational, its coefficients
are rational. For y!=x, delta has exactly the sign of P_x(y),
because logarithm is strictly increasing on positive values.
At y=x, both kappas equal one and delta=0 regardless of P_x(x).

The bound is a degree bound only. If P_x is the zero polynomial,
root counting or a claimed strict sign would be invalid. The next
sections handle the low-support cases with that guard explicitly.

## 3. One or two physical ratio classes

For d=1 the pair sum is empty. Both kappas equal one for every
x,y and delta is identically zero. The actual scalar map is also
constant in this case.

For d=2, P_x is the constant

    v1 v2(k1-k2)²*(W0²-k1 k2 W1²).                 (6)

It can vanish identically in y at a particular current x. For
example this happens whenever W0/W1=sqrt(k1 k2). Otherwise the
sign of delta is independent of the previous y apart from its
forced zero at y=x.

For completeness R(x)=W0/W1 is strictly decreasing with x when
d>=2. Differentiating the positive finite sums and pairing terms
gives the exact identity

    R'(x)=-[sum_{i<j}c_i c_j(k_i-k_j)²/(Ai² Aj²)]/W1²<0.

Thus in the two-class case the exceptional current in(6) occurs
at most once. It need not occur at all. This is a moment-sign
description, not a new proof of the already known two-column
convergence theorem.

## 4. Three classes: the reduced sign crosses in only one direction

Now suppose d=3. For each missing index l let {i,j} be the other
two indices, and define

    Z_l=vi vj(k_i-k_j)²>0,
    H=k1 k2 k3 W1²>0,
    h_l=W0²-H/k_l.

Equation(4) has the exact affine form

    P_x(y)=sum_l Z_l h_l(1+k_l y)=L+My,
    L=sum_l Z_l h_l, M=sum_l Z_l k_l h_l.            (7)

The normalized affine average

    Phi_x(y)=(L+My)/(Z0+Z1 y),
    Z0=sum_l Z_l>0, Z1=sum_l Z_l k_l>0              (8)

has the same sign as P_x on positive y. Its derivative is STRICTLY
positive, as shown by another exact pair identity:

    Phi_x'(y)=(M Z0-L Z1)/(Z0+Z1 y)²,
    M Z0-L Z1
       =sum_{l<m}Z_l Z_m(k_m-k_l)(h_m-h_l)
       =H sum_{l<m}Z_l Z_m(k_m-k_l)²/(k_l k_m)>0.    (9)

The last strict sign uses all three distinct ratios and all positive
masses. It does not depend on a sign for the h_l or on rho. In
particular L and M cannot both be zero. More precisely:

- If L>=0, then M>0 and P_x(y)>0 for every y>0.
- If M<=0, then L<0 and P_x(y)<0 for every y>0.
- Otherwise L<0<M, and there is exactly one positive root
  y0=-L/M. P_x is negative below y0 and positive above it.

These cases exhaust the possibilities by(9). Hence, after removing
the always-present factor(x-y)², the actual output-defect sign for
three ratio classes has at most one positive-lag crossing, ALWAYS
from negative to positive. The forced zero at y=x is retained and
must not be miscounted as an additional sign reversal.

This statement is stronger than merely saying that the residual
degree is at most one. It still fixes x throughout: changing the
current state changes all Z_l,h_l,L,M and possibly the sign case.

## 5. Application and limits

The result applies to every positive2x3 physical matrix, and more
generally every two-row model with at most three proportional column
classes, after exact grouping. It supplies a concrete same-kernel
constraint on the two conditional information differences. The
finite state dynamics and arbitrary original-start prefix remain
those in the accepted row-ratio reduction; no alternative trajectory
or row/column transposition is being asserted.

For four or more distinct classes, (4)-(5) still hold with degree
at most d-2. No monotonicity of the residual sign is asserted there,
and an identically zero polynomial must still be handled separately.
Even for three classes, the current-dependent sign curve does not
automatically control delta multiplied by the next output velocity
over a branch or a complete excursion. No summability, Lyapunov
law, crossing-return contraction, higher-period exclusion, global
two-row convergence or new production query condition is proved.

The identities and inequalities above are complete analytic arguments.
Specialized Lean binding and any independent exact implementation
calibration remain separate. All previously frozen sources and live
queries are unchanged.
