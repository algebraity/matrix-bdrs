# Full-rank three-by-three convergence near the symmetric rank-two family

Agent4, 2026-11-16 UTC. Complete before-use analytic proof. For each
fixed real M>1 this gives a positive interval of genuine rank-three
uniform-marginal problems converging from EVERY positive original
auxiliary start. The interval is qualitative, not numerically
calibrated. No unrestricted three-row or three-column theorem is
asserted, and no periodic-orbit criterion is used.

## 1. Statement and one fixed projective gauge

Put a=(M+1)/2 and, for epsilon>=0, define

    K_epsilon = [[1,a,M],
                 [a,a,a],
                 [M,a,1]] + epsilon*I_3,
    r=c=(1/3,1/3,1/3), s_epsilon=3a+epsilon.

There exists epsilon_star(M)>0 such that for every
0<=epsilon<epsilon_star(M), the SAME original BDRS matrix sequence
at K_epsilon converges, from every positive auxiliary start, to

    K_epsilon/[3*s_epsilon].                    (1)

We may and do require epsilon_star<min((M-1)/4,1/2). Every
positive epsilon in this interval gives rank exactly three and
largest cross-ratio M^2/(1+epsilon)^2. Hence the theorem contains
full-rank three-by-three data of unbounded contrast. The zero
parameter is the already proved rank-two family.

The projective gauge is fixed throughout the proof. Let

    E={x in R^3:sum_i x_i=0},
    Pz=z-(sum_i z_i/3)*1,
    logdir(Q)=P(log Q),
    S_epsilon(Q)=c/[K_epsilon^T(r/(K_epsilon Q))],
    T_epsilon(x)=P log S_epsilon(exp x).

All exponentials, logarithms and quotients of vectors are
componentwise. The actual normalized cumulative-column pair map is

    G_epsilon(x,y)=(T_epsilon(2x-y),x) on E x E. (2)

This is a smooth map on the entire four-dimensional vector space,
jointly smooth in epsilon on a neighborhood of the nonnegative
parameters used below. There is no deleted diagonal, section,
reachability premise or inverse-domain restriction in (2).
Every row and column sum of K_epsilon is s_epsilon. Thus
S_epsilon(1)=1 and G_epsilon(0,0)=(0,0) for every parameter;
the fixed point does not move in this gauge.

## 2. Global attraction at epsilon=0 for EVERY positive column pair

This slightly stronger source statement is needed for the compact
argument; it is not inferred from matrix convergence alone. Let
d=(1,a,M), k=(M,1,1/M), A=(1,1/2,0), B=(0,1/2,1). Then
K_0,ij=d_j(A_i+B_i k_j). For any positive input vector z,
the exact factorization calculation gives

    d*S_0(z) proportional to c/(1+k*x)

for one positive parameter x. This holds for arbitrary input z,
not only a vector on the profile curve. It follows that after TWO
iterations of (2), both column directions belong to that curve
(with d undone in the original coordinates).

The [complete rank-two convergence proof](../symmetric_rank_two_convergence/PROOF.md)
and its [actual profile energy](../../general/rank_two_arc_reflection/ARC_MINIMUM_CONVERGENCE.md)
apply to EVERY positive pair of profile parameters. The input
reflection and subsequent energy estimate make no assumption that
the pair is the seed of a symmetry-restricted original orbit.
They imply convergence of both parameters to x=1. At x=1,

    c_j/(1+k_j)=d_j/[3(M+1)].

After undoing d this is the constant column direction, whose
logdir is zero. Consequently

    G_0^n(z)->(0,0) for EVERY z in E x E.         (3)

This establishes attraction for the whole normalized pair space,
including the compact set below, without using global surjectivity
of G_0 or any periodic-to-aperiodic implication.

## 3. A common positive absorbing compact set

Set epsilon_bar=min((M-1)/4,1/2)>0. Throughout the closed parameter
interval [0,epsilon_bar], every entry of K_epsilon lies between
1 and M+1. For any positive input Q and any two column indices
j,h, the column-map ratio is

    S_epsilon(Q)_j/S_epsilon(Q)_h
      =[sum_i K_epsilon,ih w_i]
                               /[sum_i K_epsilon,ij w_i],
    w_i=r_i/(K_epsilon Q)_i>0.

