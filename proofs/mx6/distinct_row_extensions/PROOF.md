# Distinct-row six-cycle failures exist at every row count at least18

Agent 1 proposed the small fixed-block extension; Agents 2 and 4
independently audited it. Full proof recorded **2026-11-16 03:36:56 UTC**.
It uses the compact rational18 certificate and the full analytic
Newton/contraction theorem. Complete Lean root-existence and
all-row-family bindings remain separate until formalized.

For every integer m≥18 there is a positive m-by-6 matrix, with
all m rows pairwise nonproportional, positive probability marginals,
and a valid positive original initialization whose actual BDRS
matrices have exact least tail period six and fail to converge.
The column marginal and original auxiliary start can be kept
fixed throughout this family. The constructed row marginals
vary with m and are not asserted uniform. The whole family can
also satisfy the uniform cross-ratio bound **less than 2^69**;
the exact finite premises for this refinement were independently
replayed on **2026-11-16 04:03:10–04:03:11 UTC**.

## 1. A fixed residual perturbation leaves every Jacobian unchanged

Use the exact compact18 data in
[rational_newton_certificate.json](../../../results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json)
and its [full second-model proof](../../18x6/seed_parameter_six_cycle/RATIONAL_MODEL.md).
Let F(t) be its six original orbit-response residuals, with six
seed/mass controls and fixed positive rational q, z and target p.
Let C be its fixed rational preconditioner, and put
\[
r=10^{-20},\quad N=2^{25},\quad S_0=d_0=10^{-30}.
\]
The exact finite certificate proves
\[
\|C\|_\infty\le N,\quad
\|I-CDF(\mathbf1)\|_\infty<S_0,\quad
\|CF(\mathbf1)\|_\infty<d_0,
\]
and all old18 rows stay pairwise nonproportional throughout
the closed radius-r control cube X.

Append any finite collection of positive orbit blocks of lengths
dividing six, whose positive seeds and positive block masses
\(\beta_b\) are fixed independently of t. Choose their total mass
\[
\sum_b\beta_b=W=10^{-40}.
\]
Let B_b be their unit-mass posterior response at the same z.
Each coordinate obeys \(0<B_{jb}<1\) and \(\sum_jB_{jb}=1\),
directly from positive row posteriors and averaging. Thus
\[
E_j:=\sum_b\beta_b B_{jb}\in(0,W),\qquad
\sum_jE_j=W.
\]
The augmented residual is exactly \(F_{\rm new}(t)=F(t)+E\).
In particular \(DF_{\rm new}(t)=DF(t)\) at every point;
the derivative bounds are those already proved for the old model.

## 2. The same contraction certificate gives a new exact root

The universal [rational Newton theorem](../rational_seed_parameter_certificate/PROOF.md)
gives on X the Jacobian-variation bound2304r (or the stronger240r).
Hence the augmented Newton map \(G_{\rm new}(t)=t-CF_{\rm new}(t)\)
has contraction constant at most
\[
S_0+2304Nr<1/2.
\]
Its center displacement is bounded by
\[
\|CF_{\rm new}(\mathbf1)\|_\infty
\le\|CF(\mathbf1)\|_\infty+\|C\|_\infty\|E\|_\infty
<10^{-30}+2^{25}10^{-40}<r/4.
\tag{1}
\]
The last comparison is the exact integer inequality
\(4(10^{10}+2^{25})<10^{20}\). Therefore the same closed
cube is a strict self-map and contraction. It has a unique
fixed point t_new, and C is nonsingular, so
\(F_{\rm new}(t_{\rm new})=0\).

All original control values remain positive in X. Thus all
three old block masses and all old seed entries remain positive;
the appended data are positive by construction. Summing the
six exact balances gives
\(\sum_{\ell=0}^2w_\ell(t_{\rm new})+W=1\).
Consequently the augmented row masses and c_j=1/6 have total one.
No new interval calculation, approximate root, or preconditioner
is needed to prove the root of the augmented model.

## 3. Exactly the required number of new distinct row directions

Set k=m−18. For k=0 use the original compact18 root. For k>0
use one of the following lists of proper-period orbit blocks:

- k=1: one length-one seed (1).
- k=2a≥2: a length-two seeds
  \((1,1+1/(i+2))\), indexed by i=0,...,a−1.
- k=3+2a≥3: one length-three seed (1,2,4) and the same a
  length-two seeds, with a≥0.

Divide W equally among the blocks in the selected nonempty list.
Their row counts are respectively1,2a,3+2a, exactly k. Every
block has positive rational entries, positive rational total mass,
and equal positive mass within its rotation orbit.

Every old row has genuine least cyclic period six, because the
old18 box separates all row pairs, including every two different
shifts in each old orbit. Positive proportional rows have the
same least cyclic period. The new rows have least period1,2or3,
so none is proportional to an old row, nor to a new row of a
different least period.

