# A finite periodic orbit needs at most p(n−1)+1 positive rows

Agent 4. Derivation recorded 2026-11-16 01:01:39 UTC; independent
analytic audit by Agent 2 received 2026-11-16 01:01–01:02 UTC.
Status: complete mathematical proof, awaiting Lean verification.
No outside convex-geometry theorem is used; the elimination is proved below.

## 1. Finite interpolation theorem

Let \(M\) be a strictly positive \(m\times n\) matrix, with positive
row weights \(r_i\). Fix \(p\ge1\) positive column vectors
\(z^0,\ldots,z^{p-1}\in\mathbb R^n_{>0}\). Then there is a subset
\(I\subseteq\{1,\ldots,m\}\), with

\[
1\le |I|\le\min\{m,p(n-1)+1\},                         \tag{1}
\]

and positive new row weights \(\widehat r_i\), \(i\in I\), such that

\[
\sum_{i\in I}\widehat r_i\frac{M_{ij}}{(Mz^k)_i}
=\sum_{i=1}^m r_i\frac{M_{ij}}{(Mz^k)_i}
\quad(0\le k<p,\ 1\le j\le n),                        \tag{2}
\]

and \(\sum_{i\in I}\widehat r_i=\sum_i r_i\). The new matrix
\(\widehat M\) consists of retained rows of \(M\), with their original
entries. In particular it remains strictly positive.

Define the stacked response of each row by

\[
G_i(k,j)=\frac{M_{ij}}{\sum_{h=1}^nM_{ih}z^k_h}
\in\mathbb R^{p n}.
\]

All denominators are positive. For each time block define the linear
functional \(L_k(G)=\sum_j z^k_jG(k,j)\). Every response satisfies
\(L_k(G_i)=1\). Thus all responses lie in the vector subspace

\[
W=\bigcap_{k=1}^{p-1}\ker(L_k-L_0).
\]

The \(p-1\) displayed functionals are linearly independent: if
\(\sum_{k=1}^{p-1}\beta_k(L_k-L_0)=0\), restrict this identity to
vectors supported in block \(k\); it gives \(\beta_kL_k=0\), hence
\(\beta_k=0\), since \(z^k\) is positive. Consequently

\[
\dim W=pn-(p-1)=p(n-1)+1.                              \tag{3}
\]

If more than \(\dim W\) active rows have positive weights, their
responses are linearly dependent. Choose nonzero real coefficients
\(\alpha_i\) on active rows such that \(\sum_i\alpha_iG_i=0\).
Applying \(L_0\) shows \(\sum_i\alpha_i=0\). Therefore both signs
occur. Let

\[
t=\min_{\alpha_i>0}\frac{r_i}{\alpha_i}>0,\qquad
r'_i=r_i-t\alpha_i.
\]

