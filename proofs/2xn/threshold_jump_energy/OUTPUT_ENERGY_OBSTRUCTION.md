# The same physical output energy can increase at a valid original step

Agent2, 2026-11-16 UTC. Complete analytic proof before its finite
calibration. This is the inverse-free energy of
[the accepted output route](FORMAL_OUTPUT_ENERGY_ROUTE.md), with
the SAME physical diagonal. It is not the earlier secant-metric
energy or an endpoint-reference energy. The physical pair is the
already accepted [rare-mass fixture](../secant_metric_energy_obstruction/PROOF.md).
No integral is numerically approximated here.

## 1. Exact data and the energy being tested

Put w=2^(-80), k=(w^2,1), c=(w,1-w), rho=1 and r=(1/2,1/2).
All data are positive rational and both marginal totals are one.
Let F be the actual scalar recurrence, and define

\[
 T(\xi)=F(\xi,\xi),\quad \sigma(t)=\log T(e^t),
 \quad \mu(t)=\sigma'(t),\quad f(t)=t-\sigma(t).
\]

Let t_star be the unique exact fixed log scalar, and use precisely

\[
 V(t)=\int_{t_{star}}^t\mu(r)f(r)\,dr,\qquad
 E(t,u)=V(t)+\tfrac12[\sigma(t)-\sigma(u)]^2.       \tag{1}
\]

Take previous scalar y=2, current scalar x=8/w and actual next
scalar z=F(x,y). The separate exact arithmetic check verifies

\[
 \frac52<\frac zx<3.                              \tag{2}
\]

This is an exact comparison of rational numbers from the original
finite sums. No root or approximate trajectory is used. Below we
prove that, at this one actual scalar update,

\[
 \boxed{E(\log z,\log x)-E(\log x,\log2)>5/2.}      \tag{3}
\]

All three scalars are strictly in the individual physical output
interval (1,w^(-2)): use (2), x=8/w and24w<1. Section4 proves
that the PAIR (x,2) nevertheless has no positive predecessor.

## 2. Uniform exact lower bounds on the potential increment

The literal positive sums give

\[
 T(\xi)=\frac{1+A\xi}{B+w^2\xi},\quad
 A=w+w^2-w^3,\qquad B=1-w+w^3.                   \tag{4}
\]

In particular w<=A<=w(1+w), 1-w<=B<1 and
AB-w^2>=w(1-2w)>0. Ordinary differentiation therefore gives

\[
 \mu(\log\xi)
   =\frac{\xi(AB-w^2)}{(B+w^2\xi)(1+A\xi)}.      \tag{5}
\]

For x<=xi<=z, put q=w*xi. Equation(2) gives8<=q<24.
Using w<1/100 in(5), we obtain uniformly

\[
 \mu(\log\xi)
 \ge\frac{1-2w}{(1+24w)(9/8+w)}
 >\frac{49/50}{(31/25)(227/200)}
 =\frac{4900}{7037}>\frac12.                    \tag{6}
\]

For clarity, the factor9/8+w comes from
(1+A*xi)/q<=1/q+1+w<=9/8+w. No extremum of mu is inferred
from samples.

The same interval also gives T(xi)<2(1+2q)<=98, since B>1/2
and A<2w. Meanwhile xi>=8/w=2^83. The elementary bounds
log2>=1/2 and log98<6 prove

\[
 f(\log\xi)=\log\xi-\log T(\xi)
                  >83/2-6=71/2>35.              \tag{7}
\]

The first logarithm bound follows by integrating1/t on[1,2].
For the second, the nonnegative exponential series gives
exp6>=1+6+6^2/2+6^3/6+6^4/24=115>98.
Thus(6)-(7) hold at every point of the integral interval.

For q>1, integration also gives log q>=1-1/q. Applied to (2)
this yields log(z/x)>3/5. Consequently

\[
 V(\log z)-V(\log x)
       >\frac{35}{2}\log(z/x)>\frac{21}{2}.       \tag{8}
\]

The lower limit t_star cancels from this difference. Its value need
not be calculated, and no fixed-point or integral quadrature error
is hidden in (8).

## 3. The old kinetic energy is strictly below eight

The strict derivative in(5) makes T strictly increasing. Also

\[
 T(x)=\frac{9+8w-8w^2}{1+7w+w^3}<10,\qquad
 T(2)>1.                                         \tag{9}
\]

For the second inequality subtract its denominator from its
numerator in(4): the difference is3w(1-w^2)>0.
Since x>2, the old output velocity satisfies

\[
 0<\sigma(\log x)-\sigma(\log2)
       =\log[T(x)/T(2)]<\log10<4.
\]

Here exp4>=1+4+4^2/2=13>10 proves the last strict bound.
Its squared half is therefore strictly below8. The new squared
kinetic term is nonnegative. Subtracting the old kinetic term
from(8) proves(3), since21/2-8=5/2.

## 4. Explicit exclusion from the first positive-history image

Fix the previous scalar2. Strict lag antitonicity gives, for every
positive older scalar h,

\[
 F(2,h)<F(2,0)=A_2/B_2,
\]

where

\[
 A_2=\frac{w}{(1+2w^2)^2}+\frac{1-w}{9},\qquad
 B_2=\frac{w^3}{(1+2w^2)^2}+\frac{1-w}{9}.
\]

Here A_2-B_2<w and B_2>=(1-w)/9, so

\[
 F(2,h)<1+\frac{9w}{1-w}<2<x.                   \tag{10}
\]

The middle strict inequality uses10w<1. Thus no positive h gives
F(2,h)=x. The pair is outside the FIRST positive pair image, even
though each of its coordinates is individually in the output range.
This example therefore does NOT refute energy descent restricted
to actual pairs after one earlier scalar update, nor to later or
eventual images. Such a claim requires its own analysis.

## 5. The increase is an actual valid original first step

Let K have rows k and(1,1), and put

\[
 q_j(v)=c_j/(1+k_jv),\qquad
 M_{ij}=a_iK_{ij}q_j(x),\quad a=(x,1),\qquad
 v_{initial,j}=q_j(x)/q_j(2).                    \tag{11}
\]

All entries and the start are positive rational, and M is already
column-normalized with marginal c. For its literal original row
update u, direct substitution gives

\[
 u_i a_i=\frac{r_i}{\sum_jK_{ij}q_j(x)^2/q_j(2)}.
\]

The ratio of the new row coefficients u0*x and u1 is exactly
z=F(x,2). Column normalization then gives the actual matrix B(z),
with entries c_j*k_j*z/(1+k_j*z), c_j/(1+k_j*z).

If M itself is used as the fixed input kernel, its ratios are x*k_j.
The relative previous/current/next scalars are2/x,1,z/x. The new
ordinary diagonal satisfies

\[
 \sigma_{new}(t)=\sigma_{old}(t+\log x)-\log x,
 \qquad \mu_{new}(t)=\mu_{old}(t+\log x).
\]

The residual, fixed-point-normalized potential integral and output
velocity in(1) are unchanged by this translation. Thus (3) concerns
the SAME physical energy and a valid positive ORIGINAL first step,
not a substituted reference map or an unrelated scalar history.
It does not assert that the relative previous state was produced
by an earlier update, as explicitly excluded in Section4.

The example has two columns and the original algorithm is already
known to converge for every positive start in that class. This is
only an obstruction to all-pair, every-initial-step monotonicity of
the proposed output energy. It proves no periodic orbit, divergence,
failure of the inverse-free ISS theorem, first-image energy increase,
full-excursion energy increase, or impossibility of a different global
Lyapunov/return argument. No live query or frozen proof is changed.
