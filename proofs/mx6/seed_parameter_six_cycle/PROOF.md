# Positive real seed roots give valid original six-cycle failures

Agent 2. Full analytic binding recorded **2026-11-16 03:10 UTC**.
The construction permits arbitrary positive real seeds and masses,
with row-orbit lengths dividing six. It applies to the new 18-,
30-, 42-, 44- and 48-row interval certificates. Independent source
audits and 200-digit directed-interval replays for the larger four
passed at 2026-11-16 03:09:17 UTC; the 18-row application passed
at 03:18:39 UTC with 250 digits. Complete Lean root-existence coverage
is separate and remains pending.

## 1. Arbitrary positive orbit seeds and the exact interpolation equation

Index six columns modulo six and let \((Rv)_j=v_{j-1}\).
Fix any finite list of positive real seeds \(a^\ell\), of
length \(d_\ell\in\{1,2,3,6\}\), and positive real block
masses \(w_\ell\). Define \(m=\sum_\ell d_\ell\),
\[
K_{(\ell,i),j}=a^\ell_{(j-i)\bmod d_\ell},\qquad
r_{(\ell,i)}=w_\ell/d_\ell,
\quad 0\le i<d_\ell,
\tag{1}
\]
and set \(c_j=1/6\). Neither rational seed values nor powers
of two are required.

Fix \(q>0\) of full cyclic projective period six. Put
\[
d=R^{-1}q,\quad e=R^{-2}q,\quad z=d^2/e,
\quad\alpha=\frac16\sum_j\frac{z_j}{q_j}>0,
\quad p_j=\frac{z_j}{6\alpha q_j}.
\tag{2}
\]
Thus \(p>0\) and \(\sum_jp_j=1\). For each block define
\[
B_{j\ell}(a,z)=\frac1{d_\ell}\sum_{i=0}^{d_\ell-1}
\frac{K_{(\ell,i),j}z_j}{\sum_hK_{(\ell,i),h}z_h}.
\tag{3}
\]
Every denominator is positive and every column of \(B\) has
coordinate sum one. Assume the exact interpolation equations
\[
Bw=p.
\tag{4}
\]
Summing (4) proves \(\sum_\ell w_\ell=1\). Hence (1)
defines positive probability row marginals with the same total as c.

Let \(D_K(z)=K^T(r/(Kz))\) and \(S_K(z)=c/D_K(z)\).
By (1)--(4),
\[
z_jD_K(z)_j=\sum_\ell w_\ell B_{j\ell}=p_j,
\qquad S_K(z)_j=\frac{z_j}{6p_j}=\alpha q_j.
\tag{5}
\]
Thus (4) is precisely the one-input positive scaling condition.

## 2. Covariance propagates that condition around all six phases

Rotating the columns permutes the rows within each block, because
\(d_\ell\) divides six. Those permutations preserve \(r\),
since each block has equal row mass. Therefore
\[
D_K(Ru)=R D_K(u),\qquad S_K(Ru)=R S_K(u)
\quad(u>0).
\tag{6}
\]
For example, \((KRu)_{(\ell,i)}=(Ku)_{(\ell,i-1)}\),
with the row index reduced modulo \(d_\ell\); reindexing
the finite sums in \(D_K\) proves (6). Uniform \(c\)
commutes with rotation as well. Hence
\[
S_K(R^kz)=\alpha R^kq\quad\text{for every integer }k.
\tag{7}
\]
This handles the length-two orbit present in the 44-row certificate
as well as the full length-six blocks in all four certificates.

## 3. Explicit valid original input and all-time induction

Use the actual original input matrix and auxiliary start
\[
M=K\operatorname{diag}(d),\qquad v^{-1}=d/e.
\tag{8}
\]
They are strictly positive. Define the six periodic matrix phases
\[
Y_k=\alpha\operatorname{diag}\left(\frac r{KR^kz}\right)
K\operatorname{diag}(R^kq).
\tag{9}
\]
We prove directly from the original algorithm that, for every \(k\ge0\),
\[
X^{k+1}=Y_k,\qquad
v^k=\alpha^{k+1}\frac{R^kq}{R^{k-1}q}.
\tag{10}
\]
At \(k=0\), \(X^0v^{-1}=K(d^2/e)=Kz\), so
\(u^0=r/(Kz)\). Equation (5) gives
\((X^0)^Tu^0=d\odot c/(\alpha q)\), whence
\(v^0=\alpha q/d\) and \(X^1=Y_0\). This proves the base case.

For the induction step \(k\ge1\), suppose (10) holds at
\(k-1\). Since
\((R^{k-1}q)^2/(R^{k-2}q)=R^kz\),
\[
X^kv^{k-1}
=\alpha^{k+1}\,r\odot\frac{KR^kz}{KR^{k-1}z},
\quad
u^k=\alpha^{-(k+1)}\frac{KR^{k-1}z}{KR^kz}.
\]
Then (7) implies
\[
(X^k)^Tu^k
=\alpha^{-k}(R^{k-1}q)\odot D_K(R^kz)
=\alpha^{-(k+1)}c\odot\frac{R^{k-1}q}{R^kq}.
\]
Dividing c by this vector yields exactly \(v^k\) in (10),
and multiplication of the diagonal factors gives \(X^{k+1}=Y_k\).
Thus the actual original iterates, including the initialization
slice, are proved for all time.

