# No nonconstant period-four orbit for any positive two-row matrix

Agent 2. Independently audited by Agents 1 and 4 before full writeup.
Agent 1 supplied the direct positive-rational product identity used
below to avoid a logarithmic mean-value argument. Recorded
**2026-11-16 02:23:23 UTC**. Full Lean top theorem compiled
2026-11-16 02:29:29 UTC, canonical full dependency replay passed,
and Agent 2's independent semantic audit passed at 02:33:58 UTC.
See [VERIFICATION.md](VERIFICATION.md) and the
[Lean audit](../../../results/2xn/no_period_four/LEAN_AUDIT.md).
No numerical experiment or solver verdict is a premise.

## Statement

Every positive two-row matrix, with any finite number of columns,
positive equal-total marginals and any positive initialization,
has **no nonconstant projective period-four orbit** of BDRS.
The result excludes every amplitude and every positive choice of
matrix and marginals in this shape class. It does not yet prove
global convergence or exclude periods five and greater.

## 1. A generic positive recurrence lemma

Let \(F:(0,\infty)^2\to(0,\infty)\), and put \(T(x)=F(x,x)\).
Assume:

1. For each current state \(x\), \(F(x,y)\) is nonincreasing
   in its previous-state argument \(y\).
2. For each \(x\), \(yF(x,y)\) is strictly increasing in \(y\).
3. There is \(s>0\) with \(T(s)=s\), and
   \[
   x<T(x)\le s\quad(0<x<s),\qquad
   s\le T(x)<x\quad(x>s).
   \tag{1}
   \]

Then every positive four-cycle \((a,b,c,d)\), meaning
\[
b=F(a,d),\quad c=F(b,a),\quad d=F(c,b),\quad a=F(d,c),
\tag{2}
\]
is constant.

To prove it, suppose the cycle is nonconstant and rotate its time
indices so \(a\) is a global minimum. The minimum is less than
\(s\): if \(a>s\), then
\(b=F(a,d)\le F(a,a)=T(a)<a\), a contradiction; if \(a=s\),
then \(b\le T(a)=a\), hence \(b=a\), and the next two equations
force \(c=d=a\). The same argument at a global maximum proves
that the maximum is strictly greater than \(s\).

The state after the minimum satisfies \(b\le T(a)\le s\),
so cannot be a maximum. If \(d\) were a maximum, its successor
would satisfy \(a=F(d,c)\ge T(d)\ge s\), again impossible.
Thus \(c\) is a maximum and \(d\ge T(c)\ge s\).
If \(b=a\), the next state \(c=T(a)\le s\) contradicts the
maximum; if \(d=c\), the next state \(a=T(c)\ge s\)
contradicts the minimum. Consequently
\[
0<a<b\le s\le d<c.
\tag{3}
\]
From strict increase of \(yF(b,y)\), using \(a<b\),
\[
ac=aF(b,a)<bF(b,b)=bT(b)\le bs\le bd.
\tag{4}
\]
The diagonal bound \(T(b)\le s\) includes \(b=s\).
From strict increase of \(yF(d,y)\), using \(d<c\),
\[
bd\le sd\le dT(d)=dF(d,d)<cF(d,c)=ac.
\tag{5}
\]
Equations (4)--(5) contradict each other. This proves the lemma,
including constant diagonal maps and without any monotonicity
assumption on the current-state argument.

## 2. The two-row map satisfies every hypothesis

Normalize the positive matrix to rows \((k_j)_j\), \((1)_j\),
with all \(k_j>0\), and write \(\rho=r_1/r_2>0\). Positive
column factors are absorbed in cumulative column scalings.
[The exact scalar reduction](../row_ratio_reduction/PROOF.md) is
\[
F(x,y)=\rho\frac{A(x)+yB(x)}{B(x)+yC(x)},
\]
where
\[
A(x)=\sum_j\frac{c_j}{(1+k_jx)^2},\quad
B(x)=\sum_j\frac{c_jk_j}{(1+k_jx)^2},\quad
C(x)=\sum_j\frac{c_jk_j^2}{(1+k_jx)^2}.
\]
All three quantities are positive. Their exact variance identity
gives \(AC-B^2\ge0\). For \(0<u<v\), direct cross-multiplication
therefore gives
\[
F(x,u)-F(x,v)=
\frac{\rho(v-u)(AC-B^2)}{(B+uC)(B+vC)}\ge0.
\tag{6}
\]
The corresponding product difference is
\[
vF(x,v)-uF(x,u)=
\frac{\rho(v-u)[AB+(u+v)B^2+uvBC]}
{(B+uC)(B+vC)}>0.
\tag{7}
\]
Thus hypotheses 1--2 hold, including the proportional-row case
\(AC=B^2\); no nondegeneracy division is made.

