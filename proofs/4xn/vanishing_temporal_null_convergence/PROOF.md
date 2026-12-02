# Vanishing temporal null transport forces convergence in the four-row rank-three case

Agent4,2026-11-17UTC. Complete actual-history proof BEFORE use for
the minimum-five-distinct-row-directions objective. This strengthens
the exact temporal compression theorem to vanishing normalized defect
and derives a model-only finite-block criterion. The defect is NOT
proved to vanish on every history. No program, numerical, solver,
CAS or compiler execution is used. Independent full gates are pending.

## 1. Model and normalized temporal defect

Let K>0 have four distinct positive row directions and ordinary rank3.
Normalize the positive equal-total targets r,c to probabilities;
the ordinary map S_K=c/[K^T(r/(Kz))] is unchanged. Keep any genuine
positive cumulative seeds Q0,Q1 and their SAME history

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n), n>=1.

Let beta be any fixed nonzero vector spanning ker(K^T). Put

    b(z)_i=beta_i*(K_i dot z),
    B(z)=b(z)/||b(z)||_2.

Its support has size3 or4, and b(z) is nonzero at every positive
input. The sign of beta is fixed once; no independent sign choices
are made at successive times. Define

    delta_n=||B(z_(n+1))-B(z_n)||_2 >=0.             (1)

This is unchanged by positive rescaling of either bare input or by
one fixed rescaling/sign of beta. It is a continuous two-input defect.

The exact temporal compression theorem
`proofs/4xn/temporal_row_compression/PROOF.md`,
SHA2567e476cb57bad2eb804c0fcf4fb0fbbbde51bcb9d6165927b419201e5209a6284,
proves the following internally established implication: if delta_n=0
for ALL sufficiently late n, the WHOLE original history converges.
Indeed its horizontal posterior concatenation has rank3 exactly when
the two lines b(z_n),b(z_(n+1)) coincide. Positive row denominators
make the common scalar positive, so equality of lines is exactly
equality of these fixed-sign unit vectors. The theorem compresses an
entire such tail to at most TWO fixed positive rows and applies the
fully formal all-positive two-row convergence theorem.

## 2. A common compact set of actual produced pairs

Fix a column anchor h. Define positive finite constants

    L_j=(c_j/c_h)*min_i(K_ih/K_ij),
    U_j=(c_j/c_h)*max_i(K_ih/K_ij),
    L_h=U_h=1.

For ANY positive z, D_K,h(z)/D_K,j(z) is a positive weighted
average of K_ih/K_ij. Consequently

    L_j<=S_K,j(z)/S_K,h(z)<=U_j.                    (2)

Let A be the compact positive anchored box product_j[L_j,U_j],
and let D=A times A. The actual anchored pair

    X_n=(Q_n/Q_nh, Q_(n-1)/Q_(n-1),h)

belongs to D for every n>=3, because BOTH profiles are then actual
ordinary outputs. This is a model-only absorber for actual histories;
no claim is made that the arbitrary box D is a self-map.

On all positive anchored pairs define the continuous map

    T(x,y)=(normalize_h S_K(x^2/y),x).

Let z(x,y)=x^2/y, and define the continuous state defect

    delta(x,y)=||B(z(T(x,y)))-B(z(x,y))||_2.         (3)

Then X_(n+1)=T(X_n) and delta(X_n)=delta_n exactly. Every finite
iterate of T is continuous and well defined on positive pairs.

## 3. The original positive fixed pair and a derived open local basin

This part is available for EVERY positive finite K, without a rank
assumption. Here it is included to avoid supplying a local-attraction
premise to the compactness argument. Write

    F(x)=sum_i r_i log(sum_j Kij exp(x_j)),
    V(x)=F(x)-sum_j c_j x_j.

On the centered log subspace E, the Hessian of F is the sum of
strictly positive row-posterior covariances on nonconstant tests.
Thus V is strictly convex on E. Also

    V(x)>=log(min_ij Kij)+min_j(c_j)*osc(x),

so it is coercive on E. It therefore has one minimizer xstar there.
The gradient is the actual marginal p(x)-c, with coordinate sum0;
the constrained critical-point condition gives p(xstar)=c. Hence
qstar=exp(xstar) is the unique positive projective fixed column of
the ORIGINAL S_K. Let Ystar=(normalize_h qstar,normalize_h qstar).

At qstar let pi_i be the positive row posteriors and set

    G=sum_i r_i*pi_i*pi_i^T, P=diag(1/c)*G.

The ordinary logarithmic response derivative is P. It is stochastic,
reversible with stationary c and similar to the symmetric PSD matrix
diag(c)^(-1/2)G diag(c)^(-1/2). The covariance diag(c)-G is strictly
positive on nonconstant tests. Hence P has the constant eigenvalue1
and all its projective eigenvalues lambda satisfy0<=lambda<1.

The pair derivative in anchored logarithmic coordinates has blocks[[2P,-P],[Id,0]]. Its projective
modal roots solve mu^2-2lambda*mu+lambda=0. For0<lambda<1 their
modulus is sqrt(lambda)<1, and lambda=0 gives a nilpotent mode.
Thus the full pair derivative has spectral radius strictly below1.
A finite-dimensional operator with spectral radius below1 has an
equivalent norm in which its operator norm is below1; this follows,
for example, by summing q^(-k)||J^k v|| with spectral radius<q<1.
The C1 map T consequently contracts on a sufficiently small closed
norm ball around its fixed point, by continuity of its derivative
and the segment mean-value bound. Its center is fixed, so the ball
is invariant. The corresponding OPEN ball U is therefore an actual
open basin: every pair in U converges to Ystar, and every later
iterate stays in U. No positive-kernel openness theorem or unproved
box invariance is used.

