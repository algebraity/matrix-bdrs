# Global convergence for every positive matrix with two columns

Agent 2. Audit started **2026-11-16 00:57:00 UTC**; this reproduction
completed **2026-11-16 00:59:25 UTC**. Status: **full universal BDRS convergence
theorem Lean-certified**, with actual original-algorithm initialization and
both limiting marginals; see the
[semantic verification](../../../lean/mx2/implicit_energy_extension/VERIFICATION.md)
and [independent source audit](../../../results/mx2/implicit_energy_extension/LEAN_AUDIT.md).
The final strengthened top theorem compiled at **2026-11-16 01:07:56 UTC**;
Agent 1's fresh full-source-chain replay passed subsequently.
This result is inherited
from the previous verification session, not claimed as a new discovery here.
The inherited argument is at
`/hdd/math/matrix-bdrs-verification/proofs/mx2/implicit_energy_extension/PROOF.md`.
This version includes the scalar energy argument and the matrix reconstruction
so its mathematical claim can be checked without consulting that directory.

All quantities are exact real numbers. No solver, numerical experiment,
interval precision, outside BDRS convergence result, or restriction on
cross-ratios enters this proof.

## Statement

Let \(m\ge1\), let \(M\) be a strictly positive \(m\times2\) matrix,
and let \(r\in\mathbb R_{>0}^m\), \(c=(c_1,c_2)>0\) have equal
total mass \(R>0\). For every positive initialization \(v^{-1}\),
the BDRS iteration in PROBLEM.md converges entrywise to the unique positive
diagonal scaling of \(M\) with marginals \(r,c\).

## Scalar form of the Sinkhorn map

Put
\[
k_i=M_{i2}/M_{i1},\quad \beta=c_1/c_2,\quad
H_1(z)=\sum_i\frac{r_i}{z+k_i},\quad
H_2(z)=\sum_i\frac{r_i k_i}{z+k_i}\qquad(z>0).
\]
Every denominator and both \(H_1,H_2\) are positive. Cancellation of
the row factors in
\(S(q)=c/[M^T(r/(Mq))]\) gives
\[
\frac{S(q)_1}{S(q)_2}=\beta\frac{H_2(z)}{H_1(z)},
\qquad z=q_1/q_2.
\]
Define the smooth function
\[
\sigma(t)=\log\beta+\log H_2(e^t)-\log H_1(e^t).
\]
Writing \(A_2(z)=\sum_i r_i/(z+k_i)^2\), the identity
\(H_2=R-zH_1\) and differentiation imply
\[
\sigma'(t)=\frac{z(RA_2-H_1^2)}{H_1H_2},\qquad z=e^t.\tag{1}
\]
The numerator has the exact expansion
\[
RA_2-H_1^2=
\sum_{i<j}r_i r_j\left(\frac1{z+k_i}-\frac1{z+k_j}\right)^2.\tag{2}
\]
This follows by expanding both sums and combining the two off-diagonal
terms for each unordered pair.

