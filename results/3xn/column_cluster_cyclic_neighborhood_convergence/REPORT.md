# Open convergence regions with three rows and arbitrarily many columns

For every fixed finite column set partitioned into three nonempty groups,
there is a joint positive convergence neighborhood of its column lift of
the nonnegative cyclic matrix `I+P`. Nearby columns may vary independently.
Every positive cumulative column starting pair and every original positive
auxiliary is covered. The original matrix converges with positive factors
and BOTH original prescribed individual margins.

The [complete proof](../../../proofs/3xn/column_cluster_cyclic_neighborhood_convergence/PROOF.md)
has eight sections and386lines. Its three independent full mathematical,
actual-history and original-target reviews are recorded below. This is
an analytic theorem. Specialized Lean verification and an evaluated
neighborhood radius are not claimed.

## Exact data and targets

Let `h:J->{0,1,2}` be a surjection and choose strictly positive base column
masses `cstar_j` summing to1 in EACH group. With cyclic row labels put

    Kstar_ij=1 when i=h(j) or i=h(j)-1, otherwise0,
    rstar=(1,1,1).

There is an ambient OPEN U containing `(Kstar,rstar,cstar)` such that
every positive physical `(K,r,c)` in U with equal target totals has the
whole all-start conclusion. Matrix and target perturbations may break
the column repetitions, cyclic symmetry and uniformity of the base.

At ANY original common total C>0, the sufficient condition is

    sum r=sum c=C, (K,3r/C,3c/C) in U.

Common normalization of both targets cancels from the actual row and
column response. Matrix completion uses original r,c directly.
The neighborhood can depend on the fixed column set, grouping and cstar.

Uniform individual column targets fit this base when the three groups
have equal cardinalities. Taking k columns per group and `cstar_j=1/k`
gives open `3-by-3k` positive convergence families at uniform original
row and column marginals. Other groupings use the stated positive base
column masses, without substituting a uniform target claim.

## The separate row recurrence

This proof does not transpose BDRS. It uses the exact physical row map

    C_K(a)=c/(K^T a),
    B_K(a)=K diag(c/(K^T a)^2) K^T,
    T_K(a,b)=r/[B_K(a)b].

The identity `C_K(T_K(a,b))=S_K(C_K(a)^2/C_K(b))` gives an exact
semiconjugacy at arbitrary positive row seeds. For an actual cumulative
column history its TRUE row seeds are

    U_n=r/[K(Q_(n+1)^2/Q_n)], Q_(n+2)=C_K(U_n),
    U_(n+2)=T_K(U_(n+1),U_n).

Neither U0 nor U1 is declared to be ones or reset. Positive column
gauges leave B_K and the row recurrence exactly unchanged; final
completion retains the original K.

## The new actual absorber and global entry

After normalizing each column at its group label, forward coefficients
lie in `1±1/1024` and reverse coefficients lie in `[0,1/2]`. The three
row targets and three grouped column masses are in the stated fixed
band. Every produced row profile has median/minimum ratio below4.

A direct bound for the actual Gram row map shows that an output arm
above `H=log8192` has the SAME UNIQUE current largest label and obeys
`A_next<2*A_current`, without a produced-previous assumption. With an
actual produced previous row, the stronger inequality is

    A_next<max(2*A_current-signedA_previous,A_current)-1/4.

The positive reverse contribution is controlled by
`p/(s+p*x)^2<=1/(4*x*s)`, which remains valid even when p times the
current top is large. The previous-row factor is bounded using its
actual smaller-pair cone. No componentwise extrapolation formula is
assumed for the row map.

Actual label switches reset two states. On every later high excursion
the increments satisfy `d_next<max(d_current,0)-1/4`. Positive increments
decrease until nonpositive, after which they stay negative while high.
This clipped descent gives one fixed compact row-tail box for every
start in the preliminary parameter region. Entry times may vary; the
box is not asserted invariant for arbitrary starting pairs.

At the base, exact column fibers and grouped targets identify the
column map with `I+P`. Its existing analytic ALL-pair endpoint theorem,
and the invertible base transpose, derive ALL-row-pair base attraction.
Direct differentiation of the actual row map gives current derivative
`2*B0`, previous derivative `-B0`, `B0=(I+J)/4`. The anchored pair
derivative is therefore `(x/2-y/4,x)`, with weighted norm at most7/8.
Positive local denominators at the zero-entry base give a robust
closed-ball Banach basin.

Every point of the actual compact row-tail box has a FINITE base
iterate inside that basin. Joint continuity and a finite subcover give
one parameter neighborhood with actual finite entry. This proves whole
row convergence and, through C_K, whole original column convergence.
No transposed algorithm, infinite-time continuity, arbitrary-box self-map
or supplied entry time is involved.

## Original matrix and verification

At the positive row fixed direction a, equality of the original target
totals forces the projective scaling eigenvalue to be1. Put b=C_K(a).
Then the SAME original limit has positive factors and both margins:

    Mstar_ij=a_i*Kij*b_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=c_j.

The original canonical auxiliary and total are retained. Positive
row/column gauges inherit the conclusion through exact arbitrary-pair
conjugacy, including their own original seeds.

The [final gates](ANALYTIC_FINAL_GATES.json),
[source check](AUTHOR_SOURCE_CHECK.json),
[public/private equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[semantic verification](VERIFICATION.md) and
[source manifest](ANALYTIC_SOURCE_MANIFEST.json) pin the complete proof,
all three full independent receipts and unchanged direct dependencies.
The earlier three-column and three-by-three neighborhood packets remain
separate immutable freezes.

No solver, period query, trajectory, numerical radius, interval/CAS or
compiler run belongs to this theorem. Specialized Lean is pending.
Unrestricted positive3xn/mx3/3x3 convergence and the full signed-work
or cyclic-contact payment remain open. README and earlier frozen
sources are unchanged.
