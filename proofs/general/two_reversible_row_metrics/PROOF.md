# The actual row Jacobian has two reversible positive metrics

Agent4, 2026-11-16 UTC. Complete finite-dimensional derivation before
implementation. This sharpens the varying-metric structure relevant
to three rows or columns, building on the accepted
[row-coefficient reduction](../../mxn/row_coefficient_reduction/PROOF.md)
and [canonical-pair structure](../../mxn/canonical_pair_structure/PROOF.md).
It proves no new global convergence or periodic exclusion theorem.

## 1. Same physical row map and its two positive Gram matrices

Let K be a strictly positive m-by-n matrix, and let r,c,a,b be strictly
positive vectors of the indicated sizes. Finite nonempty row and
column sets are assumed. Write

    La=K^T a, Lb=K^T b,
    B=K diag(c/La²) K^T,
    D=K diag(c*Lb/La³) K^T,
    d=B b=D a, h=H(a,b)=r/d.                         (1)

The identity D a=B b follows by cancelling one factor La in each
positive column summand. Both matrices are symmetric positive
semidefinite, all of their entries are strictly positive, and

    ker B=ker D=ker K^T, rank B=rank D=rank K=:k.     (2)

For example v^T D v is the positive weighted sum of the squares
((K^T v)_j)² with weights c_j Lb_j/La_j³; its vanishing forces
K^T v=0. This proves (2), not just nonnegativity of selected minors.
No equality of marginal totals or canonical-state premise is needed
for these one-step identities.

Differentiate h in logarithmic representatives a=exp(t), b=exp(u).
The current derivative of d_i is
-2 sum_l D_il a_l dt_l; its previous derivative is
sum_l B_il b_l du_l. Therefore, putting

    M=diag(1/d) D diag(a),
    N=diag(1/d) B diag(b),

the exact current-first log-pair derivative is

    D(log H(t,u),t) = [[2M,-N],[I,0]].               (3)

In particular M1=N1=1, by (1). Both matrices are strictly positive
row-stochastic matrices of the SAME physical model. The r_i cancel
from the logarithmic derivative; they still determine the actual
row coefficients along the original orbit.

## 2. Each block is reversible and positive in its own metric

Define unnormalized positive row measures

    piM_i=a_i d_i, piN_i=b_i d_i.                   (4)

Then piM_i M_il=a_i a_l D_il and
piN_i N_il=b_i b_l B_il. These expressions are symmetric in i,l.
Thus each matrix satisfies detailed balance for its displayed
measure; after normalizing the measure it is stationary too.
The exact quadratic forms are

    <v,Mv>_piM=sum_j c_j Lb_j/La_j³
                            *(sum_i K_ij a_i v_i)² >=0,
    <v,Nv>_piN=sum_j c_j/La_j²
                            *(sum_i K_ij b_i v_i)² >=0.      (5)

Equivalently diagonal similarity gives the symmetric Gram matrices

    diag(sqrt(piM)) M diag(1/sqrt(piM))
          =diag(sqrt(a/d)) D diag(sqrt(a/d)),
    diag(sqrt(piN)) N diag(1/sqrt(piN))
          =diag(sqrt(b/d)) B diag(sqrt(b/d)).        (6)

Consequently both spectra are real and nonnegative, with exactly k
positive eigenvalues and m-k zeros. Every eigenvalue has modulus at
most one by stochasticity. The eigenvalue one is simple: at a real
maximum component of a nonconstant eigenvector, a strictly positive
weighted mean of all components is strictly smaller than that
maximum after subtracting a constant when needed. The analogous
minimum argument gives the same conclusion. Since (6) makes the
matrices diagonalizable, there are no additional Jordan blocks at
one. The remaining k-1 positive eigenvalues lie strictly below one.

These are properties of M and N individually. The pair matrix (3)
is not asserted to be self-adjoint, positive, or contractive in one
of these metrics. In general piM and piN differ, including after
normalization.

## 3. Exact comparison as current and previous directions approach

Let alpha=min_i(b_i/a_i), beta=max_i(b_i/a_i), and put
W=log(beta/alpha)>=0. For each column,

    Lb_j/La_j=sum_i (K_ij a_i/La_j)*(b_i/a_i)

is a strictly positive weighted average. It lies in[alpha,beta].
Comparing the positive Gram weights in (1) gives the Loewner bounds

    alpha B <= D <= beta B.                         (7)

