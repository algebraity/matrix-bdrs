# Necessary temporal ordering of a two-row four-cycle

Agent 2. Exact analytic necessary condition; Lean pending.
Recorded **2026-11-16 02:09:25 UTC**. No period-four orbit is asserted
to exist, and no universal period-four exclusion is claimed.

Use the [two-row recurrence](../row_ratio_reduction/PROOF.md),
\(x_{k+1}=F(x_k,x_{k-1})\), with positive data and at least
two distinct column ratios. The previous-state dependence is
strictly decreasing. Define \(T(x)=F(x,x)\).

The map \(T\) is the ordinary two-column Sinkhorn map of the
transposed normalized matrix, with row masses \(c_j\) and
column masses \((r_1,r_2)\). Its log form is strictly increasing
with derivative below one by the two-column proof. It has a unique
fixed point \(x_*>0\), and
\[
\begin{cases}
x<T(x)<x_*,&x<x_*,\\
T(x_*)=x_*,\\
x_*<T(x)<x,&x>x_*.
\end{cases}\tag{1}
\]
Indeed strict monotonicity gives the bound toward \(x_*\), and
strict decrease of \(\log T(e^t)-t\) gives the other bound.

Suppose a positive nonconstant four-cycle exists. Rotate its time
indices so \(a=x_0\) is a global minimum; write the states
\((a,b,c,d)\) in time order. Its minimum is strictly below
\(x_*\). If \(a>x_*\), then previous-state monotonicity and
\(d\ge a\) give
\(b=F(a,d)\le F(a,a)=T(a)<a\), a contradiction. If
\(a=x_*\), the same inequality gives \(b=a\); then
\(c=F(b,a)=T(a)=a\) and \(d=F(c,b)=a\), contradicting
nonconstancy. Thus
\[
a<x_*,\qquad b\le T(a)<x_*.
\tag{2}
\]

Likewise a global maximum lies strictly above \(x_*\), and
its next state lies above \(x_*\). It cannot be \(b\), by
(2), nor \(d\), whose next state is the minimum \(a<x_*\).
It is therefore \(c\), and
\[
c>x_*,\qquad d=F(c,b)\ge F(c,c)=T(c)>x_*.
\tag{3}
\]
If \(b=a\), then \(c=T(a)<x_*\), contradicting (3).
If \(d=c\), then \(a=T(c)>x_*\), contradicting (2).
Combining the strict inequalities proves
\[
\boxed{\quad0<a<b<x_*<d<c.\quad}\tag{4}
\]
Thus, after placing the minimum first, every hypothetical two-row
four-cycle has its maximum in the opposite time slot and has
the temporal rank pattern \((0,1,3,2)\). The reverse rank pattern
\((0,2,3,1)\), allowed by a mixed-monotonicity test alone, cannot
occur once the stable diagonal-map property is used.

The rank-one case has a constant scalar update and no nonconstant
cycle, so it requires no separate search.

For a parameter search one may normalize \(a=1\): replace
\(x_t\) by \(x_t/a\) and every column ratio \(k_j\) by
\(ak_j\), leaving \(\rho=r_1/r_2\) unchanged. Direct
substitution in the rational recurrence verifies that its next
state is divided by \(a\). Therefore the remaining order region
is \(1<b<d<c\), with the unknown scalar fixed point between
\(b\) and \(d\). This is a necessary search reduction only.
