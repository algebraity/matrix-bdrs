# Convergence with at most two proportional column classes

Agent 2. Derivation started **2026-11-16 00:59:25 UTC**;
written result recorded in the matching results report.
Status: fully Lean-certified all-start convergence; top theorem
compiled 2026-11-16 02:08:04 UTC. Agent 2's semantic source audit
and Agent 1's independent full-source-chain replay passed. See
[VERIFICATION.md](../../../lean/mxn/two_column_directions/VERIFICATION.md).
No literature-priority claim is made.

## Statement

Let \(M>0\) be an \(m\times n\) matrix with positive equal-total
marginals \(r,c\). Suppose its columns have at most two distinct
directions: there are a partition \(J_1,\ldots,J_g\) of all column
indices, where \(g\in\{1,2\}\), a positive \(m\times g\) matrix
\(N\), and positive numbers \(a_j\) such that
\[
M_{ij}=a_jN_{i,h}\quad(j\in J_h).
\]
Then BDRS converges for every positive initial multiplier, without
any cross-ratio bound. The limit matrix is obtained by scaling \(N\)
to row marginals \(r\) and grouped column marginals
\(C_h=\sum_{j\in J_h}c_j\), and splitting its \(h\)-th column
among the original columns in proportions \(c_j/C_h\).

The hypothesis is stronger than ordinary rank at most two. A positive
rank-two matrix may have arbitrarily many column directions, and is
not covered merely by its rank.

## The exact reduced Sinkhorn map

For a positive column vector \(z\) define its grouped vector
\[
Z_h=\sum_{j\in J_h}a_jz_j.
\]
Then \((Mz)_i=\sum_hN_{ih}Z_h=(NZ)_i\). Write
\[
D_h(Z)=\sum_i\frac{N_{ih}r_i}{(NZ)_i},\qquad
S_N(Z)_h=C_h/D_h(Z).
\]
The original Sinkhorn map obeys
\[
S_M(z)_j=\frac{c_j}{a_jD_h(Z)}\quad(j\in J_h),\qquad
\sum_{j\in J_h}a_jS_M(z)_j=S_N(Z)_h.\tag{1}
\]
Thus every image under \(S_M\) has the prescribed within-group
proportions.

## The second-order recurrence after the first two states

Use the cumulative factors from
[the general reduction](../../general/projective_reduction/PROOF.md),
so \(q^{k+1}=S_M(z^k)\) and
\(z^k=(q^k)^2/q^{k-1}\). Define
\[
Q_h^k=\sum_{j\in J_h}a_jq_j^k.
\]
For every \(k\ge1\), equation (1) gives exactly
\[
q_j^k=\frac{c_j}{a_jC_h}Q_h^k\quad(j\in J_h).\tag{2}
\]
The arbitrary initial \(q^0\) need not satisfy (2). For \(k\ge2\),
both \(q^k,q^{k-1}\) do, so grouping the extrapolated state yields
\[
\begin{aligned}
Z_h^k&=\sum_{j\in J_h}a_j\frac{(q_j^k)^2}{q_j^{k-1}}\\
&=\sum_{j\in J_h}\frac{c_j}{C_h}
\frac{(Q_h^k)^2}{Q_h^{k-1}}
=\frac{(Q_h^k)^2}{Q_h^{k-1}}.
\end{aligned}\tag{3}
\]
Combining (1) and (3),
\[
Q^{k+1}=S_N\big((Q^k)^2/Q^{k-1}\big)\qquad(k\ge2).\tag{4}
\]
Its pair \((Q^1,Q^2)\) is strictly positive. If \(g=2\),
the all-initial-pairs form of
[the two-column theorem](../../mx2/implicit_energy_extension/PROOF.md)
therefore proves convergence of \([Q^k]\) to a positive fixed
direction of \(S_N\). If \(g=1\), projective space is a singleton
and convergence of directions is immediate.

The delayed index in (4) is necessary. Aggregation generally does not
commute with componentwise extrapolation for the unconstrained
initial pair; the within-group proportions first have to be imposed
by one Sinkhorn image.

## Reconstruction of the original matrices

Let \(X^k=\operatorname{diag}(p^k)M\operatorname{diag}(q^k)\).
By (2), for \(k\ge1\) and \(j\in J_h\),
\[
X_{ij}^k=\frac{c_j}{C_h}Y_{ih}^k,\qquad
Y_{ih}^k=p_i^kN_{ih}Q_h^k
=\sum_{j\in J_h}X_{ij}^k.\tag{5}
\]
For \(k\ge2\), the row update and (3) give
\[
p^{k+1}=r/(NZ^k),\qquad
Y^{k+1}=\operatorname{diag}(r/(NZ^k))N
\operatorname{diag}(S_N(Z^k)).\tag{6}
\]
The projective convergence of \(Q^k\) implies that \(Z^k\)
converges in direction to the same positive fixed direction.
Continuity, homogeneity, and equality of marginal totals in (6)
therefore imply that \(Y^k\) converges to the unique scaling
\(Y_*\) of \(N\) with marginals \(r,C\), by exactly the
reconstruction argument in the two-column proof.
Equation (5) now gives
\[
X_{ij}^k\longrightarrow\frac{c_j}{C_h}(Y_*)_{ih}
\quad(j\in J_h).
\]
Its row sums are \(r\), and each original column has sum \(c_j\).
It is a positive diagonal scaling of \(M\); uniqueness follows
from the positive-scaling uniqueness proof in the general reduction.
This proves the statement for every allowed matrix and initialization.

## Scope and formal coverage

This supplies a convergence condition for arbitrary dimensions,
including some three-column matrices with unbounded cross-ratios.
It does not settle every \(m\times3\) matrix, every two-row matrix,
or every rank-two matrix. Those conclusions would require additional
arguments.

The exact grouping identities, delayed recurrence, rank-one case,
and original-iterate reconstruction are now formalized. The top
`BDRS.GroupedColumns.convergence_of_at_most_two_column_directions`
returns positive limiting diagonal factors, convergence of every
actual original positive-start matrix sequence, and both prescribed
marginals. The explicit grouped-column splitting formula and the
stronger arbitrary-initial-pairs version stated in the analytic
argument are not separate conclusions of that final top theorem.
