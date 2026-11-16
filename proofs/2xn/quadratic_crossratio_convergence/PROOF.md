# Global two-row convergence under a larger uniform cross-ratio bound

Coordinator, Agents2 and4, 2026-11-16 UTC. Complete analytic proof
before specialized implementation or formal use. The conclusion is
global convergence for every positive two-row matrix whose largest
cross-ratio is at most `676/25`, with arbitrary positive equal-total
marginals and positive starts. The complete new Lean binding remains
separate. This is a sufficient contrast condition, not convergence
for all positive two-row data.

## 1. Actual finite model and the contrast hypothesis

For positive finite ratios k_j, column masses c_j and row ratio
rho>0 use the SAME physical map

\[
 F(x,y)=\rho\frac{\sum_jc_j(1+k_jy)/(1+k_jx)^2}
                    {\sum_jc_jk_j(1+k_jy)/(1+k_jx)^2}.
 \tag{1}
\]

Its log pair map is `G(t,u)=(C(t,u),t)`, where
`C(t,u)=log F(exp t,exp u)`. Positive finite denominators make it
smooth on the whole real plane. Let `k_min` be the positive attained
minimum, and suppose

\[
 1\le k_j/k_{min}\le g^2,\qquad g=26/5.
 \tag{2}
\]

For an original positive two-row matrix K take `k_j=K_0j/K_1j`.
Its largest oriented cross-ratio is `max k_j/min k_j`, so (2)
holds whenever that cross-ratio is at most `g^2=676/25`.
The column masses need not be normalized in (1), and rho can be
any positive number. In an actual equal-total original problem it
is exactly `r_0/r_1`.

## 2. Two sharp finite-probability bounds with rational constants

Let q_j be any positive probability weights and let
`1<=R_j<=g^2`, with `g>1`. Put `m=sum q_j R_j` and define the
tilted probability weights `q'_j=R_j q_j/m`.
Then their total variation distance satisfies