For positive \(\alpha_i\), minimality makes \(r'_i\ge0\), with
equality for at least one index attaining the minimum. For nonpositive
\(\alpha_i\), \(r'_i\ge r_i>0\). Moreover

\[
\sum_i r'_iG_i=\sum_i r_iG_i,
\qquad \sum_i r'_i=\sum_i r_i.
\]

Drop all zero-weight rows and repeat if needed. Each step removes at
least one row; total positive mass stays positive, so at least one row
remains. After finitely many steps, (1) holds and the preserved response
identity is exactly (2).

If \(M,z^k,r\) are rational, Gaussian elimination finds rational
dependences and every update above is rational. Thus this construction
has an exact rational implementation and preserves rational data.

## 2. Preservation of a projective periodic BDRS orbit

For any fixed positive column marginal \(c\), define

\[
S_{M,r,c}(z)=c/\big(M^T(r/(Mz))\big).
\]

Equation (2) proves

\[
S_{\widehat M,\widehat r,c}(z^k)=S_{M,r,c}(z^k)
\quad\text{for every listed input }z^k.                 \tag{4}
\]

Suppose positive vectors \(q^0,\ldots,q^{p-1}\) represent a
nonconstant projective orbit, with indices modulo \(p\), and

\[
z^k=(q^k)^2/q^{k-1},\qquad
S_{M,r,c}(z^k)=\lambda_k q^{k+1},\qquad\lambda_k>0.      \tag{5}
\]

Compression preserves every equality (5) with exactly the same
\(q^k,c,\lambda_k\). It also preserves the total mass of \(r\), so
equal marginal totals remain equal.

For completeness, the resulting projective cycle is reachable in the
original matrix algorithm, without using an unproved reachability lemma.
Use input

\[
X^0=\widehat M\operatorname{diag}(q^0),\qquad
v^{-1}=q^0/q^{p-1}.
\]

For \(k\ge0\) put

\[
Y_k=\lambda_k\operatorname{diag}
\big(\widehat r/(\widehat Mz^k)\big)
\widehat M\operatorname{diag}(q^{k+1}),
\qquad \gamma_{k+1}=\prod_{h=0}^k\lambda_h,
\]

where the orbit data repeat periodically and \(\gamma_0=1\).
Then direct induction in the original row and column updates gives

\[
X^{k+1}=Y_k,\qquad v^k=\gamma_{k+1}q^{k+1}/q^k.         \tag{6}
\]

At \(k=0\), \(X^0v^{-1}=\widehat Mz^0\), so
\(u^0=\widehat r/(\widehat Mz^0)\). By (4)–(5),
\(v^0=\lambda_0q^1/q^0\), proving (6). For the induction step,
substitute \(X^k=Y_{k-1}\) and
\(v^{k-1}=\gamma_kq^k/q^{k-1}\). Componentwise cancellation yields

\[
u^k=\frac{\widehat Mz^{k-1}}
{\lambda_{k-1}\gamma_k\widehat Mz^k},\qquad
(X^k)^Tu^k
=\gamma_k^{-1}\operatorname{diag}(q^k)
\widehat M^T\big(\widehat r/(\widehat Mz^k)\big)
=\frac{c\,q^k}{\gamma_k\lambda_kq^{k+1}}.
\]

Hence \(v^k=\gamma_k\lambda_kq^{k+1}/q^k\), and the matrix update
is precisely \(Y_k\). This proves (6).

The matrices \(Y_k\) repeat with period \(p\). If \(Y_k=Y_l\),
choose any retained row and cancel its positive matrix entries; the
equality forces \(q^{k+1}\) and \(q^{l+1}\) to be proportional.
Since the proposed orbit has at least two different directions, at
least two phase matrices differ. Their constant subsequences prove
nonconvergence of the actual BDRS sequence.

## 3. Consequences and boundaries

* Every nonconstant period-\(p\) orbit on \(n\) columns has a positive
  witness with at most \(p(n-1)+1\) rows.
* A hypothetical period-four, three-column witness can therefore be
  sought among at most nine rows. This does not rule out a witness
  with fewer rows or any nonperiodic failure.
* The established six-cycle on 36×6 data can be compressed to at most
  31×6. A concrete smaller witness still needs exact construction,
  positivity checks, phase replay, and the required orbit certificate.
  This theorem alone is not a certified 31×6 SAT report.
* Compression preserves the values of the Sinkhorn map at the specified
  finite inputs, not its Jacobians. It makes no claim about cycle
  stability, feasible scaling directions, or matrix perturbations.
* The theorem concerns arbitrary positive real data; rational witnesses
  admit a rational compression. It does not require rotating symmetry,
  and compression can destroy the original matrix's symmetry.

This is an independent finite-dimensional linear-algebra derivation.
The classical conic support-reduction principle is not imported as an
external premise. No numerical arithmetic, solver, or interval result
is needed for the theorem.

## 4. Rank-sensitive sharpening

Recorded 2026-11-16 01:08:35 UTC. If the ordinary real rank of \(M\)
is \(t\), the bound can be improved to \(p(t-1)+1\). Let \(V\)
be the row span of \(M\), of dimension \(t\). Each time block
\(G_i(k,\cdot)\) is a positive scalar multiple of row \(i\), so
the stacked response vectors lie in \(V^p\), of dimension \(pt\).
The functionals \(L_k\) restricted to their respective copies of
\(V\) are nonzero, because every original positive row has positive
dot product with the positive vector \(z^k\). The same blockwise
argument proves independence of the \(p-1\) restrictions
\(L_k-L_0\). Their common kernel therefore has dimension
\(pt-p+1\). Apply the identical weight elimination there.

This rank bound does not by itself prove convergence for rank two:
it says a period-\(p\), rank-two failure, if one exists, has a witness
with at most \(p+1\) rows, using retained rows of the same matrix.
It does not preserve the row rank exactly; the compressed rank can
decrease further.
