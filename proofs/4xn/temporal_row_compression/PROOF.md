# Temporal row compression in the four-row rank-three case

Root, 2026-11-17 UTC. Complete mathematical proof before use in the
five-distinct-row-directions investigation. This proves convergence
under an eventual temporal-rank condition, not for every four-row
matrix. It preserves an entire actual tail and covers aperiodic
histories. Independent full mathematical/history reviews are pending.
No solver, mathematical program, numerical or compiler run is used.

## 1. Actual history and the temporal-rank condition

Let K>0 have FOUR pairwise nonproportional rows and N finite columns,
with ordinary real rank K=3. Let r,c>0 have common total C>0.
Keep any positive cumulative seeds Q0,Q1 and the literal recurrence

    z_n=Q_n^2/Q_(n-1),
    D_K,j(z)=sum_i r_i*Kij/(K_i dot z),
    S_K(z)=c/D_K(z), Q_(n+1)=S_K(z_n), n>=1.

The physical updated matrix at that input is

    F_K(z_n)=diag(r/(K z_n))*K*diag(S_K(z_n)).        (1)

For a positive input z let the row posterior array be

    Pi(z)_ij=Kij*z_j/(K_i dot z).

At two adjacent actual bare inputs form the horizontal concatenation

    A_n=[Pi(z_n) | Pi(z_(n+1))],                    (2)

a four-by-2N matrix. Since each Pi has rank3, A_n has rank3 or4.
The hypothesis for this theorem is that there is e>=1 such that

    rank A_n=3 for EVERY n>=e.                     (3)

We will derive whole convergence of the SAME original history.
The hypothesis is not claimed automatic or invariant under the
recurrence. Its failure may occur infinitely often in the open case.

## 2. Exact null direction and one shared denominator ratio

Choose a nonzero beta spanning the one-dimensional kernel of K^T,
and put S={i:beta_i!=0}. This support is FIXED by K.
It contains at least three indices. A singleton cannot annihilate
a positive row; a two-element dependence would make two positive
rows proportional, contrary to the assumption. Thus |S| is3 or4.

Because

    Pi(z)=diag(1/(Kz))*K*diag(z),

its one-dimensional left nullspace is spanned by

    b(z)_i=beta_i*(K_i dot z).                    (4)

For ANY two positive inputs z,w the concatenation [Pi(z)|Pi(w)]
has rank3 exactly when these two left null lines coincide.
By (4), this holds exactly when there is t>0 such that

    K_i dot w=t*(K_i dot z) for EVERY i in S.      (5)

Indeed proportionality of b(w),b(z) cancels each nonzero beta_i;
positivity of the row denominators forces its scalar to be positive.
Conversely (5) makes b(w)=t b(z), giving a common nonzero left null.
This proves an exact two-input equivalence, not a one-state Gram
or rank approximation.

Apply this equivalence to (3) and fix d_i=K_i dot z_e>0 for i in S.
Successive multiplication of the positive common ratios gives
positive scalars t_n, n>=e, with t_e=1 and

    K_i dot z_n=t_n*d_i for EVERY i in S, n>=e.    (6)

No equality of distinct input vectors or individual row directions
is asserted. Their row-denominator RATIOS are constant on the tail.

## 3. Merge the dependent support along the entire actual tail

Put R=sum_(i in S)r_i>0 and define ONE positive replacement row

    L_star=sum_(i in S)(r_i/d_i)*K_i.             (7)

Keep every row outside S unchanged and keep its target r_i.
Give the replacement row target R and leave c unchanged. The new
kernel L is strictly positive and has

    4-|S|+1<=2 rows, with the SAME target total C.

At every actual input z_n of the tail, (6) gives

    L_star dot z_n=R*t_n,
    R*L_star,j/(L_star dot z_n)
       =sum_(i in S)r_i*Kij/(K_i dot z_n).         (8)

Adding the unchanged rows proves EXACTLY

    D_L(z_n)=D_K(z_n), S_L(z_n)=S_K(z_n), n>=e.   (9)

