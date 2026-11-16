# An explicit uniform-marginal integer counterexample with N≡3 mod6

Recorded **2026-11-16 05:12 UTC**. Exact row replication of the fully
formal [optimized24 source](../../24x6/reduced_crossratio_six_cycle/REPORT.md)
gives a positive **integer N×6 input**, uniform row marginals 1/N,
uniform column marginals 1/6, the same rational original start, and an
actual matrix tail of exact least period six. Its largest cross-ratio
remains exactly **2^64**. The explicit N has **251 decimal digits** and
is **3 modulo 6**. This is an arithmetic construction, not a numerical
search or a practical small uniform-row example. There are 24 distinct
row directions, with repeated input rows.

Write the source row probabilities as r_i and take
`N=lcm_i denominator(r_i)`. Copy input row i exactly `N*r_i` times and
give each copy row marginal 1/N. Every multiplicity is a positive
integer and their sum is N. The first row factor of each copy is the
old factor divided by its multiplicity; summing over the copies gives
the old column update. The updated copy row is the old updated row
divided by its multiplicity. Induction proves this at every step, with
the same auxiliary vectors and rational original start. The six old
distinct phases remain distinct after replication. Positive row copies
preserve the exact maximum cross-ratio and its attaining pair.

The [full proof](../../../proofs/mx6/explicit_uniform_replication/PROOF.md)
and [compressed witness](witness.json) specify the entire expanded
matrix by its 24 integer input rows and integer multiplicities. The
enormous expanded array is never materialized. The existing formal
[row-direction reduction](../../../proofs/mxn/row_direction_reduction/VERIFICATION.md)
supports the general replication mechanism; the complete specialized
Lean binding to this new packet is pending.

The independent exact [checker](../../../code/mx6/explicit_uniform_replication/check.py)
ran **2026-11-16 05:11:22.699742–05:11:22.844865 UTC**. It recomputes
eight original updates, including every multiplicity in each column
sum, all six distinct actual matrix phases, uniform marginals, the
integer input, rational start, all 24 distinct directions, and all
source cross-ratios. It uses Python 3.14.8 unbounded rational/integer
arithmetic, no interval arithmetic or solver, zero solver
variables/assertions. [Exact metadata](exact_check.json) pins the
checker and frozen source hashes. No external theorem is used.

```sh
python code/mx6/explicit_uniform_replication/check.py
```

This complements the qualitatively stronger
[eventual uniform-row failure theorem](../uniform_marginal_eventual_failure/REPORT.md),
which covers every sufficiently large row count with all directions
distinct but has no effective threshold. It proves no uniform-row
failure at 18/30/42/44/48 and supplies no smallest uniform-row bound.
Divisibility of the row count by six is unnecessary even with exactly
uniform row and column marginals and an integer input.
