# Biased large-contrast limit of the actual column recurrence

Agent4, 2026-11-16 UTC. Complete derivation before implementation.
This note retains exponentially small positive target masses. Its main
purpose is to specify the exact limiting dynamical class for the general
three-column problem. It proves neither an orbit nor convergence of the
biased class. No solver, numerical trajectory or new period campaign is
introduced.

## 1. Positive physical data and one fixed projective gauge

Let I,J be finite nonempty sets of sizes m,n. Fix real arrays a_ij,
rho_i,gamma_j with max_i rho_i=max_j gamma_j=0. For L>0 put

    K^L_ij=exp(L*a_ij),
    r^L_i=exp(L*rho_i)/R_L, R_L=sum_i exp(L*rho_i),
    c^L_j=exp(L*gamma_j)/C_L, C_L=sum_j exp(L*gamma_j).

Every entry and target is strictly positive and both target totals are
one. Multiplying both targets by a common positive total changes none
of the column maps or projective statements below. The relevant exact
map is the SAME physical ordinary column update

    S_L(Q)=c^L/[ (K^L)^T (r^L/(K^L Q)) ].                 (1)

All quotients are componentwise. No transposition or replacement of the
physical row masses is made. Let P subtract the unweighted coordinate
mean and use the fixed plane E={z:sum_j z_j=0}. Define

    D_L(z)=(1/L)*log S_L(exp(L*z)),
    Dhat_L(z)=P D_L(z).

The logarithm and exponential are componentwise. Positive homogeneity
of (1) gives D_L(z+t*1)=D_L(z)+t*1. Therefore Dhat_L is the actual
map of log directions in this fixed gauge.

## 2. Exact limiting formula and a uniform finite-L error

For any real z define

    A_i(z)=max_h(a_ih+z_h),
    B_j(z)=max_i(a_ij+rho_i-A_i(z)),
    D_infty,j(z)=gamma_j-B_j(z)
      =gamma_j+min_i[A_i(z)-a_ij-rho_i].                 (2)

The maximum and minimum are attained, so all these expressions are
defined on the entire real coordinate space. Here is a uniform error
calculation, including every normalization constant. Set

    s_i(z)=sum_h exp(L*(a_ih+z_h-A_i(z))),
    t_j(z)=sum_i exp(L*(a_ij+rho_i-A_i(z)-B_j(z)))/s_i(z).

Then 1<=s_i<=n and 1/n<=t_j<=m. Direct substitution into (1) gives
the EXACT identity

    D_L,j(z)=D_infty,j(z)
                 +[log R_L-log C_L-log t_j(z)]/L.       (3)

Since 1<=R_L<=m and 1<=C_L<=n, this proves

    max_j |D_L,j(z)-D_infty,j(z)|<=log(m*n)/L.           (4)

The two normalization terms in (3) are common to all columns and
cancel projectively. If osc(v)=max_j v_j-min_j v_j, the sharper useful
statement is

    osc(D_L(z)-D_infty(z))<=log(m*n)/L,                 (5)
    max_j |P(D_L-D_infty)_j|<=log(m*n)/L.

These estimates are UNIFORM in z, including tie points of the limiting
maximum/minimum. In particular they remain valid on the extrapolated
inputs of an actual history. Exponentially small r or c have not been
treated as an error: their rho,gamma terms are part of (2).

## 3. The actual second-order history and its initialization

The established original projective reduction uses positive cumulative
columns

    Q_0=1/v_initial, Q_1=1,
    Q_(n+2)=S_L(Q_(n+1)^2/Q_n).

Consequently z_n=P log(Q_n)/L satisfies LITERALLY

    z_(n+2)=Dhat_L(2*z_(n+1)-z_n).                     (6)

This follows from homogeneity, so the common scalar of Q_n causes no
extra force. For any prescribed positive original start v_initial the
same formula applies. It does not assume periodicity or phase
separation.

Arbitrary finite log-pair seeds z_0,z_1 can also be realized if needed:
take the positive original matrix

    M=K^L diag(exp(L*z_1)),
    v_initial=exp(L*(z_1-z_0)).

