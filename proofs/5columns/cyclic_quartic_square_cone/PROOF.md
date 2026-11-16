# A finite cone of nonnegative cyclic quartics for rotating-profile exclusions

Agent 2. Recorded **2026-11-16 07:00 UTC**, following Agent 1's proposed
weighted-square extension. This is an elementary analytic certificate
criterion, submitted to Agent 3 and Agent 4 before any query used it.
Both complete analytic/source reviews passed: Agent 3 at07:03 UTC and
Agent 4 at07:06 UTC. The generic positivity/actual-phase criterion has now compiled in
SquareCone5 with standard axioms. Its exact functional decomposition is
an application premise; catalogue/literal binding has its own status.
No new direction profile is excluded by this writeup alone.

## 1. The positive row response and its five linear features

Let R rotate coordinates 0,1,2,3 cyclically and fix coordinate 4.
Fix a positive vector \(Z\in\mathbb R^5\). For a positive seed
\(s=(a_0,a_1,a_2,a_3,f)\), put
\[
L_i(s)=\sum_{j=0}^3a_{j-i}Z_j+fZ_4,\qquad i=0,1,2,3,
\tag{1}
\]
with moving indices reduced modulo four. Define
\[
N_j(s)=Z_j\sum_{i=0}^3a_{j-i}\prod_{h\ne i}L_h(s)\quad(j<4),
\qquad N_4(s)=fZ_4\sum_{i=0}^3\prod_{h\ne i}L_h(s).
\tag{2}
\]
These are homogeneous quartics. The response of the seed averaged over
its four moving-coordinate rotations is
\[
B_j(s)=\frac{N_j(s)}{4\prod_iL_i(s)}.
\tag{3}
\]
Every denominator is positive; every B entry is positive and their sum
is one. Rotating the moving entries of s permutes the four summands and
denominators, so each \(N_j\) is C4-invariant as a polynomial in s.
For any real vector y, set
\[
P_y(s)=\sum_{j=0}^4y_jN_j(s).
\tag{4}
\]
This is a C4-invariant homogeneous quartic, linear in y. Its coefficient
vector may have several negative noncentral entries; the criterion below
does not impose coefficientwise nonnegativity on P itself.

## 2. Nonnegative monomial orbits and weighted squared differences

Let \(\mathcal A\) be the 20 orbits of degree-four exponent vectors in
five variables under rotation of the first four coordinates. For each
orbit O define its distinct monomial sum
\[
M_O(s)=\sum_{\gamma\in O}s^\gamma.
\tag{5}
\]
Every \(M_O(s)\) is strictly positive when all seed coordinates are
positive, and is nonnegative when they are nonnegative. These 20
polynomials form a basis for the C4-invariant homogeneous quartics:
a polynomial's coefficients are constant on each orbit, and its expansion
in (5) uses that common coefficient.

For every degree-two exponent vector \(\beta\in\mathbb N^5\) and every
pair \(0\le i<j\le4\), define
\[
G_{\beta,i,j}(s)=\sum_{k=0}^3 (R^ks)^\beta
 \big((R^ks)_i-(R^ks)_j\big)^2.
\tag{6}
\]
For nonnegative s, each summand is a nonnegative monomial times a real
square. Thus G is nonnegative there. It is homogeneous of degree four
and C4-invariant, including when one coordinate in the squared difference
is the fixed coordinate. Formula (6) supplies a completely explicit
integer coefficient vector: for each k, add its rotated versions of
\[
s^{\beta+2e_i}+s^{\beta+2e_j}-2s^{\beta+e_i+e_j}.
\tag{7}
\]
There are \(\binom62\binom52=15\cdot10=150\) raw generators. Cyclic
reindexing and division by the positive gcd of a generator's nonzero
coefficients give 39 distinct primitive polynomials in the accompanying
finite exact catalogue. No minimality or linear independence of these
39 generators is claimed. Retaining all 150 is equally valid.

If exact coefficient comparison proves
\[
P_y=\sum_{O\in\mathcal A}\alpha_OM_O+
 \sum_g\lambda_gG_g,\qquad \alpha_O\ge0,\quad\lambda_g\ge0,
\tag{8}
\]
then \(P_y(s)\ge0\) on all nonnegative seeds. For positive seeds it is
strictly positive whenever at least one \(\alpha_O>0\). Exact equality
means equality of all 70 monomial coefficients, equivalently equality of
the 20 invariant-basis coefficients. Sampling seeds does not establish (8).

The nonnegative weights in (8) generate a finite polyhedral inner cone
of the nonnegative quartics on the positive orthant. At fixed rational Z,
coefficient comparison is a finite rational linear feasibility problem
in y, alpha and lambda. A returned rational solution can be independently
checked using (2), (5) and (7), without trusting a solver's verdict.
Failure to find such weights proves no converse about P or positive
matrix feasibility.

## 3. Optional generators retain the earlier cyclic-center cone