The replacement row is a positive combination, not a row assumed
proportional to the old rows. It need only agree on this actual
tail. This does not contradict all-positive-input identifiability.
No equality of derivatives, stability or responses away from the
visited inputs is needed or claimed.

Start the L recurrence at the unchanged positive pair Q_(e-1),Q_e.
Its first bare input is z_e. Equation(9) gives the same next column.
Induction then gives the SAME subsequent bare inputs and columns
at EVERY time, using (9) only at the actual visited inputs.
This is exact preservation of an infinite tail, without choosing
a period or fabricating a previous state.

## 4. Apply the complete two-row theorem to a valid original start

For completeness the positive pair used above is a valid original
initialization for a positive input of the new row count. Choose

    Mhat=L*diag(Q_e), vhat^{-1}=Q_e/Q_(e-1).

The first original row projection has denominator L z_e and factor
rhat/(L z_e). Its first column auxiliary is Q_(e+1)/Q_e, and its
first updated matrix is F_L(z_e). Direct induction yields precisely
F_L(z_n), n>=e, at subsequent updated matrices; the column auxiliary
at that time is Q_(n+1)/Q_n. All raw common scales cancel in this
literal identity, not by replacing either physical seed.

The already complete all-positive two-row theorem applies to this
positive input, equal-total targets and positive auxiliary. Its
canonical source is
`proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md`,
with the fully formal original theorem and scope recorded in
`results/2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md`.
One row is its immediate rank-one case. It proves that F_L(z_n)
converges to a STRICTLY POSITIVE balanced matrix.

Take any row a of L and any fixed column h. In every updated matrix,

    F_L(z_n)_aj/F_L(z_n)_ah
       =(L_aj/L_ah)*(Q_(n+1),j/Q_(n+1),h).

The strictly positive matrix limit therefore gives a strictly positive
limit q_star of Q_(n+1)/Q_(n+1),h. Hence the whole common column
direction sequence converges, retaining its unchanged actual tail.
This conclusion does not rely on inferring a column limit from
an arbitrary matrix limit with possible zero entries.

## 5. Return to the original K and BOTH original margins

Since adjacent common column directions have the same positive limit,
the bare directions z_n=Q_n^2/Q_(n-1) also converge to q_star.
Continuity and homogeneity of the ORIGINAL S_K, together with its
unchanged tail, give

    S_K(q_star)=lambda*q_star for some lambda>0.

Euler's identity sum_j q_star,j D_K,j(q_star)=C and sum c_j=C
then imply C=C/lambda, so lambda=1. In particular q_star is a
fixed column direction of the ORIGINAL model, not merely of L.

The map F_K in(1) is continuous on positive inputs and homogeneous
of degree zero. Thus its whole actual matrix tail converges to

    Mstar=diag(r/(K q_star))*K*diag(q_star).         (10)

All factors are strictly positive. Its row sums are r directly;
its columns are c because S_K(q_star)=q_star. This is convergence
of the SAME original K history with BOTH original margins and C.
If the original pair was realized by input K*diag(Q1), its column
factor relative to that input is q_star/Q1>0, with the same row
factor in(10). Every original positive auxiliary is included via
its genuine canonical seeds; the argument does not reset them.

## 6. A necessary temporal condition on any remaining failure

Contrapositively, a nonconvergent actual history of a positive
four-row rank-three kernel with four distinct row directions must
have

    rank[Pi(z_n)|Pi(z_(n+1))]=4

at arbitrarily late times. A fixed three-dimensional temporal row
span on a whole tail is impossible for such a failure. In a periodic
history this requires at least one full-rank temporal block per
repeated period, but no periodicity is assumed in the theorem.

The result does not exclude infinitely many noncompressible temporal
blocks, control their work, or settle the full-rank four-row case.
It gives no universal five-row lower bound or heavy-row requirement.
Rank<=2 was already proved; three-row rank-three and four-row rank-three
without(3), and four-row rank-four, remain part of the active proof
objective. No new counterexample, numerical rank test or specialized
Lean certificate is claimed. Earlier frozen sources and README remain
unchanged.