The K^L-based cumulative seeds are exp(L*z_0),exp(L*z_1), because
the ordinary column map conjugates by that exact column gauge. Thus
an eventual limiting orbit construction would still need to bind its
finite-L history to the SAME physical matrix and start. The gauge
identity supplies this binding; it does not supply such an orbit.

## 4. Order, bounded image and finite-horizon transfer

Both D_L and D_infty preserve coordinatewise order and commute with
addition of a constant vector. For D_L this follows directly by applying
the two positive linear maps and the two componentwise reciprocals in
(1). Formula (2) proves it for D_infty. If u-v lies between alpha*1
and beta*1, the images have the same two bounds. Hence both maps are
nonexpansive in oscillation:

    osc(D(u)-D(v))<=osc(u-v).                            (7)

Their images are projectively bounded independently of the input. In
the limiting formula, a minimum-of-differences comparison gives

    gamma_j-gamma_k+min_i(a_ik-a_ij)
      <=D_infty,j(z)-D_infty,k(z)
      <=gamma_j-gamma_k+max_i(a_ik-a_ij).                (8)

The analogous exact finite-L bounds replace gamma_j-gamma_k by
log(c^L_j/c^L_k)/L, which is the same difference. They follow by writing
the denominator ratio in (1) as a positive weighted mean of K_ik/K_ij.
Thus the pair of output directions enters a fixed compact subset of
E times E after the elementary output prefix, for the limiting map as
well as every finite-L map in this fixed data family.

Let a finite-L history and a limiting history start from identical
normalized seeds, with the latter using P D_infty in (6). Put
epsilon_L=log(m*n)/L and e_n=osc(z_n^L-z_n^infty). Equations (5),(7)
give the rigorous error recursion

    e_(n+2)<=2*e_(n+1)+e_n+epsilon_L, e_0=e_1=0.        (9)

For example e_n<=3^n epsilon_L for every n>=0 follows by induction
(the first two cases are zero). Thus every FIXED finite history is
uniformly approximated as L grows. The bound grows with the horizon.
It does not transfer an infinite orbit, a cycle, attraction or global
convergence merely by taking L large. Those would require a separate
stability or cumulative estimate.

## 5. Exactly where the unbiased closure argument applies

If rho_i=gamma_j=0 for every coordinate, let

    (Az)_i=max_j(a_ij+z_j),
    (Ry)_j=min_i(y_i-a_ij).

Then D_infty=R A is the usual order closure: z<=R A z, A R y<=y,
and these two inequalities imply A R A=A. It follows that
D_infty^2=D_infty. The inequalities are proved by inserting each
attained maximum/minimum; no global surjectivity is needed.

For an inertial history of this UNBIASED map, every output x is fixed
by D_infty. Therefore its next velocity satisfies

    osc(D_infty(x+v)-x)
       =osc(D_infty(x+v)-D_infty(x))<=osc(v).           (10)

In particular a nonconstant unbiased limiting cycle cannot be a
locally asymptotically attracting isolated cycle with an open basin:
an arbitrarily small perturbation reducing its incoming oscillation
speed could never recover the cycle's positive constant speed.
This argument is specific to the idempotent map, not to (2) in general.

With biases, the map is instead

    D_infty(z)=gamma+R(Az-rho).                         (11)

The unmatched translations between the two order maps destroy the
idempotence calculation. They cannot be dropped because both normalized
target arrays stay strictly positive at every finite L.

## 6. Positive full-rank three-by-three non-idempotent control

Take a_ii=0, a_ij=-10 for i!=j,
rho=(0,-1,-2), gamma=(0,0,0). Formula (2) gives exactly

    D_infty(0,0,0)=(0,1,2),
    D_infty(0,1,2)=(0,2,4).                            (12)

For the second equality the row maxima are (0,1,2); the three relevant
minima are respectively 0,2,4. The difference between the two displayed
outputs is nonconstant, so the failure of idempotence is also
PROJECTIVE. This is not a common-scalar artifact.

For u=exp L>1 the original data realizing this limit are

    K_ii=1, K_ij=u^(-10) for i!=j,
    r=(1,u^(-1),u^(-2))/(1+u^(-1)+u^(-2)),
    c=(1,1,1)/3.

