# A positive-baseline version preserves finite phase equations

Agent 2. Full analytic corollary recorded **2026-11-16 05:59 UTC**.
This uses the explicit terminating split from [PROOF.md](PROOF.md).
Independent audit and specialized Lean coverage are pending.

Let p positive inputs in n columns have denominator-matrix rank r.
For every finite collection of strictly positive row seeds, there
is a finite collection of strictly positive replacement seeds of
the form
\[
 \mathbf1+v,\qquad v\ge0,\quad |\operatorname{supp}v|\le r,
\tag{1}
\]
and positive masses that preserve every prescribed phase gradient.
When n>r, each seed has at least n-r equal minimum entries. The
construction may increase the row count; it proves no smaller
counterexample or row-class bound.

## 1. Split only the amount above a positive floor

For one seed s>0 choose delta>0 with delta<min_j s_j and set
u=s-delta*ones>0. Apply the finite kernel-direction splitting
algorithm to u. Its proof supplies nonzero nonnegative leaves u_a
and positive weights theta_a with
\[
 |\operatorname{supp}u_a|\le r,\quad \sum_a\theta_a=1,\quad
 u=\sum_a\theta_a u_a,\quad
 L_k(u_a)=L_k(u)\quad\text{for every }a,k.
\tag{2}
\]
The last two identities follow at every split and are retained by
the finite induction; there are at most2^(n-r) leaves.

Put s_a=delta*ones+u_a. Every coordinate is strictly positive, and
\[
 s=\sum_a\theta_a s_a,\qquad
 L_k(s_a)=\delta L_k(\mathbf1)+L_k(u)=L_k(s)>0.
\tag{3}
\]
Thus the new seeds have the same phase denominators as s and their
response average is exactly A(s), with the same weights at all
phases. The proof does not replace the whole s by a zero-entry row.

For a finite seed collection, choose one common positive delta
below its minimum coordinate. Then every replacement has this same
baseline. Rational original seeds and phase inputs admit rational
delta, leaves and weights by the rational splitting construction.

## 2. The actual finite-phase gradients are preserved

Let original row i have seed s_i and positive mass r_i. Replace it
by seeds s_ia from (3), with masses r_i theta_ia. The new masses
are positive and their total remains sum_i r_i. At every input z^k,
\[
 \sum_a r_i\theta_{ia}\frac{s_{ia,j}}{L_k(s_{ia})}
 =\frac{r_i}{L_k(s_i)}\sum_a\theta_{ia}s_{ia,j}
 =r_i\frac{s_{i,j}}{L_k(s_i)}.
\tag{4}
\]
Summing i proves equality of the actual gradient
K^T(r/(Kz^k)), not merely its normalized posterior. Therefore the
Sinkhorn outputs, column marginal and all phase gauges are exactly
preserved at all prescribed inputs.

Finally divide each new seed by delta. Positive row scaling cancels
between numerator and denominator in (4), so every gradient remains
the same. The normalized seeds have the form (1). If n>r, at least
n-r entries are exactly1 and the rest are at least1. If n=r there
is no nontrivial equal-minimum guarantee, as expected.

The row count is at most the original count times2^(n-r), before
any duplicate/proportional merging. This is an upper bound on
replacement size, rather than a minimum-size statement.

## 3. Scope for search restrictions

Over unrestricted positive row counts, any realizable prescribed
finite-phase data have a realization by the positive seed class
(1). A numerical pool restricted to that structural class still
samples only finitely many choices of supports and entry values;
an unsuccessful finite pool is not a general infeasibility result.

The result does not say the new input matrix or its original
initialization is unchanged. It preserves the stated finite phase
equations. An original-start conclusion for a periodic construction
still uses its usual actual-input/initialization bridge and a check
of phase distinction.

Using r=p gives a rank-free sufficient class. Four phases and six
columns allow at least two equal minimum entries in each replacement
row; four phases and five columns force only one, which is automatic
for any finite positive seed after normalization. A generic six-phase
six-column input need not admit a smaller r, so no nontrivial
baseline-pattern restriction follows there. This difference supplies
a search-structure observation, not a proof of minimum failing
dimensions or periods.
