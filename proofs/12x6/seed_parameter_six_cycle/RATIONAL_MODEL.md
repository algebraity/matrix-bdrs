# A second twelve-row model with exact rational root bounds

Agent 2. Recorded **2026-11-16 06:56 UTC**. Agent 1 exported the compact
fixed data; Agent 2 audited the exporter, independently reconstructed
all center posteriors and derivatives, and replayed every exact finite
inequality at **06:55:40.091434–06:55:40.249784 UTC**. The full analytic
root-existence and actual-start implications below are complete. The full
concrete Lean root and distinct-row theorem compiled at
**07:00:16.921131 UTC**, and its every-m≥12 row lift at
**07:00:19.461921 UTC**, with only standard axioms. See the
[independent semantic audit](../../../results/12x6/seed_parameter_six_cycle/AGENT2_LEAN_AUDIT.md).

## 1. This is a different exact model

Use [rational_newton_certificate.json](../../../results/12x6/seed_parameter_six_cycle/rational_newton_certificate.json),
SHA256 `93f6fc667070709fd09e3cefd1c8a0559b60a8c7d92bc5691014dd4dc53ffeee`.
Its q, fixed seed entries, mass centers and preconditioner are exact
40-significant-digit rational roundings. Rounding q and fixed seed values
changes the equations, so this root is not identified with the earlier
[250-digit interval model](PROOF.md). Neither set of rational centers is
asserted to solve its exact equations.

There are two positive length-six seeds, two positive mass centers whose
sum is at most two, and the same six independent multiplicative controls:
mass 1, mass 0, and seed 1 entries 5, 3, 2, 1. The new normalized closed
cube has radius \(r=10^{-20}\) about \(\mathbf1\). The residual F is exactly
(2)--(4) of the [twelve-row construction](PROOF.md), recomputed using the
new fixed rational q. The exact comparisons of q with all five rotations
pass for this new data as well. In particular it has full projective
period six.

## 2. Finite rational data and the uniform derivative theorem

The [center table](../../../results/12x6/seed_parameter_six_cycle/rational_center_data.json)
records \(F_0=F(\mathbf1)\), \(J_0=DF(\mathbf1)\), and the rational matrix C.
The [normalized row table](../../../results/12x6/seed_parameter_six_cycle/rational_row_data.json)
records all 72 positive center posteriors, their mass centers and control
tags. Its posterior sums are exactly one. At the normalized center the
independent reconstruction uses
\[
P_j=\frac{a_{j-i}z_j}{\sum_h a_{h-i}z_h},\qquad
\partial_hP_j=P_j\left(\mathbf1_{\text{tag}(j)=h}
 -\sum_{\text{tag}(l)=h}P_l\right).
\tag{1}
\]
A mass-control derivative adds its mass-center multiple of \(P_j\).
Summing over the twelve rows reproduces all six F entries and all
36 J entries exactly, independently of the raw-quotient implementation.
The saved tables and model are hash-linked, and the reconstruction also
checks those hashes.

Exact Fraction arithmetic verifies
\[
\|C\|_\infty\le N=2^{47},\quad
\|I-CJ_0\|_\infty<10^{-30},\quad
\|CF_0\|_\infty<10^{-30}.
\tag{2}
\]
The [uniform rational root theorem](../../mx6/rational_seed_parameter_certificate/PROOF.md)
applies to this precise affine-control posterior model. On
\([1/2,3/2]^6\), every Hessian entry of F is at most 64 in absolute value:
posterior first derivatives are bounded by four, second derivatives by
sixteen, current mass totals by three, seed/seed contributions by 48,
seed/mass contributions by eight, and mass/mass contributions vanish.
There is only one control per seed entry or block mass. Therefore on
our closed cube,
\[
\|DF(t)-J_0\|_\infty\le2304r.
\tag{3}
\]
This bound is independent of the number of rows and seed magnitudes.
The exact finite comparisons further give
\[
10^{-30}+2304\,2^{47}10^{-20}<\tfrac12,
\qquad10^{-30}<r/4.
\tag{4}
\]
The compiled generic normalized-posterior theorem uses the stronger
360r bound; its scalar inequality also passes, independently checked.
No external interval-arithmetic premise is used in (1)--(4).

