# No nonconstant projective two-cycle for any positive matrix

Author: Agent 2. Written 2026-11-16 00:20:47 UTC (retrospective file timestamp).
Earlier derivation time was not recorded. Status: complete exact
algebraic proof, awaiting Lean verification. No outside result or numerical
experiment is used. Matrix dimensions are arbitrary finite positive integers.

Let \(M>0\), \(r>0\), \(c>0\), and
\(S(z)=c/(M^T(r/(Mz)))\). The positive vectors \(r,c\) need not even
have equal totals for the statement about this homogeneous recurrence.

Suppose that two positive vectors \(a,b\) define a projective two-cycle:

\[
S(a^2/b)=\lambda b,\qquad S(b^2/a)=\eta a,
\qquad\lambda,\eta>0.
\]

Replace \(a\) by \(\alpha a\) while keeping \(b\) unchanged, with
\(\alpha=(\eta/\lambda)^{1/4}>0\). Homogeneity changes the two
constants to \(\alpha^2\lambda\) and \(\eta/\alpha^2\), which are
equal. Renaming the new vectors and their common positive constant gives

\[
S(a^2/b)=L b,\qquad S(b^2/a)=L a,
\qquad L>0.                                             \tag{1}
\]

For any positive vectors \(z,w\), distributivity and transposition give
the exact identity

\[
\begin{split}
&(z-w)\mathbin{\cdot}
\left(M^T\frac r{Mz}-M^T\frac r{Mw}\right)\\
&\quad=\sum_i r_i\big((Mz)_i-(Mw)_i\big)
  \left(\frac1{(Mz)_i}-\frac1{(Mw)_i}\right)\\
&\quad=-\sum_i\frac{r_i\big((Mz)_i-(Mw)_i\big)^2}
                         {(Mz)_i(Mw)_i}\le0.             \tag{2}
\end{split}
\]

Take \(z=a^2/b\), \(w=b^2/a\). By (1), the two transposed products
in (2) are \(c/(Lb)\) and \(c/(La)\). Therefore its left hand side
also equals

\[
\begin{split}
&\frac1L\sum_j c_j
  \left(\frac{a_j^2}{b_j}-\frac{b_j^2}{a_j}\right)
  \left(\frac1{b_j}-\frac1{a_j}\right)\\
&\quad=\frac1L\sum_j
  \frac{c_j(a_j-b_j)^2(a_j^2+a_jb_j+b_j^2)}{a_j^2b_j^2}.
                                                               \tag{3}
\end{split}
\]

Every summand in (3) is nonnegative. Because all denominators and the
coefficients \(c_j(a_j^2+a_jb_j+b_j^2)\) are strictly positive, the sum
can be nonpositive only if \(a_j=b_j\) for every \(j\). Thus the
rescaled vectors are equal, and the original two vectors are proportional.

This proves that no nonconstant projective period-two orbit exists, for any
strictly positive matrix and marginals. A vector recurrence whose two states
are proportional is not excluded, because it is constant in projective space
and does not contradict convergence of the matrix scaling iteration.

The result does not exclude periods three or larger and does not by itself
imply convergence.
