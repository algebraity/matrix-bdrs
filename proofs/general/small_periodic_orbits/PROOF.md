# A uniform amplitude obstruction for every fixed period

Agents 1 and 4: Agent 1 supplied the scalar temporal-mode gap formula;
Agent 4 derived the finite-sum proof and rational consequences below.
Full writeup recorded 2026-11-16 02:18:56 UTC. Exact analytic candidate;
independent audit and full Lean certification requested. No external
convergence theorem, numerical experiment or solver verdict is a premise.

## 1. Statement

Let M be any strictly positive finite rectangular matrix, with positive
equal-total marginals r,c and Sinkhorn map

\[
S(z)=c/[M^T(r/(Mz))].
\]

Let p≥4 be an integer, with indices interpreted modulo p. Suppose positive
vectors q^k and positive scalars lambda_k obey

\[
S((q^k)^2/q^{k-1})=\lambda_k q^{k+1}.
\]

Write D=max_{k,l} d_H(q^k,q^l). Every such orbit is projectively
constant if

\[
\boxed{\quad D\le\frac{64}{27p^3}.\quad}                 \tag{1}
\]

For periods five and six, the stronger respective bounds

\[
D\le1/36\quad(p=5),\qquad D\le1/48\quad(p=6)           \tag{2}
\]

also suffice. The p=4 case of (1) is D≤1/27, agreeing with
[the real-algebraic four-cycle proof](../small_four_cycles/PROOF.md).
Repeated phase directions are allowed throughout. These are amplitude
exclusions, not convergence theorems or universal period exclusions.

## 2. Uniform nonlinear reduction for p phases

For completeness, recall the arbitrary-base derivative facts used in
the four-cycle proof. Write sigma(x)=log S(exp x), choose any log base
bar{x}, put z=exp bar{x}, D_j(z)=[M^T(r/(Mz))]_j, and pi_j=z_j D_j(z).
The matrix P_ij=r_i M_ij z_j/(Mz)_i has row sums r and column sums pi.
Direct differentiation gives

\[
T=D\sigma(\bar x)
=\operatorname{diag}(\pi)^{-1}P^T\operatorname{diag}(r)^{-1}P.
\]

Thus T is pi-self-adjoint and positive semidefinite, is stochastic,
and preserves pi. If ||v||_infinity≤a, the derivative at bar{x}+v
lies entrywise between exp(-4a)T and exp(4a)T. Weighted Jensen and
integration along a segment give the projected Taylor error

\[
\|\Pi\sigma(\bar x+v)-\Pi\sigma(\bar x)-Tv\|_\pi
\le(e^{4a}-1)\|v\|_\pi,
\]

for v of pi-mean zero, where Pi subtracts that mean. These formulas
and the elementary denominator comparison are proved in Sections 2–3
of the linked four-cycle proof.

Choose pi first at the temporal average of any initial log representatives.
Project all representatives with this Pi. Their new temporal average
differs from the original average by a constant vector, which leaves
pi and T unchanged. Denote the projected representatives by x_k and set

\[
\bar x=p^{-1}\sum_kx_k,\qquad u_k=x_k-\bar x,
\qquad v_k=2u_k-u_{k-1}.
\]

Then sum_k u_k=0. Every coordinate of x_k-x_l has absolute value at
most D, because its pi-mean is zero and its oscillation is at most D.
In v_k=2x_k-x_{k-1}-bar{x}, the coefficient of x_k is 2-1/p,
the coefficient of x_{k-1} is -1-1/p, and each other coefficient
is -1/p. The positive and negative coefficient masses both equal
2-1/p. Consequently

\[
\|v_k\|_\infty\le(2-1/p)D.
\]

In the product pi-norm over time, define

\[
(L_Tu)_k=u_{k+1}-T(2u_k-u_{k-1}),\qquad
\epsilon=e^{(8-4/p)D}-1.
\]

The exact projected recurrence, Taylor expansion and temporal mean
subtraction give

\[
\boxed{\quad\|L_Tu\|\le3\epsilon\|u\|.\quad}            \tag{3}
\]

Indeed the constant Taylor bias is the negative temporal average of
the remainders, so an orthogonal temporal projection removes it.
Also ||2u-shift(u)||≤3||u||. This argument uses no fixed-point
assumption at bar{x}.

## 3. Exact linear gap by a finite temporal transform

Only finite sums and the elementary geometric-series identity are needed;
there is no spatial spectral theorem or eigenvalue premise. Complexify
the pi-inner product, and let zeta=exp(2 pi i/p). Define the finite
temporal coefficients

\[
\widehat u_h=\sum_{k=0}^{p-1}u_k\zeta^{-hk}.
\]

For h,l in {0,...,p-1}, the sum of zeta^{(h-l)k} is p if h=l
and zero otherwise. Expanding the double sums therefore proves the
inverse transform and the norm identity

\[
u_k=p^{-1}\sum_h\widehat u_h\zeta^{hk},\qquad
\sum_k\|u_k\|_\pi^2=p^{-1}\sum_h\|\widehat u_h\|_\pi^2.
\]

The temporal mean-zero condition gives widehat{u}_0=0. On mode h,
write omega=2 pi h/p and c=cos omega. The multiplier of L_T is