K is strictly positive and has eigenvalues 1+2u^(-10) and
1-u^(-10),1-u^(-10), all positive. It is a genuine full-rank
three-by-three physical kernel with positive equal-total marginals.
Equation (12) proves no cycle, finite-L nonconvergence or attraction.
It only invalidates using (10) for the biased physical class.

## 7. A further physical constraint on strict limiting cells

At a point where each row maximum A_i and each column minimum in (2)
has a unique optimizer, the limiting map is affine on a neighborhood.
Its derivative is a deterministic row-stochastic matrix P: row j
copies the coordinate h that wins in the row chosen by column j.
Not every such coordinate-copying matrix can occur physically.

To see the constraint, write the exact finite-L row posteriors

    pi_ij=K^L_ij exp(L*z_j)/(K^L exp(L*z))_i,
    nu_j=sum_i r^L_i*pi_ij,
    M=sum_i r^L_i*pi_i*pi_i^T.

Differentiating the actual map (1) with respect to z gives

    D D_L(z)=diag(1/nu) M.                              (13)

The factor L from differentiation cancels the 1/L in D_L. The matrix
in (13) is similar to the symmetric positive semidefinite matrix
diag(1/sqrt(nu)) M diag(1/sqrt(nu)); it is row-stochastic because
M*1=nu. Its eigenvalues are consequently real and belong to [0,1].
The same statement follows without a nonzero-rank assumption; full
column rank makes the eigenvalues positive at each finite L.

There is also a direct ordering proof of the selector restriction,
which will be useful when specifying an admissible affine itinerary.
Put

    delta_j=D_infty,j(z)-z_j-gamma_j
            =min_i[A_i(z)-a_ij-z_j-rho_i].             (14)

Suppose column j chooses row i and that row has unique winning
column h. Then

    delta_j=A_i-a_ij-z_j-rho_i,
    delta_h<=A_i-a_ih-z_h-rho_i=-rho_i.

If h!=j, the strict row-maximum inequality makes delta_j>-rho_i,
so delta_j>delta_h. Every nontrivial copying edge strictly decreases
the SAME scalar list delta. A directed cycle of length greater than
one is therefore impossible. This proof does not require the column
minimum to be unique once an attained minimizing row is selected.
It excludes a proposed selector immediately if its nontrivial edges
would return to their starting coordinate.

On a strict limiting cell, the positive gaps between the winning and
losing affine expressions make all losing exponential terms and their
first derivatives vanish relative to the winners. Differentiating the
finite sums in (3) therefore proves D D_L(z)->P. For completeness,
the real-root property survives this limit: sort the n finite-L
eigenvalues in [0,1], extract a convergent subsequence, and take the
limit of the characteristic-polynomial factorizations. All roots of
the characteristic polynomial of P are nonnegative real numbers.

For exactly three columns the spectral argument independently forbids
a directed two-cycle or three-cycle in the copying graph of P.
A two-cycle contributes an eigenvalue -1; a three-cycle has
characteristic polynomial t^3-1 and nonreal roots. Hence every directed
cycle of a strict-cell selector is a fixed vertex, as already proved
by (14). A tree of depth two is not excluded;
nor is a switch between different admissible cells. This is a
constraint on an actual counterexample construction, not a proof
of stability of the second-order switched recurrence.

## 8. Remaining actual dynamical obligation

The biased class (2), with its order, compact-image and strict-cell
constraints, is the correct leading class to investigate. A negative
answer for the finite physical problem would require an admissible
limiting mechanism AND a proved finite-L continuation using (1), not
an arbitrary piecewise-affine map or a free switching sequence. A
positive answer would require a full-trajectory estimate for (6),
uniform entry or another aperiodic argument. Neither is supplied here.

The earlier zero-bias velocity argument is retained with its exact
hypotheses, and (12) shows why it cannot settle the general target
case. No period restriction, solver assertion, proof-source change,
restricted convergence theorem or numerical experiment is authorized
by this derivation. General m-by-three and its full-rank three-by-three
subcase remain the research target; row-side three-by-n is a separate
algorithmic question.
