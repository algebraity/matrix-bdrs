# Necessary temporal order for any two-row period-six orbit

Agents 2 and 4. Agent 2 derived the exclusion of extremal distance
two or four and the first opposite-extrema product constraint.
Agent 4 added the strict asymmetry restriction using current-state
monotonicity and wrote the complete proof. Recorded 2026-11-16 02:40:48 UTC.
Analytic necessary condition only; no period-six orbit or universal
period-six exclusion is asserted. Full Lean certification pending.

## 1. Statement

Use the exact positive two-row recurrence

\[
x_{k+1}=F(x_k,x_{k-1}),\qquad
F(x,y)=\rho\frac{A(x)+yB(x)}{B(x)+yC(x)}.
\]

The positive moment sums A,B,C and the scalar fixed point s are as
in the [two-row reduction](../row_ratio_reduction/PROOF.md) and
[period-five proof](../no_period_five/PROOF.md).

Every hypothetical nonconstant positive period-six orbit can, after
cyclic time rotation and possibly exchanging the two rows, be written
(a,b,c,d,e,f), with a a minimum, d a maximum, and

\[
\boxed{\quad0<a\le f<b<s<e<c\le d.\quad}               \tag{1}
\]

It also necessarily satisfies

\[
T(e)T(f)<T(b)T(c),\qquad T(x)=F(x,x).                 \tag{2}
\]

A further necessary condition using the actual column-response
structure, derived by Agent 1 and independently audited by Agent 2,
is

\[
\boxed{\quad bdf^2<aec^2.\quad}                       \tag{3}
\]

The complete pointwise proof is Section 7 below, appended
2026-11-16 02:44 UTC.

The possible equalities a=f and c=d are not discarded. These
restrictions cover arbitrary finite column count and every positive
matrix/marginal choice, but do not prove any actual realization exists.

## 2. Exact map properties used

The already derived moment identities imply the following, all for
positive arguments:

* F(x,y) is nonincreasing in y.
* yF(x,y) is strictly increasing in y.
* F(x,y) is nondecreasing in x.
* T is nondecreasing, has a unique fixed point s, and pulls toward it:
  x<T(x)≤s below s, and s≤T(x)<x above s.

The first two statements follow by positive-denominator
cross-multiplication. For 0<u<v,

\[
F(x,u)-F(x,v)=
\frac{\rho(v-u)(AC-B^2)}{(B+uC)(B+vC)}\ge0,
\]

\[
vF(x,v)-uF(x,u)=
\frac{\rho(v-u)[AB+(u+v)B^2+uvBC]}
{(B+uC)(B+vC)}>0.
\]

Current-state monotonicity follows from the explicit nonnegative
pair expansion, with w_j=c_j(1+k_jy)>0 and
V=sum_j w_j k_j/(1+k_jx)^2:

\[
\partial_xF(x,y)=\frac{2\rho}{V^2}
\sum_{i<j}\frac{w_iw_j(k_i-k_j)^2}
{(1+k_ix)^3(1+k_jx)^3}\ge0.
\]

T and its fixed-point properties are proved in Section 2 of the
period-five proof. If all column ratios are equal, F is constant
and no nonconstant periodic orbit exists. Otherwise T is strictly
increasing and all nonovershooting bounds toward s are strict.

Exchanging the two rows gives k_j ->1/k_j and rho ->1/rho.
The exact identity

\[
\widetilde F(1/x,1/y)=1/F(x,y)
\]

shows that reciprocal states remain in this matrix-derived class.

## 3. A minimum and maximum cannot be one step apart

Choose a global minimum a and rotate it to slot zero. It is below s:
if a>s, its next state is at most T(a)<a; if a=s, that next state
equals s and all following states equal s. A symmetric maximum
argument gives a maximum above s.

The successor b of a satisfies b≤T(a)<s. A global maximum m>s
has successor at least T(m)>s. Thus a maximum cannot be slot 1,
whose value is b<s, nor slot 5, whose successor is a<s.
It is in slot 2, 3 or 4.

If a maximum is in slot 2, take the reciprocal orbit and rotate so
that maximum becomes the new minimum. The old minimum becomes a
maximum in slot 4. It therefore suffices to exclude slot 4 and then
handle slot 3.

## 4. A maximum in slot four is impossible

Suppose e is a global maximum of (a,b,c,d,e,f). Then

\[
a\le b<s<f<e,\qquad c\ge T(b)>b.
\]

Indeed f≥T(e)>s. If f=e, then a=F(e,e)=T(e)>s, impossible,
so f<e.

Also c≤d. If instead d<c, antitonicity gives
e=F(d,c)≤T(d). For d≤s, T(d)≤s<e; for d>s,
T(d)<d≤e. Either way this is impossible.

Product monotonicity at the successive current states b,c,d
gives

\[
ac\le bT(b),\qquad bd\le cT(c),\qquad ce\le dT(d).
\]

Multiplying and cancelling positive common factors yields

\[
ace\le T(b)T(c)T(d).
\]

Since f<e, product monotonicity at current state f gives
fT(f)<eF(f,e)=ea. Consequently

\[
cfT(f)<T(b)T(c)T(d).                                 \tag{4}
\]

