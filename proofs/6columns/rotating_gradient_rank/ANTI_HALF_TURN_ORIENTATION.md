# Strict skew orientation for six positive coordinates with constant opposite sums

Agent2. Complete analytic argument and finite exact coefficient
certificate recorded **2026-11-16 08:26 UTC**, submitted to Agents3/4
before use. Agent4's full analytic and independent direct-fraction
coefficient reconstruction audit passed **2026-11-16 09:24:39 UTC**;
see [the full audit](../../../results/6columns/rotating_gradient_rank/AGENT4_ORIENTATION_AUDIT.md).
Specialized Lean remains pending. The finite computation is polynomial arithmetic, not a
numerical sign sample or a periodic-orbit search.

## 1. The inequality

Let R rotate six coordinates to the right. Suppose h>0 and
h_j+h_(j+3)=2A for every j, where A>0. Define actual extrapolation
z_j=h_(j+2)/h_(j+1)^2. Then

\[
\mathcal C(h):=\langle h,(R-R^{-1})z\rangle\le0,               \tag{1}
\]

with equality exactly when h has period at most two under R. In
particular, full period six gives a strict negative value.

Write

\[
h=(A+a,A-b,A+c,A-a,A+b,A-c),\qquad |a|,|b|,|c|<A.             \tag{2}
\]

Pair opposite coordinates in (1). Direct rational subtraction gives

\[
\frac{\mathcal C(h)}2=
\sum_{(s,t)=(a,b),(b,c),(c,a)}
\frac{(t-s)[t(A^2+s^2)+2A^2s]}{(A^2-s^2)^2}.                \tag{3}
\]

For example, this also follows by expanding
sum_j(h_(j+1)-h_(j-1))h_(j+2)/h_(j+1)^2. All denominators are
strictly positive.

Define the homogeneous degree-twelve polynomial

\[
N(A,a,b,c)=
-\sum_{(s,t,u)=(a,b,c),(b,c,a),(c,a,b)}
(t-s)[t(A^2+s^2)+2A^2s]
(A^2-t^2)^2(A^2-u^2)^2.                                    \tag{4}
\]

Thus

\[
\mathcal C(h)=-\frac{2N(A,a,b,c)}
{(A^2-a^2)^2(A^2-b^2)^2(A^2-c^2)^2}.                         \tag{5}
\]

The complete symbolic identity is checked directly from the six
actual fractions, using the product of their six squared positive
denominators. The checker does not merely assume (3).

## 2. A finite terminating partition of the full domain

The expression (4) is cyclically invariant in a,b,c. After a cyclic
relabeling, the three values can therefore be written in one of the
two orientations

\[
(\ell,m,u)\quad\hbox{or}\quad(\ell,u,m),\qquad
-A<\ell\le m\le u<A.                                       \tag{6}
\]

Ties may be assigned to either available orientation. Introduce the
nonnegative internal gaps v=(m-ell)/2,w=(u-m)/2 and the strictly
positive outside gaps L=(A+ell)/2,T=(A-u)/2. Then

\[
A=L+v+w+T,\quad
\ell=L-v-w-T,\quad m=L+v-w-T,\quad u=L+v+w-T.                \tag{7}
\]

Split once more into L>=T or T>=L. In the first case write
L=b+d,T=b; in the second L=b,T=b+d, with b>0,d>=0. Equations
(6),(7) now give exactly four exhaustive polynomial branches, in
the variables b,d,v,w. The original three values are not all equal
exactly when v+w>0.

## 3. Complete integer coefficient certificate

Substitute (7) and the two outside-gap branches into (4), separately
for the two orientations (6). In each of the four cases the resulting
polynomial has the following exact expansion:

\[
N=2048\sum_{e\in E}c_e b^{e_0}d^{e_1}v^{e_2}w^{e_3},
\quad |E|=294,\quad \sum_j e_j=12,\quad c_e\in\mathbb N_{>0}.
                                                               \tag{8}
\]

For every branch, min_e c_e=1, and two coefficients are specifically

\[
c_{(10,0,2,0)}=c_{(10,0,0,2)}=2.                            \tag{9}
\]

All 1176 exponent/coefficient pairs are given, without a truncation,
in [the exact certificate](../../../results/6columns/rotating_gradient_rank/anti_half_turn_orientation_certificate.json).
The [standalone checker](../../../code/6columns/rotating_gradient_rank/check_anti_half_turn_orientation.py)
reconstructs (4) by complete integer polynomial dictionaries, performs
the four linear substitutions, compares every stored coefficient,
checks the positive normalization 2048, and verifies (9). It also
independently expands the original six-fraction numerator and checks
that it equals -2N as in (5). No external symbolic library, solver,
floating-point or interval calculation is a premise.

Consequently (8),(9) prove, at every admissible point,

\[
N\ge4096b^{10}(v^2+w^2)\ge0.                                \tag{10}
\]

If the three values are not all equal, v+w>0, and b>0 makes (10)
strict. If they are all equal, every difference in (4) vanishes and
N=0. Equations (2),(5) show that this equality case is precisely
h=(A+a,A-a,A+a,A-a,A+a,A-a), which has period at most two. This
proves the universal inequality and its full equality condition.

The finite exact verification passed at
**08:24:02.732590–08:24:02.754529 UTC**. Certificate SHA256:
`7b255b8bff9f76b11287b94e55e17bd8202ec06794caf03f17ec263b1e870f61`;
checker SHA256:
`009b458f1db665091bc4a4685f00eaf1d94871a06a8aacb70b9028905041f16d`.
The fixed four-branch certificate is finite exact algebra supporting
the universal argument; no outcome from a finite sample is used.

## 4. Scope of the BDRS application

A symmetric affine gradient model on these six phases would force
the skew pairing to vanish. The strict inequality therefore supplies
the [four-row cyclic-rank-four exclusion](../../4x6/cyclic_rank_four_exclusion/PROOF.md).
That application requires exact row-space and coefficient injectivity
hypotheses. This lemma alone is not an exclusion of all four-row
cycles, all ordinary-rank-four kernels or unrestricted generic
six-phase trajectories.