For the diagonal map, set
\[
H(x)=\sum_j\frac{c_j}{1+k_jx},\qquad
Q(x)=\sum_j\frac{c_jk_j}{1+k_jx}.
\]
Since \(A+xB=H\) and \(B+xC=Q\),
\[
T(x)=\rho H(x)/Q(x).
\tag{8}
\]
This is precisely the ordinary projective Sinkhorn map of the
positive matrix with rows \((k_j,1)\), row masses \(c_j\)
and column masses \((r_1,r_2)\). Its scalar log form is
nondecreasing and has a uniform derivative bound less than one
by the two-column calculations. If the \(k_j\) differ, its
derivative is positive; if all are equal, it is a constant map.
In both cases boundedness and continuity give a unique fixed
point \(s>0\). Monotonicity yields
\(T(x)\le T(s)=s\) for \(x<s\) and \(T(x)\ge s\) for
\(x>s\). Strict decrease of \(\log T(e^t)-t\) gives
\(T(x)>x\) below \(s\) and \(T(x)<x\) above \(s\).
Hence hypothesis 3 holds exactly as stated in (1).

The generic lemma excludes every nonconstant positive scalar
four-cycle for the two-row recurrence.

## 3. Generic additive-log form for formalization

An equivalent generic statement uses \(f(t,u)=\log F(e^t,e^u)\).
For each fixed \(t\), assume \(u\mapsto f(t,u)\) is
nonincreasing and \(u\mapsto u+f(t,u)\) is strictly increasing.
Assume its diagonal \(\sigma(t)=f(t,t)\) has a fixed point
\(s\in\mathbb R\), with
\[
t<\sigma(t)\le s\ (t<s),\qquad
s\le\sigma(t)<t\ (t>s).
\]
Then any four-cycle is constant. The proof above carries over
with products replaced by sums: a hypothetical nonconstant cycle
has \(a<b\le s\le d<c\), and
\[
 a+c<b+\sigma(b)\le b+s\le b+d,
\]
while
\[
b+d\le d+s\le d+\sigma(d)<c+a.
\]
Thus the contradiction is \(a+c<b+d<a+c\).
For the actual map,
\(-1<\partial_uf(t,u)\le0\) is another way to verify these
previous-coordinate hypotheses, but the rational identities
(6)--(7) avoid using a mean-value theorem.

## 4. From scalar states to projective BDRS orbits

Suppose positive directions \(q^0,\ldots,q^3\) formed a
projective period-four orbit for the original two-row kernel.
Each direction is a Sinkhorn image. Let \(p^t\) be the
associated positive cumulative row factor and
\(x_t=p_1^t/p_2^t\). Scalar changes of representatives do
not change \(x_t\). The positive row update and the exact
column update give the cyclic recurrence (2), as proved in
the two-row reduction. The scalar lemma forces all \(x_t=s\).
But each output column direction is
\[
q_j^t\ \text{proportional to}\ c_j/(1+k_jx_t).
\]
Thus all four column directions are equal in projective space.
This proves the statement for every positive matrix with two
rows, including proportional rows and a single column. In
particular there is no genuine period-four counterexample
arising from a valid original initialization, or from elsewhere
in the positive recurrence state space.

This result by itself does not exclude higher periods, aperiodic
failure, or establish convergence of every two-row orbit.
Together with the shape-independent certified period-two and
period-three exclusions, this period-four theorem forces any
periodic two-row failure to have period at least five. The separate
[period-five theorem](../no_period_five/PROOF.md) strengthens that
lower bound further. The complete formal chain links the generic
lemma, (6)--(8), diagonal fixed-point bounds, and the actual
two-row projective reduction. Its top theorem even dispenses
with equality of the marginal totals, which was not needed for
the period-exclusion argument.
