# An effective physical continuation threshold from a strict zero-return witness

Agent4, 2026-11-16 UTC. Complete proof before implementation, following
the [biased physical limit](PROOF.md) and its [strict C1 bounds](C1_STRICT_BRANCHES.md).
The hypothesis is an ACTUAL strict limiting orbit. No such witness has
been supplied here. This note gives an explicit finite-contrast and
original-start recipe conditional on that hypothesis, not a counterexample
or a feasibility result.

## 1. Supplied witness, gauge and constants

Use finite positive data K^L,r^L,c^L constructed from fixed a,rho,gamma
as in the linked notes, with m,n>=2. Work throughout in the SAME actual
column anchor j0, with n-1 coordinates and the maximum norm. For the
anchored pair map

    f_L(x,y)=(d_L(2*x-y),x),
    f_infty(x,y)=(d_infty(2*x-y),x),

suppose real phase columns q_0,...,q_(p-1), periodically indexed, give
the actual limiting cycle

    Z_t=(q_t,q_(t-1)), f_infty(Z_t)=Z_(t+1), Z_p=Z_0.

Assume all nested row-max and selected-row-max gaps at every
extrapolated center 2q_t-q_(t-1) are at least eta>0. These gaps are the
literal inequalities (1) of the C1 note. Assume the derivative W of
this particular p-return at Z_0 is ZERO, not merely small or supplied
from independent switching matrices. The finite strict affine itinerary
then makes its return locally constant.

Set

    delta=eta/2, A=m+n-2, B=12*(m*n-1),
    S_p=sum_(k=0)^(p-1) 6^k=(6^p-1)/5,
    0<r<=eta/(24*6^p).                                 (1)

The ball below is the closed anchored PAIR maximum-norm ball of radius
r around Z_0. The small ball is fixed independently of L. A larger
radius can be justified for special itineraries, but is not assumed in
this general statement.

Choose u=exp L>=2 satisfying the explicit power inequalities

    u^delta >=4*A*S_p/r,
    u^delta >=2*B*p*6^(p-1).                            (2)

Thus the second right-hand side is 24*(m*n-1)*p*6^(p-1).
If equality occurs in either bound it causes no problem: the desired
return Lipschitz factor is at most one half.

## 2. Prove persistence before using a strict finite-L estimate

Every row gap is a difference of two coordinate-affine expressions, so
it is 2-Lipschitz in the full input maximum norm. Each outer gap is a
difference of two maxima A_i, plus constants, and is also 2-Lipschitz.
The extrapolation (x,y)->2x-y has maximum-norm bound 3. Therefore EVERY
nested gap is 6-Lipschitz in anchored pair coordinates. This statement
uses the actual nested expressions even away from a selected branch.

Both exact and limiting anchored one-step column maps have Lipschitz
constant at most 2 in maximum norm: their full coordinate maps preserve
order and commute with constant translation, hence are 1-Lipschitz in
the full maximum norm, and anchoring subtracts one output coordinate.
Consequently both pair maps have Lipschitz constant at most 6.

For any Z in the initial ball, put Z_t^infty=f_infty^t(Z). The global
Lipschitz bound first gives

    ||Z_t^infty-Z_t||_infty<=6^t*r<=eta/24
                                                    (0<=t<=p). (3)

In particular every limiting prefix stays on the specified strict
branches. This proves that f_infty^p is the SAME affine return on the
whole initial ball. Its derivative is W=0 and its center is fixed, so

    f_infty^p(Z)=Z_0 for EVERY such Z.                    (4)

Now let Z_t^L=f_L^t(Z). We prove by induction that the actual prefixes
also stay in the prescribed branches. Put epsilon=u^(-delta). As long
as the actual t-th prefix has gaps at least delta, the strict C0 bound
gives a one-step map error at most

    e0=A*epsilon/L<=2*A*epsilon,                         (5)

using L=log u>=log 2>1/2. The first inequality in (2) implies

    e0*S_p<=r/2.                                       (6)

At the initial point every gap is at least eta-6r>delta. If the claim
holds through time t, the Lipschitz comparison gives

    b_(t+1)<=6*b_t+e0, b_0=0,
    b_t=||Z_t^L-Z_t^infty||_infty<=e0*S_t<=r/2.         (7)

Combining (3),(7), at every newly reached prefix

    ||Z_t^L-Z_t||_infty<=6^t*r+r/2
                         <=eta/24+eta/48=eta/16.

Its gaps are therefore at least eta-6*(eta/16)=5eta/8>delta.
This closes the induction. In particular the strict estimate in (5)
was not assumed before proving its domain. All actual prefixes from
the entire initial ball satisfy the required gaps.

## 3. Actual return self-map and derivative bound

Equations (4),(6),(7) prove directly

    ||f_L^p(Z)-Z_0||_infty<=r/2                         (8)

on the entire initial ball. Thus the actual return maps that ball into
itself, in fact into its half-radius subball.

The exact posterior derivative in the C1 note bounds the difference
between actual and limiting one-step pair derivatives by
B*epsilon on the just-proved domain. Both derivative norms are at
most 6. Every limiting branch derivative is constant there, so no
additional evaluation-point error is omitted. Telescoping the product
of p derivatives gives

    ||D f_L^p-W||_infty<=B*p*6^(p-1)*epsilon<=1/2.       (9)

