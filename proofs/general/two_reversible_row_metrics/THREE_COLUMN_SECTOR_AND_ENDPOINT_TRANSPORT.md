# A sharp three-state sector bound and actual posterior endpoint transport

Agent4, 2026-11-17 UTC. Complete derivation BEFORE use or computation,
at Root's request. This supplies a finite balanced-flow inequality and
an actual cross-time posterior remainder for THREE columns. It does
not claim to pay the changing force/velocity work in the general
convergence problem. All proofs below are elementary finite algebra;
no external sector theorem, numerical result or new energy is assumed.

## 1. Fixed plane, flow energies and the exact statement

Use the Euclidean plane E={f in R^3:sum f_j=0}, with fixed oriented
orthonormal basis

    e1=(1,-1,0)/sqrt2, e2=(1,1,-2)/sqrt6.

For ANY nonnegative three-by-three matrix M define

    A_M=(M-M^T)/2,
    c_jk=(M_jk+M_kj)/2 for j<k,
    Energy_M(f)=(1/2)*sum_jk M_jk*(f_j-f_k)^2
               =sum_(j<k)c_jk*(f_j-f_k)^2.

Diagonal masses do not contribute to either expression. Let D_M be
the symmetric graph Laplacian with these edge weights, so the energy
is f^T*D_M*f. Call M BALANCED if every row sum equals the corresponding
column sum; the common marginal need not be uniform or normalized.

For every balanced nonnegative M and f,g in E we prove the SHARP bound

    |f^T*A_M*g| <= (1/sqrt3)*
                       sqrt(Energy_M(f)*Energy_M(g)).          (1)

The antisymmetric part of the directed Laplacian diag(rows M)-M is
-A_M, so the same absolute bound applies to that convention. We will
not identify the symmetric graph form with a directed Laplacian's
symmetric part when M is unbalanced.

## 2. Proof of the sharp balanced-flow inequality

Write a01=(M01-M10)/2, a12=(M12-M21)/2 and a20=(M20-M02)/2.
Balance at labels 0 and 1 gives a01=a20 and a12=a01. Thus for one
real number a,

    A_M=a*C, C=[[0,1,-1],[-1,0,1],[1,-1,0]].

Nonnegativity gives c01,c12,c20>=|a|. In the displayed basis of E,
C restricts to [[0,sqrt3],[-sqrt3,0]]. If a=0, (1) is immediate.
Suppose a!=0 and put u=c01,v=c12,w=c20. The graph form on E is

    D_E=[[2u+(v+w)/2, (sqrt3/2)*(w-v)],
         [(sqrt3/2)*(w-v), (3/2)*(v+w)]],
    det D_E=3*(uv+vw+wu)>=9*a^2>0.                            (2)

Both identities follow by substitution of e1,e2 in the three squared
coordinate differences. In particular this two-by-two form is positive
definite. For coordinates F,G in that basis, the exact determinant
identity is

    (F^T D_E F)*(G^T D_E G)-(F^T D_E G)^2
                       =det(D_E)*det[F,G]^2.                 (3)

It is a two-by-two polynomial identity. Meanwhile
|f^T A_M g|^2=3*a^2*det[F,G]^2. Equations (2)--(3) give

    |f^T A_M g|^2
       <=[3*a^2/det D_E]*Energy_M(f)*Energy_M(g)
       <=(1/3)*Energy_M(f)*Energy_M(g),

which proves (1), with every quantity under a square root nonnegative.
The zero-circulation case already covers singular graph forms; no
positive-definiteness assumption is left in the statement.

The constant cannot be reduced: take a directed three-cycle with
M01=M12=M20=1 and every other entry zero. Then a=1/2,
D_E=(3/2)I and A_E=(sqrt3/2)*[[0,1],[-1,0]]. Orthogonal unit f,g
give equality. Adding a small positive symmetric flow gives strictly
positive examples approaching the same ratio. Normalizing total flow
mass does not change this ratio.

## 3. The SAME physical cross-time flow and its reversible metric

Fix any finite nonempty ROW set I, a strictly positive I-by-3 kernel
K, and positive normalized row weights r_i with sum_i r_i=1. For a
literal log input x define the actual row probabilities and marginal

    m_i(x)=sum_j Kij*exp(x_j)>0,
    P_ij(x)=Kij*exp(x_j)/m_i(x),
    p_j(x)=sum_i r_i*P_ij(x).

These are the SAME row projections of the physical kernel; r may be
the original row target divided by its original total. For two actual
inputs x,y form the THREE-column cross-time flow

    M_jk(x,y)=sum_i r_i*P_ij(x)*P_ik(y)>0.                    (4)

Its exact row marginal is p(x), its exact column marginal is p(y),
and its total mass is 1. Thus its imbalance is

    rows M-cols M=p(x)-p(y).                                  (5)

In general (4) is NOT balanced; (1) must not be applied to it without
handling (5). It is also not an arbitrary positive matrix. Set

    G_jk(x,y)=sum_i r_i*Kij*Kik/[m_i(x)*m_i(y)].

G is a symmetric positive semidefinite Gram matrix, and exactly

    M=diag(exp x)*G*diag(exp y),
    M_jk/M_kj=exp((x_j-y_j)-(x_k-y_k)).                         (6)

All denominators are positive. Consequently
M01*M12*M20=M10*M21*M02. With s_j=exp(y_j-x_j), the matrix
diag(s)*M=diag(exp y)*G*diag(exp y) is symmetric PSD. Equivalently,
if D=diag(exp((x-y)/2)), then D^(-1)*M*D is symmetric PSD. Full column
rank makes the Gram form positive definite, but is not needed here.

