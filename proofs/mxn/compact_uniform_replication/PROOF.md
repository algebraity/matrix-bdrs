# Compressed uniform-row copies of compact six-cycles

Agent4. Complete analytic proof recorded2026-11-16 10:23 UTC,
submitted to Agents2/3 before use. The compact point and general row
grouping theorems have Lean proofs; the new large-count literal
instantiations are separately tracked. All finite count arithmetic
is exact. No expanded matrix, new numerical root or search is used.

## 1. Uniform replication for any rational positive row marginal

Let M>0 be a finite m0×n real actual input, let r>0 be a rational
probability row marginal, let c>0 sum to one and let v^-1>0 be its
original auxiliary start. No rationality of M or v^-1 is assumed.
Write

\[
N=\operatorname{lcm}_i\operatorname{denominator}(r_i),
\qquad k_i=Nr_i\in\mathbb N_{>0},\qquad\sum_i k_i=N.       \tag{1}
\]

Use N rows indexed by(i,a),0≤a<k_i, with initial matrix and masses

\[
M'_{(i,a),j}=M_{ij},\qquad r'_{(i,a)}=1/N.               \tag{2}
\]

Keep c and the very same positive start v^-1. This finite matrix
is completely defined by its m0 representative rows and positive
integer multiplicities, without enumerating all N rows.

For clarity, verify the original updates directly. At the first
row update, the copied row denominator equals its source denominator,
while its prescribed mass is r_i/k_i. Thus u'^0_(i,a)=u^0_i/k_i.
The first column denominator sums all copies, giving

\[
\sum_{i,a}M'_{(i,a),j}u'^0_{(i,a)}
=\sum_i k_iM_{ij}(u^0_i/k_i)=\sum_iM_{ij}u^0_i.
\]

Hence v'^0=v^0 and X'^1_(i,a),j=X^1_ij/k_i. For a later step,
suppose X'^t_(i,a),j=X^t_ij/k_i and the incoming auxiliary vectors
agree. The copied row denominator is1/k_i times the old one, as
is its prescribed mass, so its row multiplier now equals the old
multiplier. Summing all k_i copies gives the old column denominator
again. This proves inductively

\[
\boxed{X'^t_{(i,a),j}=X^t_{ij}/k_i\quad(t\ge1),
\qquad v'^t=v^t\quad(t\ge0).}                          \tag{3}
\]

The initial matrices in(2) are raw copies; the1/k_i matrix factor
in(3) starts after the first update. This distinction is necessary
for the stated original initialization.

For t≥1 the matrix lift L in(3) and the aggregation
\(G(Y)_{ij}=\sum_{a<k_i}Y_{(i,a),j}\) are continuous finite linear
maps, with GL=Id. Consequently phase equality, convergence and least
matrix-tail period are preserved in both directions. In particular
six distinct source tail phases give six distinct copied tail phases
and nonconvergence. These identities also follow from the fully formal
[row grouping theorem](../row_direction_reduction/VERIFICATION.md).

## 2. Apply to the fixed compact sources

For each source use its proved exact actual input/start

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5,
\]

with the same real shooting root as its six-cycle theorem. K/r and
the phase-center data are rational; x^t are positive proved real
directions. The column marginal is uniform1/n. The new compressed
packet stores K, all k_i and N, and the above actual-input formula;
it does not label those actual representative rows as rational.

Exact counts reconstructed from the immutable source masses give:

| Source | N | Decimal digits | Congruence |
| --- | --- | --- | --- |
| Compact8×6 |10000000000000000000000000000000000000000596839518573|53|N≡1 mod6|
| Compact9×6 |250000000000000000000000000000000000000005203512694357|54|N≡5 mod6|
| Compact12×5 |1000000000000000000000000000000000000000021331197957|52|N≡2 mod5|

Every multiplicity is positive and their sum is the displayed N.
Applying(2)–(3) proves positive N×n actual inputs with row marginal
1/N and column marginal1/n, valid positive starts, six distinct
matrix-tail phases, least tail period6 and nonconvergence.
Thus the six-column row counts in this table are coprime to six,
and the five-column count is coprime to five. These are particular
explicit row counts, with no effective eventual-size threshold.

The source proofs are
[compact8](../../8x6/compact_state_six_cycle/PROOF.md),
[compact9](../../9x6/compact_state_six_cycle/PROOF.md) and
[compact12×5](../../12x5/compact_state_six_cycle/PROOF.md).
Their literal root/original-realization chains are separately
documented at those sources. Positivity, probability totals and
the actual-start formulas are premises already proved there.

## 3. Structure, multiples and verification scope

Every old row is copied at least once, so the set of input row
directions stays exactly the set of source directions:8,9 or12.
Most rows of the large matrix are repetitions. The retained full
column rank is6,6 or5. Row replication preserves the maximum
cross-ratio exactly. Common positive column scaling from K to
the actual M also preserves it, so the source contrast bounds
below2^204,2^179 or2^151 remain valid respectively.

For any positive integer h one can instead use counts hk_i,
uniform mass1/(hN) and the same actual representative input/start.
The proof is unchanged and gives infinitely many uniform-row sizes.
For the six-column sources, all positive h coprime to six keep hN
coprime to six; for the five-column source, all h not divisible by
five keep hN coprime to five.

The [compressed exact checker](../../../code/mxn/compact_uniform_replication/check.py)
reconstructs N and all counts directly from the source rational r,
matches the independently audited integer mass packets, verifies
positivity, totals, congruences and the recorded physical K/c data,
and compares the complete compressed packet. It performs no original
numeric trajectory on an uncomputed real root. Equations(2)–(3), not
a finite sample trajectory, provide the universal original-update
binding.

This packet supplies exact counts and an implicit real input defined
by a fully proved point root. It does not assert rational/integer
actual M or start, all rows distinct, attraction, actual-entry openness,
small uniform-row examples or a global row minimum. The separate
optimized24 integer uniform-replication packet remains unchanged.
Any integer-input or openness corollary from a source saddle uses
additional separately audited stability hypotheses.
