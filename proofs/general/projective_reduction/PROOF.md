# Exact projective reduction, convergence, and periodic realization

Author: Agent 2. Written 2026-11-16 00:19:03 UTC (retrospective file timestamp).
Status: complete mathematical
proof, awaiting Lean verification. Exact algebra and real limits only; no
solver or numerical precision is involved. Matrix dimensions are arbitrary
finite positive integers.

Let \(M\) be a strictly positive \(m\) by \(n\) matrix and let \(r,c\)
be strictly positive vectors with the same total mass \(R>0\). All vector
products and quotients below are componentwise. Define

\[
S(z)=c/(M^T(r/(Mz)))\quad(z>0).
\]

This map is continuous, positive, and homogeneous of degree one.

## Algebraic reduction and R3

Allow the input matrix to be \(X^0=D_L M\operatorname{diag}(d)\), where
\(D_L>0\) is diagonal and \(d>0\). Initially put \(q^0=d\), and let
\(p^0\) be the diagonal of \(D_L\). At every iteration define cumulative
factors by

\[
p^{k+1}=p^k u^k,\quad q^{k+1}=q^k v^k,
\quad X^k=\operatorname{diag}(p^k)M\operatorname{diag}(q^k).
\]

At \(k=0\), write \(z^0=d v^{-1}\). At every \(k\ge1\),

\[
z^k=q^k v^{k-1}=(q^k)^2/q^{k-1}.
\]

The row update immediately cancels the old cumulative row factor:

\[
p^{k+1}=r/(M z^k).
\]

The column update then gives, by cancelling \(q^k\),

\[
q^{k+1}=S(z^k),\qquad
X^{k+1}=T(z^k):=
\operatorname{diag}(r/(Mz^k))M\operatorname{diag}(S(z^k)). \tag{1}
\]

Every column sum of \(T(z)\) is exactly \(c\). Also \(T\) is continuous
and homogeneous of degree zero, so depends only on the projective class of
\(z\). Formula (1) proves the asserted second-order recurrence, including
the exact first step \(q^1=S(d v^{-1})\).

To realize an arbitrary state \((q^0,q^1)=(d,w)\) with \(w\) in the
range of \(S\), choose \(z>0\) with \(S(z)=w\), and initialize
\(v^{-1}=z/d\) on \(M\operatorname{diag}(d)\). The displayed first
step gives exactly \(q^1=w\); all later steps agree by the recurrence.
Every point on a periodic orbit is an image under \(S\), so every
periodic orbit is realizable. This proves R3, without a numerical
reachability check.

## R1: projective convergence implies convergence of matrices

Here projective convergence means convergence to a strictly positive
projective class. Equivalently, normalize by the final coordinate:
\(\widehat q^k=q^k/q_n^k\), and assume
\(\widehat q^k\to q_*>0\), with \((q_*)_n=1\).

For \(k\ge1\), normalization of \(z^k\) gives exactly

\[
\widehat z^k=(\widehat q^k)^2/\widehat q^{k-1}\longrightarrow q_*.
\]

By homogeneity and continuity, normalization of \(q^{k+1}=S(z^k)\)
and passage to the limit imply \(S(q_*)=\lambda q_*\) for some
\(\lambda>0\). Consider

\[
Y=\operatorname{diag}(r/(M q_*))M\operatorname{diag}(q_*).
\]

Its row sums are \(r\), and its column sums are \(c/\lambda\).
Equality of the two total masses gives \(R=R/\lambda\), hence
\(\lambda=1\). Formula (1) now gives

\[
X^{k+1}=T(\widehat z^k)\longrightarrow T(q_*)=Y.
\]

This is entrywise convergence to a positive diagonal scaling of \(M\)
with row sums \(r\) and column sums \(c\).

### Uniqueness of the scaled matrix

Suppose \(Y\) and \(Y'\) are two positive diagonal scalings of \(M\)
with these same marginals. Write \(Y'_{ij}=k_i h_jY_{ij}\) with
\(k_i,h_j>0\), and let \(H=\max_j h_j\). Row sums give
\(k_i=r_i/(\sum_j h_jY_{ij})\ge1/H\) for every \(i\).
If any \(h_j<H\), strict positivity of every \(Y_{ij}\) makes
every inequality strict. For a column attaining \(H\), this would give
\(c_j=\sum_i k_i H Y_{ij}>\sum_iY_{ij}=c_j\), a contradiction.
Thus all \(h_j=H\), and the row equations force \(k_i=1/H\), so
\(Y'=Y\).

## R2: a nonconstant projective periodic orbit prevents matrix convergence

First note the uniqueness of column scaling up to a scalar: if

\[
\operatorname{diag}(p)M\operatorname{diag}(q)
=\operatorname{diag}(p')M\operatorname{diag}(q')
\]

with all entries positive, then cancellation of \(M_{ij}\) gives
\(q'_j/q_j=p_i/p'_i\) for every \(i,j\), so \(q'\) is
proportional to \(q\).

Now let \([q^k]\) be a periodic orbit in the positive projective cone,
with two distinct classes in a period. By (1), \(X^{k+1}\) depends
only on the pair \(([q^{k-1}],[q^k])\), so its tail is periodic.
If all matrices in this periodic tail were equal, the preceding uniqueness
argument applied to their cumulative factors would force all corresponding
\([q^{k+1}]\) equal. That contradicts nonconstancy. Hence the matrix
tail contains two distinct matrices and does not converge. Combined with
R3, every nonconstant projective periodic orbit is a genuine BDRS
counterexample on a positive input diagonally equivalent to \(M\).

The word "nonconstant" must refer to projective classes. A vector orbit
whose only variation is multiplication by positive scalars is not a
counterexample.