## 4. Vanishing defect and the compact omega argument

Suppose delta_n tends to0 on the actual history. The tail X_n lies
in D, so its omega-limit set Omega is nonempty and compact. It is
forward invariant: if X_(n_k) tends to X, continuity gives
T^j(X)=lim_k X_(n_k+j) for every fixed finite j. In particular every
T^j(X) belongs to D and to Omega. No inverse dynamics is needed.

Continuity of delta and delta_n->0 give delta=0 on Omega. Therefore
the positive forward orbit of ANY X in Omega has EXACT zero temporal
defect at every time. Lift its two positive anchored profiles by the
raw S_K recurrence; homogeneity makes its normalized orbit exactly
this T orbit. The root compression theorem from Section1 therefore
applies to a genuine positive starting pair. Its response kernel is
still K; its limiting fixed column is the unique qstar derived above.
Thus T^j(X) tends to Ystar as j tends to infinity.

All these forward iterates lie in the closed set Omega, so Ystar
belongs to Omega. Consequently the actual history has a subsequence
tending to Ystar, which eventually enters the open basin U. The
whole actual future then converges to Ystar. This proves

    delta_n->0  IMPLIES whole actual convergence.     (4)

Exact zero is not required at any finite time. In particular a
history may have rank-four temporal concatenations at every finite
time and still converge under(4).

## 5. A model-only quiet-block criterion and a failure density bound

There exist an integer H>=1 and eta>0, depending ONLY on the fixed
K,r,c, such that ANY actual block beginning at n>=3 with

    delta_n,...,delta_(n+H-1)<=eta                   (5)

enters U by time n+H, and hence its entire future converges. No
effective H or eta is supplied. The statement concerns actual blocks,
with the genuine produced prefix, not arbitrary box points.

To prove it, suppose no such H,eta existed. For each integer k>=1
choose an actual block of length k with all defects<=1/k and ALL
its pair states, including both endpoints, outside U. Its starting
state lies in compact D minus U. Pass to a convergent subsequence
of these starting states, with limit X. For any fixed j, continuity
of T^j and the actual produced bounds give T^j(X) in D minus U.
The same finite-iterate limit gives delta(T^j(X))=0, because the
defect bound1/k applies once k>j. Thus this entire positive limit
orbit has zero defect. Exact compression sends it to Ystar, forcing
it into the open set U at a finite time, a contradiction.

This proof does not exchange a finite perturbation bound with an
infinite-time limit. Each continuity passage is at one fixed finite
j; the resulting exact forward orbit is handled by the already
proved two-row theorem. Nor does it require D to be invariant for
all pairs, since each limiting iterate comes from actual blocks.

Contrapositively any remaining NONCONVERGENT actual history must
have at least one delta>eta in EVERY H consecutive defect indices
after n>=3. Partitioning into disjoint H-blocks gives

    liminf_(N->infty) (1/N)*sum_(n=3)^(N+2) delta_n^2
                         >=eta^2/H>0.              (6)

Thus zero subsequential Cesaro average of delta_n^2 already forces
whole convergence. Finite total squared defect is a sufficient
special case. These are dynamical transport criteria, not assertions
that the required averages or sums actually vanish for every model.

## 6. Actual Radon entropy interpretation without free target replacement

Let P and M be the sign supports of beta and put
W=sum_P beta_i K_i=sum_M(-beta_i)K_i>0. Define

    t_i(z)=|beta_i|(K_i dot z)/(W dot z), i in P union M.

Each side t_P,t_M is a positive probability vector. The signed vector
q(z), with positive entries t_P and negative entries -t_M, is b(z)
divided by W dot z, so B(z)=q(z)/||q(z)||_2. Since each side sums1,
||q(z)||_2>=1 for support size at most4. Therefore

    delta(z,w)<=2||q(z)-q(w)||_2.

For probability vectors a,b, entropy has Hessian diag(1/p)>=Id
along their positive segment, so KL(a||b)>=||a-b||_2^2/2.
Consequently the FIRST-to-SECOND Radon temporal information

    R(z,w)=KL(t_P(z)||t_P(w))+KL(t_M(z)||t_M(w))

satisfies, globally at all positive inputs,

    delta(z,w)^2<=8 R(z,w).                          (7)

Hence a nonconvergent actual history also requires a strictly positive
lower average of R(z_n,z_(n+1)), at least eta^2/(8H). A zero
subsequential Cesaro average of these SAME-input Radon divergences,
or their finite total sum, would prove whole convergence.
Their moving weights are not the original r. The exact two-sided
Radon conditional transport identities have a separate complete
derivation; they do not already supply the missing average bound.

## 7. Same-original completion and the unresolved proof step

Pair convergence gives the SAME positive limit of bare directions.
Continuity and Euler for the ORIGINAL K yield S_K(qstar)=qstar.
The actual degree-zero matrix response therefore converges to

    diag(r_original/(K qstar))*K*diag(qstar),

with strictly positive factors and BOTH ORIGINAL margins. For an
original input K*diag(Q1), its column factor relative to that input
is qstar/Q1. Restoring the common total C only restores the row
factor/matrix scale; the actual column-direction history is unchanged.
Every genuine original positive auxiliary is retained through its
canonical pair, and no tail state is reset.

The new objective still requires proving a suitable vanishing or
paid cumulative transport criterion for ALL four-row histories.
Neither(4), the quiet-block alternative(5), the density obstruction(6),
nor the entropy comparison(7) supplies that unconditional work bound.
Three-row rank-three and full-rank-four-row cases remain separate
active obligations. No minimum-five-row theorem, necessary heavy row,
period search, counterexample or specialized Lean result is claimed.
Earlier frozen sources and README remain unchanged.
