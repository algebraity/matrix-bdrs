# No nonconstant projective three-cycle for any positive matrix

Author: Agent 2. Written 2026-11-16 00:24:25 UTC (retrospective file timestamp).
Earlier derivation time was not recorded. Status: complete mathematical
proof, awaiting Lean verification. All statements are exact; no numerical
experiment or outside BDRS theorem is used.

Let \(M>0\), \(r>0\), \(c>0\), and
\(S(z)=c/(M^T(r/(Mz)))\). Put \(R=\sum_i r_i\).

Suppose \(a,b,d>0\) form a projective period-three orbit. Thus for positive
constants \(\lambda,\eta,\theta\),

\[
S(a^2/d)=\lambda b,\qquad
S(b^2/a)=\eta d,\qquad
S(d^2/b)=\theta a.
\]

Rescaling the three state vectors by
\(\lambda^{-1/3},\eta^{-1/3},\theta^{-1/3}\), respectively,
makes the three new proportionality constants equal to
\(L=(\lambda\eta\theta)^{1/3}>0\). Indeed each new constant equals
its state's scaling cubed, times its old constant, divided by the product
of all three state scalings. Rename the rescaled vectors. With

\[
z_0=a^2/d,\quad z_1=b^2/a,\quad z_2=d^2/b,
\]

we now have

\[
D_0:=M^T(r/(Mz_0))=c/(Lb),\quad
D_1=c/(Ld),\quad D_2=c/(La).                             \tag{1}
\]

Define the differentiable concave function on the positive orthant

\[
F(z)=\sum_i r_i\log((Mz)_i).
\]

Its gradient is \(D(z)=M^T(r/(Mz))\). Concavity follows directly
from the scalar inequality \(\log v-\log u\le(v-u)/u\) for
\(u,v>0\), and implies

\[
0=\sum_{k=0}^2(F(z_{k+1})-F(z_k))
\le\sum_{k=0}^2D_k\mathbin{\cdot}(z_{k+1}-z_k),          \tag{2}
\]

where indices are modulo three. Also
\(D_k\cdot z_k=\sum_i r_i=R\) exactly. Substituting (1) into (2)
and multiplying by \(L>0\) gives

\[
\sum_j c_j\left(\frac{b_j}{a_j}+\frac{d_j}{b_j}
                         +\frac{a_j}{d_j}\right)
\ge3LR
=\sum_j c_j\frac{a_j^3+b_j^3+d_j^3}{a_jb_jd_j}.          \tag{3}
\]

For any positive scalar triple \((a,b,d)\), the exact polynomial identity

\[
\begin{split}
3\big(a^3+b^3+d^3-a^2b-b^2d-d^2a\big)
&=(a-b)^2(2a+b)\\
&\quad+(b-d)^2(2b+d)+(d-a)^2(2d+a)
\end{split}
\]

shows that

\[
\frac{a^3+b^3+d^3}{abd}
\ge\frac ba+\frac db+\frac ad,
\]

with equality if and only if \(a=b=d\). Applying this coordinatewise
to (3), all the nonnegative differences must vanish because \(c_j>0\).
Thus \(a_j=b_j=d_j\) for every \(j\), and the original state vectors
are proportional. The orbit is constant in projective space.

Consequently there is no nonconstant projective orbit of period three for
any strictly positive matrix, in any finite dimensions. This does not
exclude larger periods and does not imply convergence on its own.
