# An infinite full-rank family separated by the hybrid criterion

Root, 2026-11-16 UTC. Complete analytic corollary of the fully reviewed
[hybrid convergence theorem](../../general/hybrid_overlap_convergence/PROOF.md).
Submitted for independent review before promotion. Its specialized Lean
binding is separate from the general criterion's current formalization.

## 1. Family and all-start convergence

For any real L>=4 put

K_L = [[1,1,1],[L,1,1],[1,L,1]],
T_0(L)=4 L^2 (L-2)/(L+1).

For ANY T>=T_0(L), let c=(1,1,T)/(T+2). Then every positive
probability row marginal r and every positive original auxiliary
initialization give geometric convergence to the unique positive
diagonal scaling with those marginals. In particular uniform rows
are allowed. The determinant of K_L is (L-1)^2>0, and its largest
cross-ratio is Gamma=L^2, unbounded as L grows. Rational L,T give
rational input and column marginals; the theorem also covers real L,T.

The six off-diagonal column-ratio spreads are L^2 for columns0/1
and L for either of those columns paired with column2. This follows
directly by taking the maximum and minimum of each of the three
column-ratio vectors. All entries of K lie in [1,L], which also gives
Gamma<=L^2; rows1/2 and columns0/1 attain equality. Consequently
the exact column overlap and sharp coefficient are

Theta_c = 2/(1+L^4+T L^2) + T/(T+2L^2),
chi = (L-1)/(L+1)>0.

Write q_c=1-Theta_c. Then

q_c = 2L^2/(T+2L^2) - 2/(1+L^4+T L^2)
    < 2L^2/(T+2L^2).

All denominators are positive. Since T>=T_0, the right side is at
most its value at T_0. Moreover

T_0+2L^2=6L^2(L-1)/(L+1),
chi * 2L^2/(T_0+2L^2)=1/3.

The hybrid coefficient for ANY positive probability r is bounded by

min(chi,1-Theta_r) min(chi,q_c) <= chi q_c < 1/3.

Here both factors are nonnegative by the parent theorem. That theorem
therefore gives every original-start conclusion asserted above. No
balanced matrix, canonical initial vector, rank assumption or additional
reachability premise was assumed. Equal marginal totals other than one
are covered by multiplying r,c by the same positive total; both overlap
sums are invariant under this common scaling.

## 2. The boundary family fails both earlier sufficient tests

Now specialize ONLY for this separation to uniform r and T=T_0(L).
The row spreads are L between row0 and either other row, and L^2
between rows1/2, so

Theta_r=1/(2L+1)+2/(L^2+L+1),
q_r=1-Theta_r=2(L-1)(L+1)^2/D,
D=(2L+1)(L^2+L+1)>0.

The old uniform cross-ratio coefficient is chi^2>1/3, because

3(L-1)^2-(L+1)^2=2((L-2)^2-3)>0 for L>=4.

For the old combined overlap coefficient q_r q_c, define

A=(5L-7)L^4+L+1>0.

At T=T_0 the exact formulas above give

q_c=(L+1)/(3(L-1))-2(L+1)/A,
q_r q_c-1/3 = N(L)/(3 D A),
N(L)=A(3L^2+3L+1)-12(L-1)(L+1)^3.

The numerator is strictly positive for every L>=4. One short direct
proof uses A>3L^4 and 3L^2+3L+1>3L^2, while
12(L-1)(L+1)^3<=96L^4 and 9L^6>=144L^4>96L^4.
Thus N>0. The following exact positive-coefficient identity is also a
finite algebra certificate. With x=L-4>=0,

N(L) = 198813 + 366940 x + 287210 x^2 + 123835 x^3
       + 31821 x^4 + 4880 x^5 + 414 x^6 + 15 x^7.

Every coefficient is positive. The standalone checker expands both
sides using exact integer polynomial operations and independently
checks finite rational family members from their raw matrices.

Hence throughout this INFINITE boundary family the new sufficient
condition succeeds while BOTH earlier constants exceed1/3. Failure
of those older sufficient tests is not a divergence claim. The wider
region T>=T_0 retains the new all-row-marginal convergence guarantee,
but the older-test separation is asserted at T=T_0 with uniform r.

## 3. Scope and verification

This is a sufficient convergence family, not a universal three-column
theorem or a necessary condition. The geometric matrix conclusion is
inherited from the analytically proved hybrid theorem; convergence of
literal unnormalized auxiliary scalars is not asserted. The input is
full rank and its three row/column directions are distinct. All
arguments are exact real algebra; the finite checker uses unbounded
integers/Fractions, without floating-point or interval calculations.
There is no solver/search worker, orbit query, query variable or SMT
assertion. New family and parent hybrid Lean status must be tracked
separately before making a complete formal claim.
