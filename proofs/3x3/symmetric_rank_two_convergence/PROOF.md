# An unbounded-contrast positive 3-by-3 family converging from every start

Agent4, 2026-11-16 UTC. Complete before-use analytic application of the
[aligned rank-two convergence theorem](../../general/rank_two_arc_reflection/ARC_MINIMUM_CONVERGENCE.md).
The three actual rows are mixed physical rows. This is an all-start
convergence result for the displayed family, not a claim for general
positive 3-by-3 matrices or for every rank-two kernel.

## 1. Positive uniform-marginal data and exact rank

For every real M>1 set a=(M+1)/2 and

    K_M = [[1,a,M],
           [a,a,a],
           [M,a,1]],
    r=c=(1/3,1/3,1/3).

Every entry is positive. The middle row is the average of the first
and last rows, while the minor in rows/columns 0,2 is 1-M^2!=0.
Thus the ordinary rank is exactly two. Every row sum and every
column sum is 3a. The positive balanced matrix is

    K_M/(9a).                                    (1)

All entries lie in [1,M], so every oriented cross-ratio is at most
M^2. The ratio K_02*K_20/(K_00*K_22) equals M^2. The largest
cross-ratio is therefore exactly M^2 and is unbounded in this family.
No bounded-contrast sufficient theorem is being used.

## 2. An exact positive factorization with genuinely mixed rows

Use the explicit factors

    d=(1,a,M), k=(M,1,1/M),
    A=(1,1/2,0), B=(0,1/2,1).

Then K_ij=d_j(A_i+B_i k_j) entry by entry. There is one pure-A
row, one pure-B row and the nonzero mixed middle row. For the
uniform physical row probabilities, direct calculation gives

    U(m)=(m+2)/(3(m+1)),
    V(m)=(2m+1)/(3m(m+1)),
    Phi(m)=(2m+1)/(m(m+2)).                      (2)

This Phi is the actual mixed-row response. It differs from the
two-row formula constant/m; no substitution of a two-row marginal
ratio is valid here or used in the proof.

The gauge K=Khat diag(d) preserves the same original dynamics by
Qhat_n=d Q_n, with deterministic seeds Qhat0=d/v_initial and
Qhat1=d. It changes neither the uniform marginals nor the prescribed
original matrix and positive auxiliary start.

## 3. The balanced profile is exactly the arc-speed minimum

Sort the three ratios as l=1/M,k_middle=1,b=M. Each column has
probability 1/3, so Acol=Bcol=Ccol=1/3. Consequently

    s=(1-1/M)/(M-1/M)=1/(M+1),
    X0=Ccol*(1-s)/(Acol*s)=M.                    (3)

The reciprocal endpoints and the middle value give

    sum_j 1/(1+k_j)=3/2,
    sum_j k_j/(1+k_j)=3/2.

The ordinary column mean at the physical parameter x=1 is therefore
m=1, and (2) gives Phi(1)=1. Thus x_star=1 is an ordinary fixed
profile. Its endpoint coordinate is

    X_star=(1+b)/(1+l)=M=X0.                    (4)

This verifies the alignment hypothesis, including its actual-row
response. Uniqueness follows from the theorem's global increasing
endpoint contraction. In this family one valid contraction constant
for the SAME arc diagonal is

    kappa=1-l/b=1-1/M^2 in(0,1).

For clarity, the derivative estimate is obtained with the physical
mixed-row sums Uout=sum A_i u_i,Vout=sum B_i u_i. Their logarithmic
derivatives are convex averages of the same row posterior averages
in [0,1], hence the endpoint derivative is bounded by 1-l/b on the
whole extended column curve. This is not a varying-metric inference
from individual row or column operator eigenvalues.

## 4. All positive original starts and the exact limit

The aligned rank-two theorem now applies. Its global reflected-input
identity uses the SAME column curve, its arc-minimum condition gives
a globally kappa-contracting ordinary arc diagonal, and its strongly
convex implicit energy satisfies E_next<=kappa E_old after a finite
prefix. Thus the entire actual parameter history converges to 1,
including aperiodic histories, for EVERY positive original auxiliary
start. No periodicity, symmetry of the start, or decay premise is
assumed.

The general-shape original completion in Section 5 of that theorem
retains K_M and the actual start. Explicitly

    qhat_star,j=c_j/(1+k_j)=d_j/[3(M+1)],
    qstar=d^-1 qhat_star=(1,1,1)/[3(M+1)],
    pstar=r/(K_M qstar)=(2/3,2/3,2/3).

Therefore the SAME actual matrix sequence converges to

    diag(pstar) K_M diag(qstar)=K_M/(9a),

which has row and column marginals (1/3,1/3,1/3) and positive
scaling factors. This also identifies the limit without relying on
any unproved uniqueness of an inertial attracting set.

The M=1 rank-one endpoint is separate and has constant matrix
direction; it is not needed for the unbounded-contrast statement.
Independent analytic/source reviews and exact controls must be
recorded separately, and a specialized machine-checked binding is
not claimed here. No general rank-three 3-by-3, all-rank-two, 3-by-n
or m-by-3 convergence theorem follows from this family application.
No production query or README claim is changed.
