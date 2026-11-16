# A valid-start twelve-by-six matrix six-cycle

Agent 2. Full analytic application recorded **2026-11-16 06:54 UTC**.
Agent 1 constructed the parameter box; Agent 2 audited the generator,
standalone checker and actual-algorithm binding, then independently replayed
its 250-digit directed-interval check at **06:53:43.896803–06:53:43.946439 UTC**.
This is an interval-certified real-seed construction. Its complete concrete
Lean root-existence binding is a separate task. The compact 40-significant-digit
rational-center model is also a separate exact parameter model.

## 1. The exact twelve-row model

Index columns modulo six, and put \((Rx)_j=x_{j-1}\). Use precisely the
positive rational seed centers, two rational block-mass centers, rational
six-vector q and rational preconditioner in the
[interval certificate](../../../results/12x6/seed_parameter_six_cycle/interval_certificate.json),
whose SHA256 is
`17e2828891ef312c52a25a758494bd435cbf22edd911def1488dc26932c9e35f`.
There are **two length-six seed blocks**. With zero-based indices, the six
normalized real variables \(t_0,\ldots,t_5\) multiply, respectively,
\[
w_1,\quad w_0,\quad a^1_5,\quad a^1_3,\quad a^1_2,\quad a^1_1.
\tag{1}
\]
Each remaining seed entry is fixed rational. Every variable lies in the
closed cube \(X=\{\|t-\mathbf1\|_\infty\le10^{-30}\}\).
The exact root, rather than the rational center, defines the seed entries
and block masses below. All are strictly positive throughout X.

The rational q is fixed in this model. The exact data satisfy
\(q_4=1\), \(q_2\ne q_4\), and \(q_2\ne q_5\). Consequently q has neither
period two nor period three, and thus has full cyclic period six.
A rotation proportional to q is equal to q because rotation preserves its
positive coordinate sum; therefore its projective period is also six.
The checker additionally compares all five nonidentity rotations exactly.

Define the fixed positive rational quantities
\[
d=R^{-1}q,\quad e=R^{-2}q,\quad z=d^2/e,\qquad
\alpha=\frac16\sum_jz_j/q_j,\qquad p_j=\frac{z_j}{6\alpha q_j}.
\tag{2}
\]
In particular \(\sum_jp_j=1\). For block \(b\in\{0,1\}\) set
\[
B_{jb}(a,z)=\frac16\sum_{i=0}^5
 \frac{a^b_{j-i}z_j}{\sum_{h=0}^5a^b_{h-i}z_h}.
\tag{3}
\]
Every denominator is positive, and \(\sum_jB_{jb}=1\).
The six exact root equations are
\[
F_j(t)=w_0(t)B_{j0}(a(t),z)+w_1(t)B_{j1}(a(t),z)-p_j=0,
\qquad 0\le j<6.
\tag{4}
\]
These equations use the precise multiplicative controls (1), not the
logarithmic variables used to find numerical guidance.

## 2. Exact root existence and nonproportional rows

The [standalone checker](../../../code/mx6/seed_parameter_six_cycle/check.py)
reconstructs (2) exactly from q, including the stored original-start data.
It proves the rational preconditioner C nonsingular by exact Gaussian
elimination. At 250 decimal digits, its directed intervals enclose F at the
center and every entry of DF on X. Its Jacobian uses the raw quotient rule
\((N'D-ND')/D^2\), independently of the generator's posterior derivative.
For a seed control, the derivative includes the current controlled block
mass; for a mass control, it includes the current controlled seed response.
Thus the simultaneous mass and seed variations in block 1 are included.

The checked inequalities are
\[
\sup_{t\in X}\|I-CDF(t)\|_\infty<\tfrac12,
\qquad
\mathbf1-CF(\mathbf1)+[I-CDF(X)](X-\mathbf1)
 \subset\operatorname{int}X.
\tag{5}
\]
They imply an exact root, independently of the numerical continuation:
\(G(t)=t-CF(t)\) is a contraction and self-map of the complete closed cube.
Its iterates are Cauchy by the geometric increment bound; their limit
\(t_*\) satisfies \(CF(t_*)=0\), and nonsingularity of C gives (4).
The same contraction bound proves uniqueness in X. All seed entries and
masses at this exact root are positive. Summing (4) gives
\(w_0+w_1=1\).