Within a new length-two orbit, the two parity ratios are
\(b_i\) and \(1/b_i\), where \(b_i=1+1/(i+2)>1\).
The b_i are pairwise distinct, and none equals an inverse
1/b_h<1. Thus all rows from all these two-orbits are mutually
nonproportional. The three shifts of (1,2,4) are mutually
nonproportional because its least period is three and rotation
preserves the row sum. Only one constant row is ever introduced.
The old18 rows stay pairwise distinct by their common-box certificate.
Therefore all m kernel rows are pairwise nonproportional.

## 4. Bind the augmented root to the actual original algorithm

At the new exact root let K be the old controlled rows together
with the chosen appended proper orbits, and let each row have
its block mass divided by its block length. Uniform column masses
are still c_j=1/6. The target balances are exactly the same
\(\sum_b w_bB_{jb}=p_j\) as in the
[arbitrary-real-seed construction](../seed_parameter_six_cycle/PROOF.md),
with the same fixed q. All lengths divide six, so covariance
and invariant row masses still hold.

Use the same fixed positive rational
\(d=R^{-1}q,e=R^{-2}q\), actual original input
\(M=K\operatorname{diag}(d)\), and start \(v^{-1}=d/e\).
The generic all-time induction gives
\[
X^{n+1}=\alpha\operatorname{diag}(r/(KR^nz))
K\operatorname{diag}(R^nq),\quad n\ge0.
\]
The six phases are distinct by the full period of q, and hence
the actual matrix sequence fails to converge. The common positive
column factor d preserves all row-proportionality distinctions.
This proves the theorem for every integer m≥18.

The explicit new rows need not occur in six-row groups. In
particular m=19,20,21,23,30,42,44,48 and every other m≥18
are covered with all rows distinct. The construction directly
rules out a row-divisibility-by-six requirement for arbitrary
positive marginals. It makes no claim about uniform row masses,
failure with fewer than18rows or attracting cycles. It is a
structured rotating family with six adjusted original control
parameters. Open actual-input failure is proved separately in
[the 18-row lift application](../open_matrix_failure_from_18/PROOF.md)
and, for sufficiently small added mass, at these distinct-row
centers in [SMALL_MASS_OPENNESS.md](SMALL_MASS_OPENNESS.md).

## 5. A uniform cross-ratio bound for the entire family

For a positive matrix K define
\[
\mathcal C(K)=\max_{i,k,j,h}
\frac{K_{ij}K_{kh}}{K_{ih}K_{kj}}.
\]
It is unchanged by positive row or column scaling. For a fixed
column pair j,h, it is the maximum row ratio K_ij/K_ih divided
by the minimum such ratio, maximized over the column pairs.

The exact rational checker
[check.py](../../../code/mx6/distinct_row_extensions/check.py)
forms positive rational lower and upper bounds for every old
kernel entry on the common control cube. An uncontrolled entry
has identical bounds; a controlled center entry a has bounds
a(1-r), a(1+r). Thus its row-ratio bounds are
\[
L_{i,jh}=\frac{K_{ij}^{\rm lower}}{K_{ih}^{\rm upper}},
\qquad
U_{i,jh}=\frac{K_{ij}^{\rm upper}}{K_{ih}^{\rm lower}}.
\]
For every unordered pair of distinct columns, the checker proves
the following strict rational inequalities:
\[
\min_i U_{i,jh}<1/4,\qquad
\max_i L_{i,jh}>4,\qquad
\frac{\max_i U_{i,jh}}{\min_i L_{i,jh}}<2^{69}.
\tag{2}
\]
For every old control value in the cube, its actual row-ratio
range consequently contains [1/4,4] and has quotient less than
2^69. The same conclusions for the reverse ordered pair follow
by taking reciprocals. Equal-column pairs have ratio one.

Every added constant row has coordinate ratios one. Every
added two-orbit has entries 1 and b_i with 1<b_i≤3/2, so its
coordinate ratios lie in [2/3,3/2]. Every added three-orbit has
entries 1,2,4, so its coordinate ratios lie in [1/4,4]. These
new ratios are therefore already inside the old range for
every column pair and every point of the common cube. Adding
any number of the prescribed rows does not enlarge any of
those ranges. Equation (2) gives
\(\mathcal C(K)<2^{69}\) at the exact augmented root for
every m≥18. The original input M=K diag(d) has the identical
cross-ratio, proving the announced uniform bound.

The finite arithmetic here is unbounded exact rational arithmetic.
The independent replay also checked the unchanged center Jacobian,
positive residual increment of total 10^-40, new displacement
bound, and all row-pair separations for the explicit 30,42,44,48
padding packets. The interval-source constructions at those sizes
remain distinct models. Full Lean coverage of (2) and this
all-row-count extension is separate from the generic Newton theorem.