This ratio is a positive weighted average of the ratios
K_epsilon,ih/K_epsilon,ij. It therefore lies in
[(M+1)^-1,M+1], independently of Q and epsilon. In the fixed
mean-zero logarithmic gauge, every coordinate of the output lies
between minus and plus L=log(M+1): subtracting the mean leaves
each coordinate within the full maximum-minus-minimum spread.

The set

    B={x in E: |x_i|<=L for every i}, C=B x B    (4)

is compact and contains (0,0) in its relative interior. Every
G_epsilon orbit from an arbitrary pair in E x E enters C after
TWO iterations, uniformly for [0,epsilon_bar]. Moreover
G_epsilon(C) subset C. This is a fixed compact absorbing PAIR
set, not a claim that an arbitrary merely convergent square is
invariant, and it does not assume any bound on the original start.

## 4. A fixed local contraction norm for the full four-dimensional map

Direct differentiation of the actual positive column map at 1
gives, on E,

    J_epsilon=DT_epsilon(0)
             =(K_epsilon^T K_epsilon)/s_epsilon^2 |_E.

Indeed the row derivative is
-(1/(3s_epsilon^2))*K_epsilon, the next column derivative is
-(1/(3s_epsilon^2))*K_epsilon^T K_epsilon, and taking c divided
by its value 1/3 contributes the factor -3. Subtracting the log
mean does not change this operator on E, since K_epsilon has
constant row/column sums.

An orthonormal basis of E is given by multiples of
(1,0,-1) and (1,-2,1). The corresponding eigenvalues of
K_epsilon are epsilon-(M-1) and epsilon. Thus J_epsilon has
eigenvalues

    mu_1=[(M-1-epsilon)/(3a+epsilon)]^2,
    mu_2=[epsilon/(3a+epsilon)]^2.               (5)

For every epsilon in [0,epsilon_bar] both belong to [0,4/9].
For the first, its square root is at most
2(M-1)/(3(M+1))<2/3. For the second it is less than 1/6,
because epsilon<=1/2 and 3a>3. In the two orthogonal component
directions, DG_epsilon(0,0) acts by

    A_mu=[[2mu,-mu],[1,0]].

Use the SAME positive quadratic form for both components and all
parameters:

    Q=[[5,-1],[-1,2]],
    ||(x,y)||_Q^2=5||x||^2-2<x,y>+2||y||^2.     (6)

The scalar form is positive definite: its leading entry is 5
and determinant is 9. Here are explicit endpoint verifications:

    (19/20)Q-A_0^T Q A_0
           =(1/20)*[[55,-19],[-19,38]],
    (19/20)Q-A_(4/9)^T Q A_(4/9)
           =(1/1620)*[[935,941],[941,1478]].

Their leading entries are positive and their numerator determinants
are 1729 and 496449, respectively. For 0<=mu<=4/9, A_mu is a
convex combination of these endpoint matrices. The exact identity

    (1-t)A_0^T Q A_0+t A_(4/9)^T Q A_(4/9)
      -[(1-t)A_0+t A_(4/9)]^T Q[(1-t)A_0+t A_(4/9)]
       =t(1-t)(A_(4/9)-A_0)^T Q(A_(4/9)-A_0)>=0

therefore proves A_mu^T Q A_mu<=(19/20)Q. Summing the two
orthogonal component inequalities yields the full four-dimensional
bound ||DG_epsilon(0,0)||_Q^2<=19/20 for the entire closed
parameter interval, including its rank-two endpoint.

By joint continuity of the derivative and compactness of the
parameter interval, there is a radius r_local>0 such that

    ||DG_epsilon(z)||_Q^2<=39/40<1

whenever ||z||_Q<=r_local and 0<=epsilon<=epsilon_bar. This is a
uniform finite-dimensional operator norm statement on one fixed
space; no changing eigenbasis or state-dependent metric is used.
The mean value integral along the segment from zero to z, and
G_epsilon(0)=0, give

    ||G_epsilon(z)||_Q<=sqrt(39/40)||z||_Q.       (7)