The checker also separates all \(\binom{12}{2}=66\) row pairs throughout X:
for each pair it finds a column j for which the interval of
\(K_{ij}K_{h0}-K_{i0}K_{hj}\) excludes zero. Hence every exact root in X
has twelve pairwise nonproportional rows
\[
K_{(b,i),j}=a^b_{j-i},\qquad b=0,1,\quad i=0,\ldots,5.
\tag{6}
\]
In particular both blocks have genuine row period six and the two blocks
are not shifted or scaled copies. This construction removes a row orbit;
it is not a duplication of the eighteen-row witness.

## 3. Positive marginals and an actual original initialization

At the exact root use
\[
r_{(b,i)}=w_b/6,\qquad c_j=1/6,\qquad
M=K\operatorname{diag}(d),\qquad v^{-1}=d/e.
\tag{7}
\]
Every matrix entry, marginal and auxiliary-start entry is positive.
Both marginal totals equal one. The auxiliary start is explicitly rational
because q is fixed rational. The matrix and row masses use the exact real
root; they are not asserted rational. Multiplying columns by positive d
preserves all twelve row-direction distinctions.

Let \(D_K(x)=K^T(r/(Kx))\), \(S_K(x)=c/D_K(x)\).
Equations (3)--(4) imply
\[
z_jD_K(z)_j=p_j,\qquad S_K(z)=\alpha q.
\tag{8}
\]
Column rotation permutes the rows inside each block and preserves r.
Therefore \(D_K(Rx)=RD_K(x)\); uniform c then gives
\[
S_K(R^kz)=\alpha R^kq\quad\text{for all integers }k.
\tag{9}
\]
This applies the fully written
[generic real-seed construction](../../mx6/seed_parameter_six_cycle/PROOF.md).

For completeness, its all-time original-algorithm induction is explicit
here. With
\[
Y_k=\alpha\operatorname{diag}\left(\frac r{KR^kz}\right)
 K\operatorname{diag}(R^kq),
\tag{10}
\]
the original updates starting at \((X^0,v^{-1})=(M,d/e)\) satisfy
\[
X^{k+1}=Y_k,\qquad
v^k=\alpha^{k+1}\frac{R^kq}{R^{k-1}q}\qquad(k\ge0).
\tag{11}
\]
Indeed \(X^0v^{-1}=Kz\), so \(u^0=r/(Kz)\), and (8) gives
\(v^0=\alpha q/d\) and \(X^1=Y_0\). If (11) holds at k−1, use
\((R^{k-1}q)^2/R^{k-2}q=R^kz\) to obtain
\[
X^kv^{k-1}=\alpha^{k+1}r\odot\frac{KR^kz}{KR^{k-1}z},\qquad
u^k=\alpha^{-(k+1)}\frac{KR^{k-1}z}{KR^kz}.
\]
Consequently
\[
(X^k)^Tu^k
=\alpha^{-k}(R^{k-1}q)\odot D_K(R^kz)
=\alpha^{-(k+1)}c\odot\frac{R^{k-1}q}{R^kq}.
\]
This gives the next v in (11), and multiplying the row and column update
factors gives \(X^{k+1}=Y_k\). Thus the asserted orbit is reached from
an actual valid original initialization, rather than an unrelated
second-order state.

## 4. Exact least period and scope

Formula (10) gives \(Y_{k+6}=Y_k\). If \(Y_s=Y_t\), entry ratios
within any fixed positive row cancel its row factor and the fixed entries
of K. They imply that \(R^sq\) and \(R^tq\) are proportional. The full
projective period proved above forces \(s=t\pmod6\). Hence the six
matrices \(Y_0,\ldots,Y_5\) are pairwise distinct, the actual matrix tail
has exact least period six, and it cannot converge.

The two response columns in (3) have rank at most two. There is no claim
of an invertible six-by-six block-weight system. Four seed controls,
along with two mass controls, supply the six-variable local root
interface whose nonsingularity is certified in (5). This explains why
the [full-rank block-basis row budget](../../mx6/orbit_rank_budget/PROOF.md)
does not obstruct twelve rows.

The construction proves failure for one explicit positive rational
auxiliary start, with positive orbit-invariant row masses and uniform
column masses. It does not prove uniform row masses, attracting failure,
a neighborhood of failing matrices, rational matrix entries, or a global
minimum row count. The older eighteen-row fully Lean-certified compact
model and the separate new compact twelve-row model retain their own
verification statuses.