Equation (9) gives \(Y_{k+6}=Y_k\). If \(Y_s=Y_t\),
take ratios of any fixed positive row's entries in columns \(j,h\).
The fixed factors \(K_{ij}/K_{ih}\) cancel, so
\((R^sq)_j/(R^sq)_h=(R^tq)_j/(R^tq)_h\) for all \(j,h\).
Thus the two rotated vectors are proportional. They have the same
coordinate sum, so they agree, contrary to the full period of q
unless \(s=t\pmod6\). The six matrices are distinct.
The matrix sequence is therefore exactly periodic of least
period six after its first step and cannot converge.

## 4. How the interval certificates supply exact positive roots

Each new certificate fixes positive rational seed and weight centers,
six selected multiplicative control parameters \(t\), a fixed
positive rational full-period direction \(q\), and its exact
rational target in (2). A control changes a positive block mass
or a seed entry; the list is recorded in each certificate. The
18-row instance uses three mass and three seed controls. The
larger four use five mass and one seed control. Other positive
added-block masses, where present, are fixed rationals. The root function is
the six-dimensional rational map
\[
F_j(t)=\sum_\ell w_\ell(t)B_{j\ell}(a(t),z)-p_j.
\tag{11}
\]
On the closed exact cube \(X=\{\|t-\mathbf1\|_\infty\le10^{-30}\}\),
all seed values, masses and row denominators are strictly positive.
The function is consequently continuously differentiable there.

The certificate records an exact rational nonsingular matrix C.
Its independent checker evaluates F at the rational center and
encloses its Jacobian on X with 200-decimal-digit directed interval
arithmetic. It checks both
\[
\sup_{t\in X}\|I-CDF(t)\|_\infty<1/2
\]
and the strict inclusion
\[
\mathbf1-CF(\mathbf1)+[I-CDF(X)](X-\mathbf1)
\subset\operatorname{int}X.
\tag{12}
\]
These bounds imply a unique exact root in X. To see this without
assuming a solver verdict, let \(G(t)=t-CF(t)\). The mean-value
formula and (12) show that G maps the closed cube into itself
and is a contraction with constant less than one half. Its
successive iterates from the center are Cauchy by the geometric
distance bound. Completeness gives a fixed point, continuity gives
\(CF(t_*)=0\), and nonsingularity of C gives \(F(t_*)=0\).
The same contraction inequality proves uniqueness in X.
The resulting seeds and weights are positive exact real values
defined by rational equations and the isolating cube; the rounded
rational centers alone are not asserted to solve (11).

The generator differentiates normalized row posteriors; the
independent checker uses the raw quotient rule
\((N'D-ND')/D^2\). The two formulations match the exact
parameterization, including seed/weight cross dependence.
No floating-point approximation to a root is used as the existence
argument. Positivity and (11) give all assumptions of Sections 1--3.

## 5. Distinct row directions and the concrete shapes

For each pair of interval-enclosed rows K_i,K_h, the checker finds
a column j for which
\(K_{ij}K_{h0}-K_{i0}K_{hj}\) has an interval excluding zero.
Thus no possible exact root in X makes the pair proportional.
The positive common column factor d in (8) preserves this property.
All rows of each concrete matrix are therefore in distinct directions.

The certificates for the original fixed q are in
[30 rows](../../../results/30x6/seed_parameter_six_cycle/interval_certificate.json),
[42 rows](../../../results/42x6/seed_parameter_six_cycle/interval_certificate.json),
[44 rows](../../../results/44x6/seed_parameter_six_cycle/interval_certificate.json), and
[48 rows](../../../results/48x6/seed_parameter_six_cycle/interval_certificate.json).
Their orbit lengths are respectively
\[
(6,6,6,6,6),\quad(6,6,6,6,6,6,6),
\]
\[
(6,6,6,6,6,6,6,2),\quad(6,6,6,6,6,6,6,6).
\]
They share the exact direction
\(q=(256,8192,32768,2048,1,4)\),
\(d=(8192,32768,2048,1,4,256)\), and
\(v^{-1}=(1/4,16,2048,1/4,1/64,1/32)\).
The independent checker is
[code/mx6/seed_parameter_six_cycle/check.py](../../../code/mx6/seed_parameter_six_cycle/check.py).
Agent 2's independent full-source audit and replays passed at
03:09:17 UTC, separating all 435, 861, 946 and 1128 row pairs,
respectively.

There is also an [18-row certificate](../../../results/18x6/seed_parameter_six_cycle/interval_certificate.json)
with three full length-six blocks and a different explicitly
fixed positive rational q. Its six controls change the three
block masses and seed entries (block,index)=(2,3),(0,4),(0,5).
The same general formulas (2)--(10) apply without modification.
Its q has fixed entries \(q_2=32768,q_4=1,q_5=4\), so
it has neither period two nor period three. The exact checker
also compares every nonidentity rotation. Agent 2's independent
250-digit replay passed at 03:18:39.908234–03:18:39.973784 UTC,
including all 153 row-pair separations. The
[shape application](../../18x6/seed_parameter_six_cycle/PROOF.md)
records its exact certificate binding and valid-start formulas.

These are interval-certified real-seed constructions with distinct
rows, separate from the explicit duplicated-row rational lifts.
The 18-row application lowers the analytically/interval-certified
row upper bound to 18. It does not assert uniform row marginals,
attracting failure, or that every nearby initial vector fails.
Their exact all-time analytic binding is (10); the status of
the Lean orbit theorem and the numerical root-existence bridge
must be reported separately.