\[
 TV(q',q)=\frac{\sum_jq_j(R_j-m)_+}{m}
 \le\frac{(g^2-m)(m-1)}{(g^2-1)m}
 \le\frac{g-1}{g+1}=:\chi.
 \tag{3}
\]

The equality uses the zero mean of R-m. For the first inequality,
the pointwise chord bound on `[1,g^2]` is

\[
 (R-m)_+\le\frac{g^2-m}{g^2-1}(R-1).
\]

It is immediate for R<=m; for R>=m the difference of right and
left is `(m-1)(g^2-R)/(g^2-1)>=0`. Average this inequality.
The final gap in (3) is exactly

\[
 \chi-\frac{(g^2-m)(m-1)}{(g^2-1)m}
       =\frac{(m-g)^2}{(g^2-1)m}\ge0.
 \tag{4}
\]

Independently, for z>0 the values `P_j=R_jz/(1+R_jz)` lie
between `z/(1+z)` and `g^2z/(1+g^2z)`. Their range is at most
chi, because

\[
 \chi-\frac{(g^2-1)z}{(1+z)(1+g^2z)}
 =\frac{\chi(1-gz)^2}{(1+z)(1+g^2z)}\ge0.
 \tag{5}
\]

For any two probabilities q',q and numbers P in an interval of
width L, `|sum(q'-q)P|<=L TV(q',q)`. Subtract the lower interval
endpoint, use `sum(q'-q)=0`, and bound the positive and negative
parts separately to prove this finite inequality. Thus (3),(5)
bound this expectation difference by chi squared.

There is also a sign when `q'=R q/m` and P increases with R:

\[
 \sum_jq'_jP_j-\sum_jq_jP_j
 =\frac1{2m}\sum_{i,j}q_iq_j(R_i-R_j)(P_i-P_j)\ge0.
 \tag{6}
\]

All statements include constant R, repeated ratios and a single
column. No strictly positive variance or division by it is used.

## 3. The actual log derivatives lie in one fixed rectangle

At x=exp t,y=exp u set

\[
 W_j=\frac{c_j(1+k_jy)}{(1+k_jx)^2},\quad
 q_{1j}=W_j/\sum_lW_l,\quad
 q_{0j}=k_jq_{1j}/\sum_lk_lq_{1l},
\quad P_j(z)=\frac{k_jz}{1+k_jz}.
\]

These are positive probability rows. Differentiating the SAME
literal map (1), with its physical parameters held fixed, gives

\[
 \partial_t C=2\{E_{q_0}P(x)-E_{q_1}P(x)\}=:\alpha,
 \qquad
 \partial_u C=-\{E_{q_0}P(y)-E_{q_1}P(y)\}=:-\beta.
 \tag{7}
\]

Use `R_j=k_j/k_min` in (3)-(6), and replace the logistic argument
by `k_min x` or `k_min y`. This proves globally, for both state
arguments and all positive rho,c,

\[
 0\le\alpha\le2\chi^2,\qquad0\le\beta\le\chi^2.
\]

With g=26/5 we have `chi=21/31` and
`chi^2=441/961<23/50`, since `22050<22103`. Consequently

\[
 0\le\alpha\le23/25,\qquad0\le\beta\le23/50.
 \tag{8}
\]

This is a global rectangle for the actual two-row scalar derivative,
not an assumption that its current and previous coefficients agree.
The column count does not enter the bounds.

## 4. A common quadratic form for the whole rectangle

Let

\[
 Q=\begin{pmatrix}5&-1\\-1&2\end{pmatrix},\quad
 A(\alpha,\beta)=\begin{pmatrix}\alpha&-\beta\\1&0\end{pmatrix},
\quad\theta=99/100.
\]

For `v=(v_0,v_1)` write
`E(v)=v^T Qv=5v_0^2-2v_0v_1+2v_1^2`. In particular

\[
 v_0^2+v_1^2\le E(v)\le6(v_0^2+v_1^2),
 \tag{9}
\]

because the respective gaps are `(v_1-v_0)^2+3v_0^2` and
`(v_0+v_1)^2+3v_1^2`. Q is positive definite.

Direct multiplication gives

\[
 \theta Q-A^TQA=
 \begin{pmatrix}
 59/20+2\alpha-5\alpha^2&-99/100-\beta+5\alpha\beta\\
 -99/100-\beta+5\alpha\beta&99/50-5\beta^2
 \end{pmatrix}.
 \tag{10}
\]

At the four corners of the rectangle (8), its leading principal
entry and determinant are as follows. Every value is strictly
positive, proving positive definiteness at every corner.

| alpha | beta | Leading entry | Determinant |
| --- | --- | --- | --- |
| 0 | 0 | 59/20 | 48609/10000 |
| 23/25 | 0 | 279/500 | 6237/50000 |
| 0 | 23/50 | 59/20 | 3087/5000 |
| 23/25 | 23/50 | 279/500 | 1773/25000 |

Every A in the rectangle is a convex combination of those four
corner matrices, using the usual products of
`alpha/(23/25)`, `beta/(23/50)` and their complements. For positive
semidefinite Q, the squared Q norm is convex. Explicitly, if
`A=sum lambda_i A_i`, then

\[
 \sum_i\lambda_i A_i^TQA_i-A^TQA
 =\sum_i\lambda_i(A_i-A)^TQ(A_i-A)\succeq0.
\]

The corner bounds therefore give the UNIFORM bound on the entire
closed rectangle

\[
 E(A(\alpha,\beta)v)\le\theta E(v). \tag{11}
\]

An entirely elementary form of this interpolation is useful for
formalization. Put `U=23/25,V=23/50` and let `w_ij` be the product
corner weights just described, with `B_ij=theta Q-A_ij^T Q A_ij`.
Direct expansion gives

\[
 \theta Q-A^TQA=\sum_{i,j}w_{ij}B_{ij}
   +\operatorname{diag}(5\alpha(U-\alpha),5\beta(V-\beta)).
\]

Both extra diagonal entries are nonnegative on the rectangle.
Thus the four rational corner tests and a polynomial identity
already prove (11), without a separate operator-convexity theorem.

No varying reversible metric is used in this scalar pair estimate.
It is not a claim about arbitrary four-dimensional three-row or
three-column pair matrices.

## 5. A global finite-difference contraction

For any two states `(t,u)` and `(s,v)`, telescope the first component:

`C(t,u)-C(s,v)=[C(t,u)-C(s,u)]+[C(s,u)-C(s,v)]`.

The one-variable mean value theorem and (8) give an alpha,beta in
the stated rectangle such that this difference is
`alpha*(t-s)-beta*(u-v)`. If one coordinate difference vanishes,
choose its coefficient zero. The two coefficients can come from
different intermediate points; the entire independent rectangle
in (11) was deliberately proved.

The second pair component has difference t-s exactly. Thus (11)
implies for all states z,w in the WHOLE real plane

\[
 E(G(z)-G(w))\le\theta E(z-w). \tag{12}
\]

There is no eventual-small-velocity, local-basin or forcing hypothesis.

## 6. Every positive scalar history converges geometrically

The exact ordinary diagonal `T(x)=F(x,x)` has a unique positive
fixed point s. For example, after normalizing the c total, its
fixed equation is
`sum c_j k_j s/(1+k_j s)=rho/(1+rho)`. The left side strictly
increases continuously from zero to one. This is also the existing
formal `scalarMap_diagonal_squeeze` result. Therefore
`z_*=(log s,log s)` is an actual fixed pair.

For ANY positive initial scalar history x_0,x_1, iterate the exact
recurrence `x_(n+2)=F(x_(n+1),x_n)`. Its log pairs are iterates of
G. Comparing to the known fixed pair in (12) and using induction gives

\[
 E(z_n-z_*)\le\theta^n E(z_0-z_*)\longrightarrow0.
 \tag{13}
\]

Equation(9) makes both log coordinates tend to log s, so x_n tends
to s. This avoids requiring a new weighted-norm Banach existence
API; the positive physical equilibrium is already known to exist.
The estimate also supplies a uniform geometric rate for the scalar
log-pair energy.

## 7. Same original matrix, start and prescribed marginals

For every positive original two-row input K and positive auxiliary
start v, the deterministic cumulative seeds `Q0=1/v,Q1=1` in
[OriginalOneSided](../../../lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean)
give the SAME original seed `(K,v)` and a positive exact scalar
history with ratios `k_j=K_0j/K_1j`, masses c and rho=r_0/r_1.
Under the cross-ratio hypothesis, Section6 applies to that history.
The existing single-history scalar limit transfer then gives
convergence of the SAME original matrix sequence to positive row
and column scalings with BOTH prescribed equal-total marginals.

Concretely the limiting column-normalized entries are

\[
 B(s)_{0j}=c_j\frac{k_js}{1+k_js},\qquad
 B(s)_{1j}=c_j\frac1{1+k_js}.
\]

Their column sums are c; the fixed-point equation and equal totals
give row sums r. Positive factors can be chosen as
`a=(s,1)` and `b_j=c_j/[K_1j(1+k_js)]`.
No hypothesis about every scalar history is left unproved: Section6
proved precisely that implication on this contrast class.

## 8. Scope and verification obligations

The condition `Gamma(K)<=676/25` includes `Gamma(K)<=27` and is
strictly larger than the general `7+4sqrt(3)` contrast bound, on
the stated TWO-row shape. Other marginal-dependent criteria can
also certify different inputs beyond this range. This theorem does
not classify all positive two-row matrices, prove three-row or
three-column convergence, or assert the best possible contrast bound.

The proof has only finite probability inequalities, a two-by-two
quadratic calculation and the actual scalar/original reduction.
Exact algebra/source audits and complete specialized Lean clients
must be recorded separately before machine-checked promotion.
No solver verdict, approximate-orbit result, numerical energy
integral, general-shape counterexample campaign or README entry
is asserted here. The user's README restriction continues to
reserve a new convergence entry for the FULL universal 2×n proof.
