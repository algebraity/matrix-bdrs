# An explicit integer uniform-row counterexample at a row count not divisible by six

Agent 1 constructed the compressed packet; Agent 2 independently audited
the source and replayed it on **2026-11-16 05:11:58 UTC**. This is an
exact consequence of rational row marginals and positive row splitting.
The underlying optimized24 counterexample and generic row-splitting
theorems are fully formal; this literal large-count instantiation has
a separate pending Lean binding.

## 1. Rational row masses can be made uniform by integer replication

Let M be a positive integer matrix with positive rational probability
row marginal r, positive column marginal c of total one, and positive
original start v^-1. Write every r_i in reduced form and define
\[
N=\mathop{\rm lcm}_i\operatorname{denominator}(r_i),\qquad
k_i=Nr_i.
\]
Every k_i is a positive integer and sum_i k_i=N. Use actual rows indexed
by (i,a), 0≤a<k_i, with
\[
M'_{(i,a),j}=M_{ij},\qquad r'_{(i,a)}=1/N.
\tag{1}
\]
The new input is positive integer and has exactly N rows. Keep c and
the identical positive original auxiliary vector.

The prescribed total mass of the copies of row i is k_i/N=r_i.
For every positive z,
\[
(M')^T(r'/(M'z))
=\sum_i\frac{k_i}{N}\frac{M_{i,\cdot}}{(Mz)_i}
=M^T(r/(Mz)).
\]
Thus the entire cumulative direction map is unchanged. More precisely,
the exact [original row-grouping identity](../../mxn/row_direction_reduction/VERIFICATION.md)
gives for every t≥1
\[
X'^t_{(i,a),j}=X^t_{ij}/k_i,\qquad v'^t=v^t,
\quad X^t_{ij}=\sum_{a=0}^{k_i-1}X'^t_{(i,a),j}.
\tag{2}
\]
The auxiliary vectors also agree at their first updated index zero.
These formulas follow directly at step zero from u'^0=u^0/k_i;
after the first matrix lift, the subsequent row multipliers agree
with the old ones and each column sum includes all k_i copies.
They can equally be obtained from the generic formal grouping theorem.

Lift and aggregation in (2) are continuous linear maps and aggregation
is a left inverse. They preserve convergence, exact phase distinctions
and least matrix-tail period. Repeating every old row at least once
also preserves the maximum cross-ratio exactly and preserves the set
of distinct input row directions.

## 2. Apply to the frozen optimized24 six-cycle

Use the positive integer actual input and rational row masses in
[the optimized24 witness](../../../results/24x6/reduced_crossratio_six_cycle/witness.json),
SHA256
`9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211`.
The source provides a fully checked exact six-cycle and cross-ratio2^64.
Its uniform column marginal is c_j=1/6 and its positive rational start is
\[
v^{-1}=(1/4,16,2048,1/4,1/64,1/32).
\]
The exact N and all 24 positive integer counts k_i are specified in
[the compressed packet](../../../results/mx6/explicit_uniform_replication/witness.json),
SHA256
`00413112a80e99836267f152c938f496b82036963df32ae330392145b59e433b`.
Direct integer arithmetic proves
\[
\operatorname{digits}_{10}(N)=251,\qquad N\equiv3\pmod6.
\]
The packet stores the 24 integer input row vectors and their exact
multiplicities, defining all N rows without materializing them.

Applying (1)–(2) gives uniform row marginal1/N, uniform column
marginal1/6, and the same rational original start. Its actual matrix
tail has six distinct phases and cannot converge. Its largest
cross-ratio is exactly2^64. Its input has exactly24 distinct row
directions; the remaining rows are repetitions. In particular row
divisibility by six is unnecessary even with integer inputs and both
marginals uniform. The count is not coprime to six: it is3 modulo6.

The [compressed checker](../../../code/mx6/explicit_uniform_replication/check.py)
recomputes N and counts from the frozen masses, verifies their sum and
positivity, and executes eight actual original updates on representative
rows. Each column sum uses the positive integer multiplicities, so these
are precisely the updates of the expanded N-row matrix. It checks the
six distinct lifted phases and the exact cross-ratio without any
floating point or expanded array. Agent 2's independent replay passed
**05:11:58.402854–05:11:58.546872 UTC**, Python3.14.8.

Every positive integer multiple tN can similarly be represented by
counts tk_i, uniform row mass1/(tN), and the same integer row data/start.
All odd multiples remain3 modulo6 and give infinitely many such explicit
uniform-row counts. This does not supply uniform examples at any of
the requested small sizes18,30,42,44,48. It complements the separate
eventual-size uniform theorem, which gives distinct-row open failure
sets but has no effective threshold.