This is an exact physical reversible metric at a PAIR of times. The
metric changes with x-y. Neither its positivity nor the zero cycle
affinity permits dropping that change in a trajectory work identity.

## 4. A nonnegative balancing completion with a quantified remainder

More generally let a nonnegative M have probability row and column
marginals p,q. Put d=p-q, d_j^+=max(d_j,0), d_j^-=max(-d_j,0), and

    t=sum d^+=sum d^-=(1/2)*sum_j |d_j| in[0,1].

If t=0 set E=0. If t>0 set E_jk=d_j^-*d_k^+/t. Every entry is
nonnegative, the diagonal vanishes, its total mass is t, and

    rows E=d^-, cols E=d^+,
    H=M+E has rows H=cols H.                                   (7)

The SAME construction works without unit marginal mass, with t the
actual half-L1 imbalance. It is a mathematical completion, not a new
physical kernel or an asserted update of the BDRS history.

For f in E the added graph energy obeys

    Energy_E(f)<=t*osc(f)^2/2<=t*||f||_2^2.                    (8)

The last inequality uses (max f-min f)^2<=2||f||^2. The projected
antisymmetric remainder has an even more precise bound. Direct
substitution of the fixed basis gives

    e1^T*A_E*e2
      =[E01-E10+E12-E21+E20-E02]/(2sqrt3).

Its absolute value is at most t/(2sqrt3). Every two-by-two skew form
is that scalar times the standard skew matrix; hence, for f,g in E,

    |f^T*A_E*g|<=t*||f||*||g||/(2sqrt3).                      (9)

Apply (1) to the genuinely nonnegative balanced H, use A_M=A_H-A_E,
and use Energy_H=Energy_M+Energy_E. We obtain the actual remainder bound

    |f^T*A_M*g|
       <=(1/sqrt3)*sqrt[(Energy_M(f)+t||f||^2)
                         *(Energy_M(g)+t||g||^2)]
                         +t*||f||*||g||/(2sqrt3).             (10)

For the physical (4), t is exactly TV(p(x),p(y)). All remainders are
specified; the imbalance has not been declared to telescope after
taking its absolute value. At t=0, (10) reduces to the sharp sector
bound with no remainder.

## 5. Whole-block fixed-test control has ONLY an endpoint correction

Take an actual positive input sequence x_l,...,x_(N+1), for example
successive actual bare inputs after the canonical original prefix.
Keep the SAME K and row weights in every flow

    M_n=M(x_n,x_(n+1)), p_n=p(x_n), n=l,...,N.

By (5), the summed nonnegative flow Msum=sum_(n=l)^N M_n has

    rows Msum-cols Msum=p_l-p_(N+1).

Thus it may be balanced by (7) using TOTAL added mass

    tEnd=TV(p_l,p_(N+1))<=1,                                  (11)

independent of the number of steps. It is NOT necessary to add each
step's separate completion or sum its total variation. Apply the
same proof as (10) directly to Msum. For FIXED f,g in E this gives

    |sum_(n=l)^N f^T*A_(M_n)*g|
       <=(1/sqrt3)*sqrt[(sum_n Energy_(M_n)(f)+tEnd||f||^2)
                         *(sum_n Energy_(M_n)(g)+tEnd||g||^2)]
                         +tEnd*||f||*||g||/(2sqrt3).          (12)

The per-step flows have total mass 1; their sum need not. The general
mass version of (7)--(10) justifies its use here. If the two endpoint
marginals coincide, the remainder in (12) is exactly zero. This is a
finite whole-history inequality, not a periodicity assumption or an
assertion that the intermediate flows were separately balanced.

## 6. Changing work tests retain a precise unpaid transport term

The force and velocity tests in the actual global work law generally
change with time. Equation (12) does NOT directly bound that work.
To state the precise difference, put

    S_k=sum_(n=l)^k A_(M_n), S_(l-1)=0.

For arbitrary f_n,g_n in E, finite summation by parts gives EXACTLY

    sum_(n=l)^N f_n^T*A_(M_n)*g_n
      =f_N^T*S_N*g_N
        +sum_(k=l)^(N-1) [(f_k-f_(k+1))^T*S_k*g_k
                          +f_(k+1)^T*S_k*(g_k-g_(k+1))].     (13)

Every endpoint term has its proper index. Testing (13) with constant
f,g recovers the left side of (12). Each partial S_k has the cumulative
sector bound (12), with endpoint imbalance TV(p_l,p_(k+1)); it is not
automatically uniformly bounded as k grows. A general norm bound on
the remaining transport is

    sum_(k=l)^(N-1) ||S_k||op *
       [||f_k-f_(k+1)||*||g_k||
          +||f_(k+1)||*||g_k-g_(k+1)||].                     (14)

This term has not been paid or assumed summable. Compactness of the
actual inputs bounds the tests when they are smooth state functions,
but compactness alone does not bound their total variation or (14).
The pairwise reversible metric (6) likewise moves; making each flow
self-adjoint in its own metric is not a cumulative work inequality.

The new proved facts are the sharp balanced three-state sector bound,
the explicit physical cross-time remainder, and the whole-block
fixed-test endpoint estimate. A convergence application still needs
the SAME actual force/velocity coupling to pay (13)'s transport term
by projection entropy or force-square losses. That is the unrestricted
three-column research target, not a premise discharged by this paper.
For more than three columns the sharp dimension-three calculation is
unavailable here; no transposition supplies a three-row/many-column
convergence theorem. No new candidate-energy sign, numerical experiment,
specialized Lean result or unrestricted convergence claim is made.