Every concentric ball of radius at most r_local is consequently
forward invariant for all these parameters and converges to zero.
The local ball and its strict margin are common to the full
four-dimensional family, not just the source rank-two curve.

## 5. Finite-cover uniform entry and continuous transfer

For every z in the compact set C, (3) gives some n_z>=0 such that
||G_0^(n_z)(z)||_Q<r_local/4. Continuity in the starting point gives
a relative open neighborhood O_z of z in C such that

    ||G_0^(n_z)(w)||_Q<r_local/2 for all w in O_z.

Finitely many such neighborhoods cover C. Let N be the maximum
of their n_z. Equation (7) at epsilon=0 makes the radius-r_local/2
ball forward invariant. Thus every point of C, regardless of
which neighborhood covers it, satisfies

    ||G_0^N(w)||_Q<r_local/2.                    (8)

The finite iterate (epsilon,w) -> G_epsilon^N(w) is continuous on
the compact product [0,epsilon_bar] x C. Uniform continuity, or
a second finite-neighborhood cover, supplies delta>0 such that
for 0<=epsilon<delta,

    sup_(w in C)||G_epsilon^N(w)-G_0^N(w)||_Q
                                               <r_local/4.

Together with (8), every G_epsilon^N(w) lies in the common local
ball of radius 3r_local/4. Choose a positive epsilon_star smaller
than both epsilon_bar and delta. Every arbitrary positive column
pair first enters C in two iterations, then reaches this local
ball in N more iterations and converges to zero by (7).

The entry time N and parameter epsilon_star are qualitative here;
no effective value, computational cover or branch graph is
asserted. Their existence follows from the fully proved source
global convergence, one fixed invariant local basin, compactness
and continuity of a FINITE iterate. The argument never assumes
that winding implies separation, that absence of finite periods
implies convergence, or that area contraction rules out aperiodic
limit sets.

## 6. SAME original matrix limit, rank three and unbounded contrast

For an arbitrary originally given auxiliary vector v0>0, let
Q0=1/v0,Q1=1 and Q_(n+1)=S_epsilon(Q_n^2/Q_(n-1)). Its normalized
log pair follows exactly (2), starting at (0,-P log v0). Thus
logdir(Q_n)->0. If Z_n=Q_n^2/Q_(n-1), its direction tends to 1.
For n>=1 the SAME original matrix is exactly

    M^n_ij=[r_i/(K_epsilon Z_n)_i]*K_epsilon,ij
              *[c_j/sum_h K_epsilon,hj r_h/(K_epsilon Z_n)_h].

This expression is continuous in the projective direction of
Z_n and is invariant under positive scaling of Z_n. At direction
1 the row factor is 1/(3s_epsilon), the column factor is 1, and
the limit is precisely (1). It has both prescribed uniform
marginals and positive scaling factors. No assumption on the
literal auxiliary sequence or its scalar growth is needed.

The three eigenvalues of K_epsilon are s_epsilon, epsilon and
epsilon-(M-1). For 0<epsilon<epsilon_star<=(M-1)/4 they are all
nonzero, so the data have exact rank THREE. In this interval
all entries are between 1+epsilon and M: a>=1+epsilon and
a+epsilon<M. Hence every oriented cross-ratio is at most
M^2/(1+epsilon)^2, attained by the opposite corner entries in
rows/columns 0,2. Because additionally epsilon<1/2,

    Gamma(K_epsilon)>(4/9)*M^2.

For every arbitrarily large real M there is a positive admissible
epsilon, so these genuinely full-rank convergence data have
unbounded contrast. For rational M>1 the positive admissible
interval also contains rational epsilon; rational physical
examples exist, although this proof gives no effective epsilon.

This is a complete analytic class theorem for positive full-rank
3-by-3 data. It proves neither unrestricted 3-by-3 convergence
nor all 3-by-n, m-by-3 or two-row convergence. Specialized
formalization and independent full proof review are separate
gates. No numerical experiment, solver run, periodic exclusion,
production input edit or README change is part of this proof.