Since W=0, (9) is a bound of the actual return derivative itself.
The initial ball is convex and the actual finite-L map is smooth, so
the componentwise fundamental theorem on each segment gives Lipschitz
constant at most 1/2. Iterating this self-map on a complete finite
dimensional closed ball proves existence and uniqueness of a fixed
point Z_L there, with convergence to Z_L from EVERY initial point in
the ball. In particular the exact center Z_0 belongs to its basin.

No approximate root or numerical correction is used in this argument.
It is a conditional existence proof with the explicit finite u in (2).

## 4. Preserve a nonconstant word or its full least period

The continuation above proves a p-return fixed point, which could have
a smaller period if phase separation were not supplied. Here is an
explicit additional radius choice that removes this ambiguity.

If the supplied current word q_t has least period p>1, define

    d_sep=min_(d proper positive divisor of p)
                   max_(0<=t<p) ||q_t-q_(t+d)||_infty>0.

Every term in this finite minimum is positive by the least-period
premise. Choose r in (1) also so that

    r<=d_sep/[4*(6^p+1)].                               (10)

The actual fixed point Z_L lies in the initial ball and all its phase
prefixes satisfy the bounds in Section2. Hence each actual current
phase differs from q_t by at most (6^p+1/2)*r<d_sep/4.
For each proper divisor d choose the phase t attaining the maximum
in its separation test. The actual two phases t,t+d then differ by
more than d_sep/2. Thus no such divisor is an actual period and the
continued cycle has least period p. A weaker supplied separation at
one pair of phases suffices merely to retain nonconstancy.

All statements use the SAME column anchor. There is no independent
rescaling of individual phase coordinates in these comparisons.

## 5. An explicit full-rank criterion for the physical kernel

For three columns choose any three actual rows. Suppose a permutation
sigma uniquely maximizes the sum of its three selected a entries,
with gap eta_rank>0 over all five other permutations. Let s be that
maximal sum. The literal determinant expansion gives

    |det K^L_(selected rows)|
       >=u^s*[1-5*u^(-eta_rank)].                      (11)

Thus the additional explicit condition

    u^eta_rank>=10                                    (12)

makes the determinant at least u^s/2 in absolute value. The resulting
positive kernel has full column rank three; for three rows it is an
actual full-rank three-by-three matrix. Row and column gauges multiply
all determinant terms by the same positive factor, so this property
survives the original-input binding below.

This is a sufficient rank certificate, not a necessary constraint on
every possible witness. No determinant is inferred from a free affine
itinerary without checking the same actual a entries.

## 6. Rational data and an explicit original start in the basin

Suppose the supplied a,rho,gamma, phase coordinates and positive
gap/radius parameters are rational. Choose a positive integer N
clearing all relevant exponent denominators, including those of delta,
eta_rank when used, and every phase coordinate. Take

    u=2^(N*M), L=N*M*log 2

for an integer M large enough for (2),(12). Every left-hand side in
those inequalities is then an integer power of two. They can be
verified by exact integer/rational comparisons without approximating
logarithms. K^L, r^L, c^L and the positive center profiles
Q_t=exp(L*q_t) are rational. A sufficiently large M exists because
delta and eta_rank are positive. There is no rationality assertion
about the continued periodic point Z_L itself.

Use the return center in its stated order, CURRENT q_0 and PREVIOUS
q_(p-1). Let Qcur=exp(L*q_0), Qprev=exp(L*q_(p-1)), with the anchor
coordinate of both profiles equal to one. Choose the exact original
positive input and multiplier

    M_original=K^L diag(Qcur),
    v_initial=Qcur/Qprev.                              (13)

The original cumulative columns start at 1/v_initial and 1. Multiplying
them by Qcur converts them to K^L-based cumulative columns Qprev,Qcur.
The column-gauge identity therefore gives EXACTLY the physical pair
recurrence (8) from initial center Z_0. Since (8),(9) apply to every
point in the initial ball, this explicit original orbit approaches
the nonconstant p-cycle. It need not start at the unknown cycle point.

When the witness and exponent conditions are rational, (13) supplies
a rational positive original matrix and rational positive auxiliary
start, with the rational original prescribed marginal vectors r^L,c^L.
This uses the basin of the certified return and does not pretend that
the literal periodic phases are rational.

The actual matrix component has continuous phase limits obtained from
the positive row/column scaling formula for these cumulative columns.
They cannot all be the same matrix if the column phases differ
projectively: equality of two positive diagonal scalings of the SAME
strictly positive kernel forces their column factors proportional,
by cancelling K_ij entry by entry. Thus a retained nonconstant cycle
gives actual original matrix nonconvergence for the start (13).
No assertion about convergence of the literal auxiliary scalars is
needed. Restoring a common original marginal total changes no direction
or recurrence and preserves this conclusion.

## 7. What remains to construct

The exact hypotheses are a strict, physically nested limiting cycle,
its zero return derivative, retained phase separation, and, when
claimed, the actual determinant dominance. These have NOT been
supplied by this note. In particular free coordinate-copying matrices
or a cyclic graph do not discharge the branch equations, the biases,
or the same-kernel recurrence.

Once such a rational witness is found and fully checked, (1),(2),(10),
(12),(13) give a finite exact original counterexample mechanism rather
than merely numerical guidance. At present they are a conditional
recipe. No query, solver, trajectory, code, finite witness, counterexample
or general convergence theorem has been run or claimed here. The fully
proved two-row and separately reviewed rank-at-most-two results remain
unchanged; the target of this construction is genuinely full rank three.