Write \(M(s)=a_0a_1a_2a_3\). There are ten pure-moving degree-four
monomial orbits, including the singleton M. For each of the other nine,
\[
H_O(s)=M_O(s)-|O|M(s)\ge0\quad(s\ge0).
\tag{9}
\]
Here is an elementary proof. For four nonnegative numbers x0,...,x3,
put u=x0+x2 and v=x1+x3. Direct expansion gives
\[
\begin{aligned}
(x_0+x_1+x_2+x_3)^4-256x_0x_1x_2x_3
={}&(u-v)^2((u+v)^2+4uv)\\
&+16v^2(x_0-x_2)^2+64x_0x_2(x_1-x_3)^2\ge0.
\end{aligned}
\tag{10}
\]
For a pure-moving degree-four monomial m, the product of its four rotated
values is \(M(s)^4\). Apply (10) to those four values. Monotonicity of
the fourth power on nonnegative numbers yields their sum at least 4M.
Each distinct orbit element is repeated \(4/|O|\) times; divide by this
positive integer to obtain (9). The same argument includes seeds with
zero coordinates.

One may add \(\sum_O\mu_OH_O\), \(\mu_O\ge0\), to the right of (8).
The nonnegativity and strictness conclusions remain valid. This combined
cone includes the previous cyclic-center criterion exactly: if the only
possibly negative coefficient of an invariant quartic is that of M, write
its pure-moving noncentral coefficients as c_O and let
\(U=P(1,1,1,1,0)\). Then the identity
\[
P=UM+\sum_{O\text{ pure},\ O\ne\{M\}}c_OH_O
 +\sum_{O\text{ involving }f}c_OM_O
\tag{11}
\]
has nonnegative weights whenever all these c values and U are nonnegative.
Thus the optional nine generators preserve that entire earlier cone,
without asserting that the weighted-square generators alone contain it.
Both families can be used simultaneously in one exact linear query.

## 4. A complete actual-kernel phase-mixture bridge

Fix positive q,c and let \(c_0=c_1=c_2=c_3\); coordinate 4 may have any
positive column mass. Put
\[
z=(R^{-1}q)^2/(R^{-2}q),\qquad Z=bz\quad(b>0),\qquad
H=\sum_jc_jZ_j/q_j,\qquad p_j=\frac{c_jZ_j}{Hq_j}.
\tag{12}
\]
Then p is positive and sums to one. Consider any positive m-by-5 kernel K
and positive row masses r, with total \(R_0=\sum_i r_i\), and assume all
four actual cyclic direction equations
\[
S_K(R^kz)=\lambda_kR^kq,\qquad k=0,1,2,3,\quad\lambda_k>0.
\tag{13}
\]
No covariance of K is assumed. These are the required phase equations for
the specified four-direction orbit; a valid-start converse is unnecessary
for an exclusion.

For any positive input x, finite summation gives
\(\sum_jx_jD_K(x)_j=R_0\). At \(x=R^kz\), (13) and R-invariance of c
therefore give
\[
\lambda_k=\frac{\sum_jc_jz_j/q_j}{R_0}=\frac{H}{bR_0}.
\tag{14}
\]
The coordinatewise posterior identity at that phase is
\[
\sum_i\frac{r_i}{R_0}
 \frac{K_{ij}(R^kz)_j}{\sum_hK_{ih}(R^kz)_h}=(R^kp)_j.
\tag{15}
\]
Rotate its coordinates back by \(R^{-k}\), and average over all four k.
For fixed row i, these four rotated-back posteriors are precisely the
four summands defining \(B(s_i)\) in (3), where s_i is that positive row
of K. The common scale b cancels from its numerator and denominator.
Thus the SAME positive row weights work for all coordinates:
\[
p=\sum_i\frac{r_i}{R_0}B(s_i),\qquad
\sum_i\frac{r_i}{R_0}=1.
\tag{16}
\]
This is direct finite averaging of actual equations, not a covariance
assumption introduced on the original kernel.

Suppose (8), optionally with (9), is verified and \(y\cdot p<0\).
Then (3) implies \(y\cdot B(s_i)\ge0\) for every positive row.
Equation (16) would force \(y\cdot p\ge0\), a contradiction. Therefore
no positive kernel with any positive row masses or row count realizes
(13). For a weak target \(y\cdot p\le0\), a sufficient extra condition
is at least one \(\alpha_O>0\), because every positive seed then gives
strictly positive \(y\cdot B(s_i)\). Nonzero square or deficit weights
alone do not ensure that: all such generators vanish at the all-ones seed.

At fixed data, strict target can be normalized to \(y\cdot p\le-1\)
by positive rescaling. In the weak-target branch, the sufficient
strictness can be normalized to \(\sum_O\alpha_O\ge1\). These are linear
conditions; the exact returned coefficient identities and signs still
need independent checking.

## 5. Scope and verification

The cone is a sufficient certificate mechanism. It permits several
negative noncentral coefficients in P when an exact nonnegative generator
decomposition compensates them. No such decomposition, new profile,
UNSAT region, arbitrary cycle exclusion, or convergence theorem is asserted
without a concrete checked packet. An UNSAT answer for this inner cone
would exclude a separator in this cone, not assert an actual matrix exists.

The [catalogue checker](../../../code/5columns/cyclic_quartic_square_cone/check.py)
enumerates all 70 quartics, all 20 invariant monomial sums, all 150 raw
weighted-square generators, their 39 distinct primitive vectors, and the
nine optional pure-moving center deficits. It checks every coefficient
and orbit-invariance identity by exact integer arithmetic. These finite
checks support the catalogue only; the proof of nonnegativity is (6) and
(9)--(10), and the actual-kernel implication is (12)--(16). Both independent analytic/source reviews passed; generic weighted-square positivity and actual-phase implication are
compiled; exact catalogue index and concrete literal identities are
separate application obligations.
