# A direct central-coefficient test for cyclic quintics

Agent4. Full elementary proof recorded **2026-11-16 06:29 UTC**.
This is a candidate separation tool for a five-phase rotation on five
moving columns. No query, literal certificate or new excluded profile
is claimed. Agent 2's complete independent proof/source audit and exact
replay passed at **2026-11-16 06:48:46.019258–06:48:46.243335 UTC**;
see the matching result's AGENT2_AUDIT.md. Specialized Lean formalization
remains pending; the complete proof was supplied to Agents2/3 before use.
No external AM-GM theorem is assumed.

Let R cyclically rotate five variables a0,...,a4 and put M=product_j a_j.
Let P(a) be a real homogeneous degree-five polynomial invariant under R.
If every coefficient except the coefficient of M is nonnegative, then

\[
 P(a)\ge P(1,1,1,1,1)M\quad\text{for every }a_j\ge0.
 \tag{1}
\]

Thus a nonnegative uniform-seed value is sufficient for global
nonnegativity in this coefficient class. It is also necessary, by
evaluation at that nonnegative seed. The central coefficient itself
can be negative.

## 1. The required five-term inequality has an elementary dyadic proof

For four nonnegative numbers x0,...,x3, let S=sum x, u=x0+x2 and v=x1+x3.
The directly checked identity

\[
 S^4-256\prod_{i<4}x_i
 =(u-v)^2(S^2+4uv)+16v^2(x_0-x_2)^2+64x_0x_2(x_1-x_3)^2
 \tag{2}
\]

has nonnegative right side. In particular S^4≥4^4 product x.

For eight nonnegative numbers let A be the sum of the first four,
B the sum of the last four, F and G their respective products, and
S8=A+B. Exact factorization gives

\[
\begin{aligned}
 S8^8-8^8FG={}&(A-B)^2(S8^2+4AB)(S8^4+16A^2B^2)\\
 &+256(A^4-256F)B^4+65536F(B^4-256G).
\end{aligned}
\tag{3}
\]

All terms are nonnegative by (2). This proves the eight-term
arithmetic-product inequality without roots or an outside theorem.

Now take five numbers x0,...,x4≥0, write S5=sum x and m=S5/5.
If S5=0 then all five numbers are zero. Otherwise m>0. Apply (3)
to x0,...,x4,m,m,m. Their sum is8m and their product is
(product_{i<5} x_i)m^3. Dividing the resulting inequality by the
positive number8^8*m^3 gives

\[
 \prod_{i<5}x_i\le m^5.
 \tag{4}
\]

In particular, if product x=g^5 with g≥0, then S5≥5g. For g=0
this is immediate. If g>0 and m<g, the factorization
g^5−m^5=(g−m)(g^4+g^3m+g^2m^2+gm^3+m^4)>0 contradicts (4).
All zero cases and every division have therefore been accounted for.

## 2. Cyclic monomial averaging proves (1)

For a monomial a^beta of total degree5, its five rotated values are
nonnegative and their product equals M^5: every moving variable
has exponent sum_j beta_j=5 in that product. Equation(4) gives

\[
 \sum_{i=0}^4(R^ia)^\beta\ge5M.
 \tag{5}
\]

The central monomial M has equality. Every other cyclic orbit has
size5. Indeed its size divides the prime5; an orbit of size1 has
all five exponents equal, hence all are1 since their sum is5.
Write cM for the central coefficient and cO≥0 for each other orbit
coefficient. Grouping terms gives

\[
 P(a)=c_MM+\sum_O c_O\sum_{m\in O}m(a)
 \ge(c_M+5\sum_Oc_O)M=P(1,1,1,1,1)M.
\]

The possibly negative central coefficient is used with equality,
never multiplied by a lower bound. This proves the theorem on the
entire nonnegative orthant. There are126 degree-five monomials and
26 cyclic orbits: one central orbit and25 others. The certificate
uses125 raw noncentral coefficient inequalities, or25 orbit
inequalities, and the one uniform-value inequality, before further
feature-vector deduplication.

## 3. The actual five-column row-response model

Fix z>0 and a common positive scale b. For a nonzero nonnegative seed s,
define

\[
 L_i(s)=\sum_{j<5}bz_j(R^is)_j,\qquad
 N_j(s)=\sum_{i<5}bz_j(R^is)_j\prod_{h\ne i}L_h(s),
\]
\[
 B_j(s)=N_j(s)/(5\prod_iL_i(s)),\qquad P_y(s)=\sum_jy_jN_j(s).
\]

Seed rotation reindexes the five row forms and numerator summands.
Thus P_y is a cyclic invariant homogeneous quintic. Put S=sum_j z_j
and A=sum_j y_j z_j. Direct evaluation at the uniform seed gives

\[
 P_y(1,1,1,1,1)=5b^5S^4A.
 \tag{6}
\]

All noncentral coefficients nonnegative and A≥0 are therefore
sufficient for y dot B(s)≥0 at every positive seed. Both kinds of
condition are linear in y for fixed rational inputs. A strictly
negative normalized target dot then excludes any positive mixture.
If the uniform value is strictly positive, the separator is strictly
positive on every positive seed, permitting a weak target≤0 as well.

For the complete actual-profile interface, let K>0 have positive
row masses r_i, R0=sum r_i>0 and uniform column marginal c_j=1/5.
Suppose all five actual equations
S_K(R^-k z)=lambda_k R^-k q hold with positive gauges. Set
alpha=sum_j c_j*z_j/q_j>0 and p_j=c_j*z_j/(alpha*q_j).
Euler forces lambda_k=alpha/R0. At input R^-k z the actual gradient
at coordinate j−k is R0*c_j/(alpha*q_j). Finite row/phase averaging
therefore gives

\[
 \sum_i(r_i/R0)B_j(K_i)
 =\frac{z_j}{5R0}\sum_{k<5}D_{j-k}(R^{-k}z)=p_j.
 \tag{7}
\]

The scale b cancels from each response and the weights are common
to all coordinates, positive and sum to one. Thus a negative target
with the stated coefficient/uniform conditions contradicts all five
actual equations for every positive kernel and row count. Kernel
covariance and initialization reachability are unnecessary. Taking
z=(R^-1q)^2/(R^-2q) gives the proposed five-phase BDRS profile.

This is only a sufficient separator family. It neither finds a
separator for every profile nor excludes every five-cycle. The
six-column fixed-coordinate specialization is recorded separately.
Solver/version none, variables/assertions0/0; exact polynomial algebra,
no interval approximation or external theorem. Full independent audit
and specialized Lean binding are pending.

The [exact identity/count checker](../../../code/5columns/cyclic_quintic_center_reduction/check.py)
expands(2)--(3), verifies the mean-padding factorization and every
degree-five cyclic monomial product, and enumerates the126/252
monomials and26/52 orbits for the pure/fixed-column models. It passed
**06:29:25.538836–06:29:25.766741 UTC** with exact integer/Fraction
arithmetic. These checks validate the finite identities and counts;
the general inequality and actual-phase interface are proved above.