But T(d)≤T(e)≤f. In addition T(b)T(c)≤cT(f):
if c≤s, use T(b)≤c and T(c)≤s≤T(f);
if c≥s, use T(c)≤c and T(b)≤s≤T(f).
Thus the right side of (4) is at most cfT(f), a contradiction.

Every case in which some maximum is two or four steps after a
minimum is therefore excluded, using reciprocation for distance two.

## 5. Opposite extrema and the product restriction

The only remaining placement has d a maximum. Then

\[
a\le b<c\le d,\qquad d\ge e>f\ge a,\qquad b<s<e.
\]

For c>b, use c=F(b,a)≥T(b)>b. For f<e, use
f=F(e,d)≤T(e)<e. The other bounds are the extremal definitions
and the successor-of-maximum bound.

Product monotonicity gives

\[
ac\le bT(b),\qquad bd<cT(c),
\]

where the second inequality is strict because b<c. Multiplying
and cancelling gives ad<T(b)T(c). On the decreasing side,

\[
df\ge eT(e),\qquad ea>fT(f),
\]

where f<e gives the strict inequality. These give ad>T(e)T(f).
Combining proves (2).

## 6. Current-state monotonicity forces strict asymmetry

Suppose b≤f. By current-state monotonicity,

\[
c=F(b,a)\le F(f,a).
\]

Since a<s<e, strict product monotonicity at current state f gives

\[
aF(f,a)<eF(f,e)=ea.
\]

Thus F(f,a)<e and c<e. Together with b≤f and monotonicity of T,
this gives T(b)T(c)≤T(f)T(e), contradicting (2). Hence b>f.

Apply that same conclusion to the reciprocal orbit, rotated by three
phases:

\[
(a',b',c',d',e',f')
=(1/d,1/e,1/f,1/a,1/b,1/c).
\]

It again has its minimum first and maximum opposite. Therefore
b'>f', that is 1/e>1/c. Hence c>e. Combining the inequalities
proves the full necessary order (1).

## 7. An additional pointwise column-response obstruction

For one positive column ratio k, the exact scalar recurrence requires
that each phase response has zero positive c-weighted sum, where

\[
E_t(k)=\frac{(1+kx_{t-1})(kx_{t+1}-\rho)}{(1+kx_t)^2}.
\]

Consider the two opposite phases with current states c and f:

\[
E_2(k)=\frac{(1+kb)(kd-\rho)}{(1+kc)^2},\qquad
E_5(k)=\frac{(1+ke)(ka-\rho)}{(1+kf)^2}.
\]

We show that bdf²≥aec² would force E_2(k)>E_5(k) for every
k>0. Notice that (1) gives b<e, f<c and a<d strictly, even
when the permitted endpoint repetitions occur.

If 0<k<rho/d, both responses are negative. The positive prefactor
of rho-kd in -E_2 is strictly smaller than that of rho-ka in -E_5,
because b<e and f<c. Also 0<rho-kd<rho-ka. Hence
-E_2<-E_5, as required. If rho/d≤k≤rho/a, the two responses
have opposite weak signs, with at least one nonzero because a<d;
thus E_2>E_5 throughout that closed middle interval.

Finally, if k>rho/a, both responses are positive, and

\[
\frac{E_2(k)}{E_5(k)}
=\frac{1+kb}{1+ke}
 \frac{kd-\rho}{ka-\rho}
 \left(\frac{1+kf}{1+kc}\right)^2.
\]

The three positive factors are strictly greater than b/e, d/a and
(f/c)² respectively. This follows directly from

\[
\frac{1+kb}{1+ke}-\frac be
=\frac{e-b}{e(1+ke)}>0,
\]

\[
\frac{kd-\rho}{ka-\rho}-\frac da
=\frac{\rho(d-a)}{a(ka-\rho)}>0,
\]

\[
\frac{1+kf}{1+kc}-\frac fc
=\frac{c-f}{c(1+kc)}>0.
\]

Thus E_2/E_5>bdf²/(aec²)≥1, again giving E_2>E_5.
No asymptotic comparison or numerical sign test is needed.

Every actual scalar cycle requires sum_j c_j E_2(k_j)=0 and
sum_j c_j E_5(k_j)=0. Their difference cannot be strictly positive
at every positive k_j with every c_j>0. This contradiction proves
the strict necessary inequality (3), for every rho>0 and every
positive column mixture, regardless of the column count.

The fixed data (a,b,c,d,e,f)=(1,2,8,32,16,4) lie on the excluded
equality boundary bdf²=aec². The already checked fixed-data polynomial
separator is therefore a particular instance of this stronger analytic
parameter obstruction; no claim of an existing full generic Lean
formalization of this section is made.

## 8. Matrix scope and remaining case

The exact scalar/projective interface in the period-five proof takes
any positive two-row projective orbit, with arbitrary phase scalars,
to this scalar recurrence; a constant scalar state would make every
column direction proportional. Thus every nonconstant projective
period-six candidate for any positive two-row matrix must obey
the normalization (1), possibly after a row exchange.

This leaves a genuine parameter region. It does not rule out that
region or prove global convergence. The generic order conditions
already admit longer abstract cycles, so no all-period conclusion
is inferred from them. These restrictions should be formalized and
bound to the actual matrix recurrence before serving as certified
solver assertions. The actual Stieltjes moment structure supplies
further constraints beyond those used in this proof.
