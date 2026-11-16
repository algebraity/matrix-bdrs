# One positive Möbius reference with the same endpoints

Agent2, 2026-11-16 UTC. Complete partial comparison before use.
The [mixture proof](PROOF.md) is unchanged. This sharpens only its
STATIC diagonal comparison; no whole-transition ordering is asserted.

Normalize the unique positive fixed point of the nonconstant finite
Stieltjes diagonal T to one. The mixture proof gives

\[
T=\sum_h w_h M_{t_h},\quad \sum_h w_h=1,\quad w_h>0,
\qquad M_t(x)=a_0+(1-a_0)\frac{(1+t)x}{x+t},
\]

with 0<a0<1 and all poles positive. Put m=sum_h w_h*t_h>0 and
define the single positive Möbius function M=M_m. It fixes one,
has M(0)=T(0)=a0, and

\[
M(\infty)=1+(1-a_0)m=T(\infty)=b_\infty>1.
\]

It is the unique nonconstant Möbius function with these endpoints
and M(1)=1: after normalizing its denominator to x+d, the endpoints
give M(x)=(b_infinity*x+a0*d)/(x+d), and the fixed-point condition
forces d=(b_infinity−1)/(1−a0)=m>0. It belongs to the strictly
positive two-column class for the same rho, by the complete
Stieltjes converse.

The following EXACT identity supplies its comparison with T:

\[
\boxed{M(x)-T(x)=
\frac{(1-a_0)x(x-1)}{(x+m)^2}
\sum_h\frac{w_h(t_h-m)^2}{x+t_h}.}                    \tag{1}
\]

To verify it, first write
M_t(x)−1=(1−a0)(x−1)*t/(x+t). Also

\[
\frac1{x+t}=\frac1{x+m}
-\frac{t-m}{(x+m)^2}
+\frac{(t-m)^2}{(x+t)(x+m)^2}.
\]

Average this identity with weights w; the linear term vanishes.
Using t/(x+t)=1−x/(x+t) then gives (1). All denominators are
strictly positive.

Consequently the actual static diagonal is between the fixed point
and the reference:

\[
1<T(x)\le M(x)\quad(x>1),\qquad
M(x)\le T(x)<1\quad(0<x<1).                           \tag{2}
\]

Both comparison inequalities are strict away from one if at least
two poles differ. Differentiating (1) at one also gives the exact
fixed-point derivative gap

\[
M'(1)-T'(1)=\frac{1-a_0}{(1+m)^2}
             \sum_h\frac{w_h(t_h-m)^2}{1+t_h}\ge0.      \tag{3}
\]

This identifies a single positive two-column reference that statically
pulls no more strongly than T and shares both finite endpoint values.
It may be useful for a common-energy comparison. It does not prove
F_T lies between F_M and the fixed point: the two-step map also
contains T' and the previous state. Its coefficient signs cannot be
discarded when passing from (2) to the actual recurrence. No
trajectory ordering, safe switching, velocity decay, energy decrease
or global two-row convergence is inferred from (1)–(3).