The same weighted-average argument also gives the entrywise bounds
alpha<=D_il/B_il<=beta. Therefore

    exp(-W) <= M_il/N_il <= exp(W).                 (8)

The row sums of M and N are one, so a simple dimension-free estimate
is

    sum_l |M_il-N_il| <= exp(W)-1.                  (9)

Indeed each absolute difference is bounded by
(exp(W)-1)N_il, since 1-exp(-W)<=exp(W)-1. This loose estimate is
valid also when W=0; no division by beta-alpha is used.

Let nuM,nuN be the normalized versions of (4). Their normalizing
constants satisfy alpha*sum piM<=sum piN<=beta*sum piM.
Using piM_i/piN_i=a_i/b_i therefore gives

    exp(-W) <= nuM_i/nuN_i <= exp(W).               (10)

If current and previous row directions coincide, W=0, M=N and the
normalized reversible measures coincide. Under independent positive
rescaling a->s a,b->t b, both M,N and W are unchanged, and the two
unnormalized measures merely acquire positive common factors. Thus
all displayed comparisons descend to projective row coordinates.

Equations(7)-(10) quantify metric variation. They do not bound the
change of a product norm along an arbitrary orbit or show that W
tends to zero. Using a small-W estimate as a universal premise would
leave the main convergence question unanswered.

## 4. Why separate positive blocks do not prove pair stability

The already checked canonical example in
[Section5 of the pair proof](../../mxn/canonical_pair_structure/PROOF.md)
has two rows, positive canonical current and previous representatives,
and projective derivative

    [[2mu,-nu],[1,0]],
    mu=112009089789/152288428409,
    nu=11311786890/152288428409.

Both mu and nu lie in(0,1), but

    2mu-1-nu=60417964279/152288428409>0.              (11)

The characteristic polynomial at one is negative and tends to
positive infinity, so the pair derivative has an eigenvalue above
one. This example satisfies the reversible positive-block structure;
it is not a cycle or divergence example. Its model has only two
column-direction classes and is already known to converge.

This is a direct obstruction to promoting the individual spectra in
Section2 to a universal pair stability sector. It does not refute a
correct time-dependent metric or an energy involving more than one
state. A proposed varying-metric proof must account for those changes
and the actual recurrence, rather than silently using piM=piN.

## 5. Three rows and three columns require four-dimensional analysis

After the original finite prefix, canonical row directions have
dimension k-1 and the intrinsic pair dimension is2(k-1), as proved
in the cited reduction. Hence m<=3 OR n<=3 implies intrinsic pair
dimension at most four. With rank K=3 it is FOUR, not two.
The planar area/hole/index theorems for two rows therefore cannot be
transplanted to three rows or columns without a new theorem.

For at most three columns, the original cumulative-column pair map
also has a useful exact representation. At z=q_current²/q_previous,
write J(z)=D log S_K(z) in log coordinates. The already proved
positive reversible Gram formula gives the shared-block derivative

    [[2J(z),-J(z)],[I,0]]                            (12)

on column log directions. The SAME J occurs twice at this point;
its reversible measure depends on z. Formula(12) and the unequal
row-block formula(3) are compatible under the smooth canonical
coordinate change, whose derivatives differ at consecutive states.
Replacing that nonlinear coordinate change by a fixed matrix would
be incorrect. Neither representation supplies a common global norm.

For at most three rows, (3) uses only two current and two previous
projective coordinates when the rank is three, regardless of the
number of columns. This is a dimension reduction for actual starts,
not a transposition identity between the original algorithms for K
and K^T. Existing sufficient overlap criteria continue to apply on
their stated parameter domains; failure of a sufficient bound says
nothing about convergence of the remaining models.

## 6. Verification and use boundary

All matrix identities above follow from the displayed finite sums
and ordinary differentiation. An independent exact rational derivative
calibration may verify implementation and indexing, but cannot prove
a new global theorem. Specialized Lean clients of the new two-metric
identities have not yet been written. All prior frozen row/column
reductions and numerical query sources remain unchanged.

The useful next obligations are explicit: control the variation of
these actual metrics over an orbit, prove a valid multistep energy,
or certify all branches of a four-dimensional trapping/return cover.
This document establishes none of those universal obligations and
does not rule out, construct, or classify a3x3,3xn or mx3 bad orbit.
