# Multiplicative cyclic constraints for Sinkhorn gradient data

Agent 4. Stronger logarithmic-homogeneity filter investigated
2026-11-16 01:15–01:17 UTC; pure rational product formulation recorded
01:21:15 UTC. Complete analytic proof; matching Lean verification pending.

Let \(M>0\), \(r>0\), and \(R=\sum_i r_i>0\). For positive
input vectors define

\[
F(z)=\sum_i r_i\log((Mz)_i),\qquad
D(z)=M^T(r/(Mz)).
\]

For every finite list of positive inputs \(z^0,\ldots,z^{L-1}\),
with cyclic indexing,

\[
\prod_{k=0}^{L-1}\big(D(z^k)\cdot z^{k+1}\big)\ge R^L.
                                                               \tag{1}
\]

The indices can be any finite state cycle inside a longer proposed
orbit; they need not be consecutive times. Thus four input states
yield six two-state, eight three-state and six four-state simple
directed cycles, each giving a necessary product inequality.

## 1. A sharpened tangent inequality

For two positive vectors \(z,w\), put
\(t_i=(Mw)_i/(Mz)_i>0\), and
\(a=\sum_i(r_i/R)t_i=D(z)\cdot w/R>0\).
The elementary logarithm inequality
\(\log t-\log a\le(t-a)/a\) gives

\[
\begin{split}
F(w)-F(z)-R\log a
&=\sum_i r_i(\log t_i-\log a)\\
&\le \sum_i r_i(t_i-a)/a=0.
\end{split}
\]

Consequently

\[
F(w)-F(z)\le R\log\big(D(z)\cdot w/R\big).             \tag{2}
\]

This also follows by optimizing the ordinary concavity tangent
inequality at a scalar multiple of \(w\), using
\(F(\alpha w)=F(w)+R\log\alpha\). The displayed direct proof
needs neither an outside weighted-Jensen theorem nor a
BDRS-specific convergence result.

## 2. Telescope around a state cycle

Sum (2) with \(z=z^k,w=z^{k+1}\). The potential differences
telescope to zero, so

\[
0\le R\sum_k\log\big(D(z^k)\cdot z^{k+1}/R\big)
=R\log\left(\prod_kD(z^k)\cdot z^{k+1}/R^L\right).
\]

Since \(R>0\) and log is strictly increasing, the product is
at least one after normalization. This proves (1). Every factor
is positive, so clearing denominators or exponentiating preserves
the inequalities.

## 3. Eliminate the unknown matrix from proposed orbit data

Suppose positive column directions \(q^0,\ldots,q^{p-1}\) and a
positive column marginal \(c\), of total \(R\), form a proposed
projective BDRS cycle. Set

\[
z^k=(q^k)^2/q^{k-1},\qquad
S(z^k)=\lambda_kq^{k+1},\quad S(z)=c/D(z),\quad\lambda_k>0.
\]

The exact Euler identity is
\(D(z)\cdot z=\sum_i r_i=R\). Hence

\[
\lambda_k=\frac1R\sum_j\frac{c_jz^k_j}{q^{k+1}_j},
\qquad
d^k_j:=D(z^k)_j=\frac{c_j}{\lambda_kq^{k+1}_j}.          \tag{3}
\]

Both \(\lambda_k\) and \(d^k\) are determined by the listed
directions and column marginal. Every directed cycle of indices
must therefore satisfy

\[
\prod_{a=0}^{L-1}\big(d^{i_a}\cdot z^{i_{a+1}}\big)
\ge R^L,\qquad i_L=i_0.                                \tag{4}
\]

No matrix entries or row marginal remain in this condition. If the
listed data are rational, a violation is a pure rational no-orbit
certificate for every positive matrix with any number of rows and
every positive row marginal of total \(R\). No logarithmic numerical
approximation is needed for such a certificate.

These are necessary conditions only. Passing all of them does not
construct a positive matrix, prove a cycle, or prove convergence.
An UNSAT search over a parameter region requires its own matching
proof/certificate before a regional exclusion is asserted.

## 4. Gauge invariance

Rescaling each direction \(q^k\) by a positive scalar changes
\(z^k\) by a scalar \(a_k\), and changes its inferred gradient
\(d^k\) by \(a_k^{-1}\). Every factor in a state cycle is
therefore multiplied by \(a_{i_{a+1}}/a_{i_a}\); the factors
telescope to one. Thus (4) tests projective directions, independently
of the chosen positive representatives.

[A three-column infinite-family exclusion and exact 48/49 example](../../3columns/rectangular_four_state_exclusion/PROOF.md)
illustrate the condition. The finite scratch scan motivating it is
guidance rather than a universal period-four result.
