# Global convergence with a synchronized pair of three columns

For the strictly positive kernel

    K(a,e)=[[a,1,1],[1,a,1],[1,1,e]], a,e>0,
    (|a-1|/(a+1))^2<=11/16,

**every positive original auxiliary and every positive cumulative
starting pair converge**, with both original uniform marginals `C/3`
for any `C>0`. The third diagonal entry `e` has no upper or lower
restriction beyond positivity. Positive row/column gauges and a
relabeling of the selected pair are included.

The [complete positive-family proof](../../../proofs/3x3/paired_column_synchronization_convergence/PROOF.md)
and [complete global criterion](../../../proofs/3x3/paired_column_synchronization_convergence/SECTOR_CRITERION.md)
have six independent full mathematical and actual-history reviews.
**Specialized Lean verification is pending.** No compiler, numerical,
interval, coefficient-search or solver result is part of this theorem.

## Concrete scope and the original limit

The entire exact interval `1/5<=a<=5` satisfies the displayed condition,
with arbitrary `e>0`; the theorem uses the exact gain condition itself.
This permits unbounded overall matrix contrast as `e` varies. It is an
all-history family theorem, with no supplied entry, velocity, scalar
energy, work budget, rank, or local-basin premise.

Let `R` be the unique positive root

    e*R^2+R=a+1,
    q=(1,1,R), H=a+1+R.

The SAME original matrix has the explicit limit

    Mstar=C*diag(q)*K(a,e)*diag(q)/(3H).

Its positive row factors are `C*q_i/(3H)` and column factors are `q_j`.
Every row and column sum is exactly `C/3`. For `Hinput=D*K(a,e)*E`,
with arbitrary positive diagonal factors, the factors are
`C*q_i/(3H*D_i)` and `q_j/E_j`. The actual original canonical seed and
auxiliary are conjugated honestly, so no different initialization is
substituted.

The determinant is `(a-1)*((a+1)*e-2)`. Full-rank, indefinite and
rank-deficient positive inputs in this stated family are all covered;
matrix positive semidefiniteness is not an assumption. The enhancement
family `J+diag(b,b,d)`, `b,d>0`, is the direct subcase `a=1+b,e=1+d`.

## Why all histories converge

At every positive input, two literal common-background comparisons
bound the response of the selected pair by the composition of two
scalar fractional-linear maps. Their absolute log derivative is at
most `|a-1|/(a+1)`. Both half maps reverse when `a<1`; their composition
still retains the original gap's sign. The resulting squared gain is
valid globally and is independent of the third coordinate and `e`.

The already proved real-pair supremum norm contracts EVERY gain in
`[0,11/16]`, so the selected pair synchronizes for the whole sequence.
This reuses the [generic norm proof, Section3](../../../proofs/3x3/symmetric_complement_convergence/PROOF.md),
without that older family's small-gap or label assumptions.

Positive ordinary outputs supply a compact log-pair tail. Every cluster
state lies on the synchronized axis, whose literal column merge gives
a positive two-column recurrence with the correct grouped column
targets. The required ALL-pairs/profile convergence is derived in
[the rank-two all-pairs bridge, Section2](../../../proofs/general/rank_two_neighborhood_convergence/PROOF.md)
from the [actual rank-two theorem](../../../proofs/general/rank_two_arc_reflection/CHORD_GLOBAL_CONVERGENCE.md).
It is not inferred from a fixed original current-one slice.

The axis cluster orbit converges to the common fixed pair. Its actual
cluster occurrence and the [independently derived local basin](../../../proofs/general/local_convergence/PROOF.md)
force finite entry of the full original trajectory, hence whole
convergence. The [exact original reconstruction](../../../proofs/general/projective_reduction/PROOF.md)
then gives the displayed positive factors and both original margins.
Compactness alone, a fabricated axis predecessor and a summable-forcing
assumption are not used.

## General three-column criterion and remaining scope

The first proof also gives an abstract criterion for ANY positive
`m-by-3` kernel at arbitrary positive equal-total row/column targets:
if ONE fixed ordinary-response pair has the stated global sign-preserving
gain at most `11/16`, every positive pair converges. Its exact axis merge
adds the selected column entries and THEIR column target masses while
retaining all original row targets. The concrete family above derives
that sector, so it has no such unproved premise at its top.

No global sector is asserted for arbitrary positive kernels. The
remaining paired parameter range, arbitrary three unequal enhancements,
chiral kernels and unrestricted positive `3x3`, `3xn`, `mx3` convergence
are not settled by this result. The general signed kinetic-work
absorption problem remains open.

The two exact proof bodies total 396 lines; all six reviews, private/
canonical byte identities, direct logical dependencies and preserved
older sources are pinned in [the final gates](ANALYTIC_FINAL_GATES.json),
[source check](AUTHOR_SOURCE_CHECK.json), [source manifest](ANALYTIC_SOURCE_MANIFEST.json)
and [verification note](VERIFICATION.md). All earlier frozen packets
and README remain unchanged. The general team goal remains active.