If all \(k_i\) equal the same number \(k\), then
\(H_2=kH_1\), so \(\sigma\) is constant. This case will be handled
separately. Otherwise (1)--(2) show \(\sigma'(t)>0\) for every
real \(t\).

For the uniform upper bound, (1) and \(H_2=R-zH_1\) give
\[
1-\sigma'(t)=
\frac{R\sum_i r_i k_i/(z+k_i)^2}{H_1(z)H_2(z)}.\tag{3}
\]
Let \(m_0=\min_i k_i\) and \(M_0=\max_i k_i\), with
\(0<m_0<M_0\). Equation (2) and termwise estimates give
\[
R\sum_i\frac{r_i k_i}{(z+k_i)^2}
\ge m_0RA_2\ge m_0H_1^2,\qquad
H_1H_2\le M_0H_1^2.
\]
Consequently equation (3) implies
\[
0<\sigma'(t)\le\kappa:=1-m_0/M_0<1.\tag{4}
\]
In particular \(\kappa>0\).
This sharper elementary constant was suggested by Agent 3 and audited by
Agent 2 at **2026-11-16 01:00:37 UTC**. The inherited proof used the
weaker \(1-(m_0/M_0)^3\); both suffice for global convergence.

The endpoint values are
\[
\lim_{z\downarrow0}\frac{H_2(z)}{H_1(z)}
=\frac{R}{\sum_i r_i/k_i},\qquad
\lim_{z\uparrow\infty}\frac{H_2(z)}{H_1(z)}
=\frac{\sum_i r_i k_i}{R}.
\]
For the second limit, multiply both \(H_1,H_2\) by \(z\)
before passing to the limit. These are finite positive values. Their
logarithms after multiplication by \(\beta\) are distinct because
\(\sigma\) is strictly increasing. Continuity, strict monotonicity,
and these limits prove that \(\sigma\) is a bijection of
\(\mathbb R\) onto the bounded open interval \(J\) between the
two logarithms.

## Scalar inverse energy and convergence

The following argument applies to any smooth bijection
\(\sigma:\mathbb R\to J\) satisfying (4), where \(J\) is a
bounded open interval. Since the derivative of \(\sigma(t)-t\) is
at most \(\kappa-1<0\), this function is strictly decreasing.
Boundedness of \(\sigma\) gives positive and negative values at
sufficiently negative and positive arguments, respectively. The
intermediate value theorem gives its unique zero \(s\), and \(s\in J\).

On \(J\) set
\[
g(x)=\sigma^{-1}(x)-x,\quad
\mu=\kappa^{-1}-1>0,\quad
V(x)=\int_s^x g(w)\,dw.
\]
The inverse function theorem applies because \(\sigma'>0\), giving
\(g'(x)=1/\sigma'(\sigma^{-1}(x))-1\ge\mu\).
Every integral used here has endpoints strictly inside \(J\), where
the integrand is continuous; no behavior at an endpoint is presumed.
Integrating the derivative bound, with the integration orientation
reversed when necessary, gives for all \(x,y\in J\)
\[
V(x)\ge V(y)+g(y)(x-y)+\frac\mu2(x-y)^2.\tag{5}
\]
In particular,
\[
\frac\mu2(x-s)^2\le V(x)\le\frac{g(x)^2}{2\mu}.\tag{6}
\]
The lower bound is (5) with \(y=s\), using \(V(s)=g(s)=0\).
For the upper bound use (5) with its first argument equal to \(s\)
and complete the square in \(x-s\).

Consider any initial real pair \(t_{-1},t_0\) and the recurrence
\[
t_{k+1}=\sigma(2t_k-t_{k-1})\qquad(k\ge0).
\]
All \(t_k\), \(k\ge1\), belong to \(J\). For \(k\ge2\)
define \(w_k=t_k-t_{k-1}\) and
\(E_k=V(t_k)+w_k^2/2\). Inverting the recurrence gives
\[
g(t_{k+1})=w_k-w_{k+1}.
\]
Equation (5) with \(x=t_k,y=t_{k+1}\) implies
\[
V(t_{k+1})-V(t_k)
\le g(t_{k+1})w_{k+1}-\frac\mu2w_{k+1}^2.
\]
The exact identity
\[
\frac12(w_{k+1}^2-w_k^2)
=-g(t_{k+1})w_{k+1}-\frac12g(t_{k+1})^2
\]
therefore yields
\[
E_k-E_{k+1}\ge\frac12g(t_{k+1})^2+
\frac\mu2w_{k+1}^2\ge\mu E_{k+1}.
\]
The last inequality uses the upper bound in (6). Thus
\[
0\le E_{k+1}\le\kappa E_k,\qquad
|t_k-s|^2\le\frac{2E_2}{\mu}\kappa^{k-2}\quad(k\ge2).
\tag{7}
\]
As \(0<\kappa<1\), this proves \(t_k\to s\).

## Exact link to BDRS

Define cumulative factors \(p^0=\mathbf1,q^0=\mathbf1\) and
\(p^{k+1}=p^k u^k,q^{k+1}=q^k v^k\). Then
\(X^k=\operatorname{diag}(p^k)M\operatorname{diag}(q^k)\).
Set \(q^{-1}=\mathbf1/v^{-1}\). For every \(k\ge0\), put
\(z^k=(q^k)^2/q^{k-1}\), all operations being componentwise.
The BDRS row and column updates cancel the old cumulative factors and
give exactly
\[
p^{k+1}=r/(Mz^k),\qquad q^{k+1}=S(z^k),\qquad
X^{k+1}=\operatorname{diag}(r/(Mz^k))M
\operatorname{diag}(S(z^k)).\tag{8}
\]
Thus \(t_k=\log(q_1^k/q_2^k)\) satisfies the scalar recurrence
just proved. Normalize \(q^k\) by its second coordinate.
Its normalized representative tends to \(q_*=(e^s,1)>0\).
The normalized \(z^k\) tends to the same \(q_*\).

The map \(S\) is continuous and homogeneous of degree one; equation
(8) therefore implies \(S(q_*)=\lambda q_*\) for some
\(\lambda>0\). The matrix
\[
Y=\operatorname{diag}(r/(Mq_*))M\operatorname{diag}(q_*)
\]
has row sums \(r\) and column sums \(c/\lambda\).
Equality of total masses forces \(\lambda=1\).
The final expression in (8) is continuous and homogeneous of degree
zero in \(z^k\), so it tends to \(Y\). This proves entrywise
matrix convergence to a scaling with the desired marginals.

If all \(k_i\) are equal, the same reconstruction applies:
\(t_k=\log(\beta k_1)\) for every \(k\ge1\), so normalized
\(z^k\) has that value for \(k\ge2\). Consequently the matrix
equals its limit from \(X^3\) onward. No inverse or positive \(\kappa\)
is used in this degenerate case.

Finally, the scaled matrix is unique. If \(Y'_{ij}=a_i b_jY_{ij}\)
has the same positive marginals, let \(B=\max_j b_j\). Equality of
row sums gives \(a_i\ge1/B\), strictly for every \(i\) if any
\(b_j<B\). For a column achieving \(B\), strictness would make
its column sum exceed that of \(Y\), a contradiction. Thus all
\(b_j=B\), all \(a_i=1/B\), and \(Y'=Y\).

## Audit and certification status

The inherited finite-sum variance identity, derivative, slope estimate,
endpoint limits, and open-interval energy argument all pass an independent
analytic check. The scalar argument is also locally reproduced in
[the inherited scalar proof](../../2x2/implicit_energy/PROOF.md), and
the general matrix reconstruction is in
[the projective-reduction proof](../../general/projective_reduction/PROOF.md).
The proof includes \(m=1\), repeated row ratios, arbitrary positive
marginals of equal total, arbitrary initialization, and matrices with
arbitrarily large finite cross-ratios.

The full universal convergence claim is now linked in the Lean theorem
`BDRS.TwoColumn.two_column_bdrs_converges`. It constructs positive diagonal
factors, proves convergence of the actual original BDRS matrix iterates,
and proves both prescribed marginal identities for every positive start.
The finite-sum derivative and sharper slope bound are checked in
TwoColumn.lean; ScalarBridge.lean constructs the inverse residual and
potential from boundedness and monotonicity, without requiring the explicit
endpoint calculations above; MatrixBridge.lean checks the original-algorithm
link and handles constant ratios separately. All semantic details and
source fingerprints are linked in the verification and audit reports.
