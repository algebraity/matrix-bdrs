# A fixed exact six-cycle lifts to every row count at least 24

Agent 2. Written after the user's row-count/six-column steer,
**2026-11-16 02:59 UTC**. Exact analytic application of the
fully formal [row-coalescence theorem](../../mxn/row_direction_reduction/VERIFICATION.md).
The explicit all-m family and requested concrete aliases are fully
Lean-certified, with a canonical replay and independent semantic
audit; see [VERIFICATION.md](VERIFICATION.md). This is a lift
of that witness, not a new smaller
construction or a claim of attracting failure.

## 1. Freeze the original exact 24-by-6 instance

Let \((M_0,r_0,c_0,v_0)\) be the exact positive instance in
[the original 24-by-6 proof](../../24x6/rotating_six_cycle/PROOF.md)
and its [rational witness](../../../results/24x6/rotating_six_cycle/witness.json).
The witness SHA256 is
`22d639197b45ac2eb0febae0856dad40719c92b8333b004ef823a1d84011bd12`.
Its columns have masses \(c_{0j}=1/6\), its row masses sum to one,
and its original auxiliary start is
\[
v_0=(1/4,16,2048,1/4,1/64,1/32).
\]
The positive rational row masses are exactly the witness array
`r`; equivalently each row in block \(\ell\) has mass
\(w_\ell/d_\ell\), where
\((d_\ell)=(3,6,2,6,6,1)\) and the positive rational block
weights `w` are fixed in that file. This freezes the marginals;
they are not new free search parameters.

The actual original BDRS matrix iterates \(X_0^k\), \(k\ge1\),
form six distinct phases with \(X_0^{k+6}=X_0^k\), and do not
converge. The largest cross-ratio is \(2^{68}\).
Those claims are supplied by the existing exact witness, original
algorithm proof, and complete Lean cycle binding.

## 2. The explicit m-row family

Fix any integer \(m\ge24\), use zero-based row indices, and put
\(h=m-23\ge1\). Define the surjection to the original rows by
\[
g(i)=\begin{cases}i,&0\le i<24,\\0,&24\le i<m.\end{cases}
\]
Thus the fiber of row zero has \(h\) members, and every other
fiber has one. Define
\[
(M_m)_{ij}=(M_0)_{g(i),j},\qquad c_m=c_0,\qquad v_m=v_0,
\]
\[
(r_m)_i=\begin{cases}
(r_0)_0/h,&g(i)=0,\\
(r_0)_{g(i)},&g(i)\ne0.
\end{cases}
\tag{1}
\]
Every datum is explicitly rational and strictly positive. Summing
over each fiber of \(g\) gives exactly \((r_0)_\ell\), so
\(\sum_ir_{mi}=1=\sum_jc_{mj}\).

For every positive input \(z\),
\[
\sum_i\frac{(M_m)_{ij}(r_m)_i}{(M_mz)_i}
=\sum_{\ell=0}^{23}
\frac{(M_0)_{\ell j}(r_0)_\ell}{(M_0z)_\ell}.
\tag{2}
\]
This is just summation over the fibers, and all denominators are
positive. Thus the two actual cumulative-column Sinkhorn maps
are identical at every positive input. Their initial cumulative
pair is also identical, since \(v_m=v_0\).

The full original-iterate identity from row coalescence therefore
gives, for every \(k\ge1\),
\[
(X_m^k)_{ij}=\frac{(r_m)_i}{(r_0)_{g(i)}}
(X_0^k)_{g(i),j}.
\tag{3}
\]
Conversely summing (3) in a fiber recovers each entry of \(X_0^k\).
Hence two phases of the expanded matrix sequence agree if and only
if the corresponding base phases agree. The expanded sequence has
six distinct phases and exact least period six after its first
step. It cannot converge: a hypothetical limit, aggregated over
the finite fibers, would give a limit of the base sequence.
No assertion is made that the original input matrix at time zero
already has the row-mass splitting proportions in (3).

## 3. What the lift preserves

For any expanded pair of rows and pair of columns, its cross-ratio
is exactly the corresponding base cross-ratio. Conversely every
base row pair is represented because \(g\) is surjective. Thus
\[
\operatorname{CR}_{\max}(M_m)
=\operatorname{CR}_{\max}(M_0)=2^{68}.
\]
The column directions and ordinary rank are also unchanged by
row duplication: restriction to the first 24 rows is a left inverse
of the duplication map.

The number of distinct proportional row classes remains exactly
24. To see this directly for the frozen base, the exponent rows
are shifts of the six seeds in the witness. The invariant
\(\max_j\log_2 K_{ij}-\min_j\log_2 K_{ij}\) takes six
different values by block: \(7,29,6,34,32,0\).
Thus no two rows from different blocks are proportional.
Within each block, every cyclic shift has the same exponent mean,
so proportionality would force the shifts to be exactly equal.
Each seed has its stated least period: the nonconstant period-two
and period-three seeds are immediate, and each length-six seed
has a unique maximum, forcing all six shifts distinct.
The final common positive column factor forming \(M_0\) from
\(K\) preserves every row-proportionality relation.
The lift copies these 24 directions and adds no new row class.

In particular \(m=30,42,44,48\) give certified failures with
\(h=7,19,21,25\), respectively. These are exact examples at the
requested sizes, but they contain the same 24 distinct row
directions and do not improve the smallest known failing row count.
The value 44 demonstrates that divisibility of the row count by six
is unnecessary when positive row marginals may be split.

The same construction with arbitrary positive fractions summing to
one can replace the equal split of row zero. The present exact
family and formal application use (1). This row lift does not produce
18 rows; the separate [real-seed construction](../../18x6/seed_parameter_six_cycle/PROOF.md)
now supplies that smaller example at its own verification level.

The final Lean family theorem includes positivity, unit marginal
totals, the same valid original start, actual matrix nonconvergence,
period six, and six distinct phases. The cross-ratio and count of
24 proportional-row classes are exact analytic/checker facts,
separately replayed at 03:11:50 UTC.