\[
e^{i\omega}I-(2-e^{-i\omega})T.
\]

For any complex vector v, self-adjointness makes <v,Tv> real, and
positivity makes it nonnegative. Expanding the squared norm gives

\[
\|L_Tv\|^2=a\|Tv\|^2-2b\langle v,Tv\rangle+\|v\|^2,
\quad a=5-4c,\quad b=1+2c-2c^2.
\]

If b<0, this is at least ||v||². If b≥0, completing the square gives

\[
a\|Tv-(b/a)v\|^2+(1-b^2/a)\|v\|^2.
\]

Here a>0 and the exact identity is

\[
a-b^2=4(1-c)^3(1+c).
\]

Let gamma(c)²=1 for b<0, and gamma(c)²=1-b²/a for b≥0.
This is nonincreasing in c on [-1,1]: on the b≥0 region its
derivative is

\[
-24b(1-c)^2/a^2\le0,
\]

and at the boundary b=0 it agrees with 1. The largest cosine of a
nonzero p-th temporal mode is c_p=cos(2 pi/p). For p≥4, c_p≥0,
so b(c_p)>0. Parseval's finite-sum identity now proves

\[
\|L_Tu\|\ge g_p\|u\|,\qquad
g_p^2=\frac{4(1-c_p)^3(1+c_p)}{5-4c_p}>0.              \tag{4}
\]

In particular, (3)–(4) exclude a nonconstant orbit whenever
3(exp((8-4/p)D)-1)<g_p. Notice that positivity and self-adjointness
of T suffice for the linear lower bound; no strict gap of T is needed.

## 4. A rational bound valid for every p≥4

On [0,pi/4], the sine is concave because its second derivative is
-sin≤0. Its graph therefore lies above the chord joining 0 and
pi/4. At pi/p, this gives

\[
\sin(\pi/p)\ge2\sqrt2/p,\qquad
\delta_p:=1-c_p=2\sin^2(\pi/p)\ge16/p^2.
\]

Also delta_p≤1. The function

\[
f(\delta)=4\delta^3(2-\delta)/(1+4\delta)
\]

is increasing on [0,1], by the derivative calculation above or direct
differentiation. Substitution in (4) gives

\[
p^3g_p\ge128\sqrt{\frac{2p^2-16}{p^2+64}}.             \tag{5}
\]

Assume (1), and put x=(8-4/p)D. Then 0≤x≤7/27. The latter bound
reduces to 7p^4-512p+256≥0. Setting t=p-4≥0, its expansion is

\[
7t^4+112t^3+672t^2+1280t\ge0.
\]

For 0≤x<3, the coefficient bound n!≥2*3^{n-2} for n≥2 proves

\[
e^x-1\le x+\frac{x^2}{2(1-x/3)}.
\]

For 0<x≤7/27, the right side divided by x is at most 169/148,
which is strictly less than 8/7 because 1183<1184. Thus, for D>0,

\[
p^3(3\epsilon)<\frac{512}{63}(8-4/p).
\]

This upper bound is smaller than the lower bound (5). Both are positive;
squaring and cancelling positive factors reduces the comparison to

\[
3969p^2(2p^2-16)-(32p-16)^2(p^2+64)>0.
\]

After p=4+t, the polynomial is exactly

\[
6914t^4+111648t^3+546736t^2+850304t+12544>0.
\]

This proves 3epsilon<g_p and forces u=0 by (3)–(4). If D=0,
the conclusion is immediate. Thus (1) is proved for all p≥4.

## 5. Stronger rational constants for p=5 and p=6

For p=5, c_5=(sqrt5-1)/4, and direct substitution gives

\[
g_5^2=\frac{5(5-\sqrt5)}{8(6-\sqrt5)}>4/9.
\]

The last inequality is equivalent to 33>13sqrt5, whose square is
1089>845. If D≤1/36, then x=(36/5)D≤1/5, and the exponential
bound above gives epsilon≤31/140<2/9. Hence 3epsilon<2/3<g_5.

For p=6, c_6=1/2, so g_6=1/2. If D≤1/48, then
x=(22/3)D≤11/72. The same bound gives

\[
\epsilon\le\frac{11}{72}+\frac{121}{9840}
=\frac{4873}{29520}<\frac16.
\]

Thus 3epsilon<g_6. These prove (2).

## 6. Exact certificate, scope and remaining formal obligations

The accompanying standard-library checker verifies the two shifted
integer-polynomial identities and all rational comparisons in Sections
4–5. It uses no floating point, solver or root enclosure. It does not
mechanically prove the analytic derivative or temporal-transform links.

For period p, the normalized-coordinate box [1/B,B] with
4 log B below the stated diameter threshold is an immediate corollary:
pairwise log differences have oscillation at most 4 log B. For example,
[144/145,145/144] is excluded for p=5, and [192/193,193/192] for p=6,
using log(1+s)<s. These boxes are matrix- and marginal-independent.

The statement does not rule out larger-amplitude cycles, nonperiodic
failure or failure from any specified initial condition. Independent
analytic audit and full Lean coverage must check arbitrary-input
reversibility, gauge invariance, the Taylor comparison, finite temporal
transform, sine/chord bound and exact original-orbit normalization.