## 3. Exact positive root and actual matrix failure

For clarity, the root implication is explicit. Because
\(\|I-CJ_0\|<1\), the Neumann series makes \(CJ_0\) invertible. Thus C
is an invertible square matrix. For \(G(t)=t-CF(t)\), (2)--(4) give
\[
\sup_X\|DG(t)\|_\infty
\le10^{-30}+2304Nr=:\kappa<1/2.
\]
The segment mean-value formula gives a contraction on the cube. Also
\[
\|G(t)-\mathbf1\|_\infty
\le\|CF_0\|_\infty+\kappa r<r/4+r/2<r.
\]
So G is a self-map of that complete closed cube. Its successive iterates
are Cauchy, and their limit \(t_*\) satisfies \(F(t_*)=0\).
The same inequality gives uniqueness. The controls, seeds, masses and
all row denominators remain positive on the entire cube. Summing the
six root equations gives \(w_0+w_1=1\).

All **66** row pairs are independently separated throughout this larger
cube by exact rational product bounds, so their values at \(t_*\) are
pairwise nonproportional. Using this root and the new q, define
\[
K_{(b,i),j}=a^b_{j-i},\quad r_{(b,i)}=w_b/6,\quad c_j=1/6,
\quad d=R^{-1}q,\quad e=R^{-2}q,
\quad M=K\operatorname{diag}(d),\quad v^{-1}=d/e.
\tag{5}
\]
All these quantities are positive, both marginal totals are one, and the
start is rational. The exact root gives \(S_K(d^2/e)=\alpha q\), and
row covariance gives all its rotated versions. The direct original-update
induction in [the full application proof](PROOF.md) now applies to these
new fixed data and yields, for all \(k\ge0\),
\[
X^{k+1}=\alpha\operatorname{diag}\left(\frac r{KR^k(d^2/e)}\right)
 K\operatorname{diag}(R^kq),\qquad
v^k=\alpha^{k+1}\frac{R^kq}{R^{k-1}q}.
\]
Full projective period of q makes all six matrix phases distinct. Hence
this separate twelve-row model has a nonconvergent actual matrix tail
of least period six, twelve distinct row directions, positive row masses
and uniform column masses, from the explicit valid rational start.

The independent finite reconstruction is
[audit_compact.py](../../../code/12x6/seed_parameter_six_cycle/audit_compact.py);
its [record](../../../results/12x6/seed_parameter_six_cycle/AGENT2_COMPACT_REPLAY.json)
contains hashes and exact replay times. Its only numeric type is unbounded
Fraction. The concrete Lean theorem independently proves the finite identities and
all root hypotheses, then invokes the compiled360r analytic theorem. The
Python checks are independent reproducers, not external premises of its
unconditional top theorem. See the [full verification](VERIFICATION.md).


## 4. Every larger row count by explicit subdivision

For an integer m≥12 set h=m−11. Replace one chosen row of M by h identical
copies, each of marginal mass r_i/h; retain the other eleven rows and
masses. Use the same c and auxiliary start. All new entries and masses
are positive and their totals remain one.

At the first update, each copied row factor is the old row factor divided
by h. Summing its h contributions to the column update therefore yields
the old contribution, so the new column multiplier equals the old one.
After that first update each copied matrix row equals the old matrix row
divided by h. At every subsequent step its row factor equals the old row
factor, and summing copies again gives exactly the old column sums.
Induction proves the same auxiliary sequence and the fixed linear lift
of every old matrix iterate from time one onward.

Adding the copied rows recovers the old matrix at each of those times.
Thus this continuous aggregation is a left inverse of the lift, and all
six phases remain distinct, exactly six-periodic and nonconvergent.
This proves failure for **every integer m≥12**, including row counts
not divisible by six. Its larger matrices can have repeated row
directions. The complete literal-Fin-m statement is proved by
[Lift12](../../../lean/12x6/seed_parameter_six_cycle/Lift12.lean); the twelve-row
source itself has twelve distinct directions by DistinctModel12.

Parent's fresh isolated-cache full rebuild passed07:07:32.724352 UTC,
matching all56 frozen lift files and35 root files; see the
[rebuild record](../../../results/12x6/seed_parameter_six_cycle/ROOT_REBUILD.json).
