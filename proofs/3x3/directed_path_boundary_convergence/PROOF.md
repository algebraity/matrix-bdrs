# Whole-history convergence of the nonnegative directed-path boundary

Agent2, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
The literal matrix in this note has structural zeros. The conclusion is
matrix convergence to the diagonal boundary, NOT convergence to finite
positive scaling factors and NOT a positive-circulant theorem. It closes
the previously unpaid two-edge PATH interaction by an actual summable
switched-wall budget. No code, numerical process, orbit, solver or
parameter experiment is introduced. All existing sources are unchanged.

## 1. Literal recurrence, actual outputs and finite-prefix continuity

Use raw uniform targets r=c=(1,1,1) and the SAME matrix

    K=[[1,1,0],[0,1,1],[0,0,1]].                         (1)

For every positive bare input z=(z0,z1,z2), put

    m0=z0+z1, m1=z1+z2,
    D=(1/m0, 1/m0+1/m1, 1/m1+1/z2).

The actual ordinary output S(z)=1/D is exactly

    S0=m0, S1=m0*m1/(m0+m1), S2=z2*m1/(m1+z2).        (2)

All denominators are positive despite the structural zeros. Given ANY
positive cumulative pair Q0,Q1, define the literal history

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S(z_n), n>=1,
    Q_n=(A_n,B_n,C_n),
    r_n=A_n/A_(n-1), h_n=B_n/B_(n-1),
    k_n=C_n/C_(n-1), n>=1.                           (3)

Every vector remains positive. When a general one-step formula uses
R=(r,h,k), define

    T=sum Rj, L=log T-(sum log Rj)/3>=log3.             (4)

One earlier universal physical estimate is used here: at EVERY produced
current n>=2, the actual SAME-pair update obeys

    L_n-L_(n+1)>=K_n-log7,
    K_n=-(sum_j log nu_j(z_n))/3>=0,                  (5)

where nu_j=z_j*D_j and sum nu=3. Its complete positive-kernel proof is
[ACTUAL_FAST_STEP_KINETIC_PAYMENT](../../general/two_reversible_row_metrics/ACTUAL_FAST_STEP_KINETIC_PAYMENT.md).
Its hypotheses allow arbitrary positive cumulative starting pairs.

For clarity, its extension to (1) is a FINITE-time argument, not an
infinite-time approximation assertion. Let K_e=K+e*J, e>0, and use the
SAME fixed positive Q0,Q1. Every finite cumulative prefix for K_e tends
to the prefix for K as e decreases to zero, by induction in (2)'s
general row/column-sum formula: each limiting denominator is positive.
Apply the proved positive-kernel (5) at a fixed n>=2 and pass to the
limit. All R,nu and their logarithms have positive limiting arguments.
This proves (5) separately at every integer n for the ONE history (3).
No uniform-in-n approximation or positivity-only theorem is applied
directly to a zero entry.

## 2. Exact produced domain and monotone outer velocities

For n>=2 put

    u_n=B_n/A_n,
    v_n=C_n*(A_n-B_n)/(A_n*B_n),
    w_n=C_n/B_n, q_n=C_n/A_n.

Using (2) at the preceding input gives EXACTLY

    0<u_n<1, 0<v_n<1/2,
    w_n=v_n/(1-u_n), q_n=u_n*v_n/(1-u_n),
    w_n=v_n+q_n.                                    (6)

Indeed u=m1/(m0+m1), v=S2/m1=z2/(m1+z2), and z2<m1.
At that same input z2<2*C_n and z1<A_n. Consequently

    u_n<(1+2*q_n)/(2+2*q_n)<1/2+q_n,
    w_n<1/2+q_n.                                    (7)

The first inequality follows from m1=z1+z2<A_n+2*C_n and
u=m1/(A_n+m1). These are actual produced-state inequalities.

The first coordinate of (2) gives, for every n>=1,

    r_(n+1)=r_n+u_n*h_n>r_n,                        (8)

where u_1=B_1/A_1 need not satisfy the produced bounds. For n>=2,
the last coordinate and the middle row denominator give

    k_n/k_(n-1)=1-v_n,
    h_n/h_(n-1)=(1-u_n)*(1-v_n)/(1-2*v_n).           (9)

To check the second equality, write the old bare middle component as
B_n*h_(n-1)/h_n. It also equals m1-z2, with
m1=B_n/(1-u_n) and z2=C_n/(1-v_n). Divide by B_n and use
C_n/B_n=v_n/(1-u_n). The same first-row identity gives

    r_(n-1)/r_n
       =1-u_n*h_(n-1)/h_n
       =[1-2u_n-v_n+3u_n*v_n]/[(1-u_n)*(1-v_n)]>0.  (10)

Thus r_n strictly increases and k_n strictly decreases. These are
literal multiplicative velocities, with their common scale retained.

There MUST be some N>=2 with r_N>k_N. Suppose otherwise. Then both
monotone sequences stay in a finite interval bounded away from zero.
Telescoping their logarithms in (9)--(10), and using
-log(1-t)>=t for 0<=t<1, proves

    sum_(n>=3) v_n<infinity,
    sum_(n>=3) u_n*h_(n-1)/h_n<infinity.

For all sufficiently large n, v_n<=1/4, so (9) gives
h_(n-1)/h_n=(1-2v_n)/[(1-u_n)*(1-v_n)]>=1/2.
Hence sum u_n is finite as well. Equation (6) then gives q_n->0.
But q_n/q_(n-1)=k_n/r_n>=1 under the supposition, so q_n is a
nondecreasing strictly positive sequence. This is a contradiction.

Fix such an N and let rho=k_N/r_N<1. Monotonicity implies

    q_n<=q_N*rho^(n-N), n>=N,
    b_n:=(z_n)2/(z_n)0
        =q_n*k_n/r_n<=q_n.                          (11)

In particular both q_n and b_n decay exponentially. This step uses
no energy estimate and no boundedness assumption on the middle velocity.

## 3. Current-bare wall selection and a guarded wall work law

At a bare input z define the two actual row-posterior edges

    alpha=z1/(z0+z1), beta=z2/(z1+z2).

The row probabilities and raw column masses are

    Pi=[[1-alpha,alpha,0],[0,1-beta,beta],[0,0,1]],
    nu=(1-alpha,1+alpha-beta,1+beta).                 (12)

They are strictly positive in each column and sum to three. Also

    alpha*beta<z2/z0=b.                              (13)

Choose the fixed constants K0=2log28 and a0=1/(9*28^6). Enlarge N
so q_n<=1/4 and eta_n=sqrt(b_n)<=a0/4 for every n>=N.
By (11), both sum eta_n and sum b_n are finite. By (7), EVERY
later actual produced pair is in BOTH strong wall domains

    u_01(Q)=Q1/Q0<=3/4, u_12(Q)=Q2/Q1<=3/4.          (14)

For the CURRENT bare input z_n, select G_n as follows. If K_n>K0,
select the identity graph. Otherwise retain exactly those nonself
edges of (1) whose posterior alpha or beta is at least eta_n, and
retain the three diagonals. Equation (13) shows that at most ONE
edge is retained. Thus G_n is identity or one of the two walls.
This selection may change at every step.

Here is the exact work law on an arbitrary positive pair in a
declared wall domain u=Qh/Ql<1. Write Rj=Qj/Qprev_j, T=sum Rj and

    A_G=T+Rh*u/(1-u), I_G=log(A_G/T), E_G=L+I_G.

For identity use A_G=T,I_G=0. For wall l->h the NEXT literal
wall update gives

    Rl_plus=Rl+u*Rh,
    Rh_plus=Rh*(1-u_plus), 0<u_plus<1/2,
    R_spectator_plus=R_spectator.

Consequently A_G,plus=T+u*Rh and

    A_G,plus-A_G=-Rh*u^2/(1-u)<=0.

The actual reference product satisfies
sum log Rplus-sum log R=-sum log nuG=3*K_G. Therefore

    E_G(old_pair)-E_G(tree_next_pair)>=K_G.           (15)

No previous tree-generated state has been invented. On u<=3/4,
0<=I_G<=log4. Holding the old profile fixed, the log-velocity
derivative of E_G costs at most twice a maximum log variation.
The derivative of the position coefficient 1/(1-u) costs at most
three times its oscillation, hence at most six times that maximum.
Thus E_G costs at most EIGHT times the maximum log variation of
the current profile. The full segment is allowed: u<=3/4 is a
convex half-space in log coordinates. Both the reference wall
output and the actual output lie in this domain by (14).
These are the single-wall identities in the fully reviewed
[actual switched-tree work](../../general/two_reversible_row_metrics/ACTUAL_TREE_SWITCH_KINETIC_PAYMENT.md),
with their arbitrary-old-pair and same-past guards retained here.

## 4. Actual comparison and a summable next-support charge

At a nonfast step, product nu=exp(-3K_n)>=28^-6. Since every
column mass is at most3, EVERY nu_j>=a0. Dropping the edges below
eta_n loses less than2eta_n mass in each row or column. After
renormalizing retained rows, the SAME reference masses obey

    nu_j-2eta_n<=nuG_j<=nu_j/(1-2eta_n).

Positive denominators and eta_n<=a0/4 give

    max_j |log S_G(z_n)_j-log S_K(z_n)_j|<=4eta_n/a0,
    |K_G-K_n|<=4eta_n/a0.                            (16)

An anchored difference costs at most8eta_n/a0. The same-past
eight-Lipschitz estimate and (15) therefore imply the ACTUAL loss

    E_Gn(pair_n)-E_Gn(pair_(n+1))>=K_n-68eta_n/a0.    (17)

The temporal new-edge estimate is exact for this ONE physical path.
At Qplus=S_K(z), direct positive reciprocal sums give

    u_01(Qplus)=D0/D1=alpha/nu1,
    u_12(Qplus)=D1/D2
       =beta/nu2+(1/(z0+z1))/(1/(z1+z2)+1/z2)
       <=beta/nu2+z2/z0.                            (18)

Thus if a current nonfast selected wall omits an edge e, its NEXT
actual position ratio is at most eta_n/a0+b_n. This remains true
regardless of the next selection threshold eta_(n+1).

On u<=3/4, differentiation at fixed velocities gives
0<=dI_wall/du<=16. Two distinct candidate walls have intersection
identity. Passing through their intersection and using (18) bounds
the positive next-support charge, at the SAME actual next pair, by

    [I_G(n+1)-I_Gn]_+<=32*(eta_n/a0+b_n).             (19)

If the next support is identity this charge is nonpositive. If it
is the same wall it is zero. No pair is required to have been
generated by the newly selected wall.

Define the actual CURRENT-bare storage, for n>=N, by

    Gamma_n=L_n+I_Gn(Q_n,R_n)>=log3.

At a nonfast step, (17)--(19) give

    Gamma_n-Gamma_(n+1)>=K_n-100eta_n/a0-32b_n.

At a fast step G_n is identity. Equation (5) and the full following
interaction bound log4 give

    Gamma_n-Gamma_(n+1)>=K_n-log28>=K_n/2.

Combining both cases yields the closed actual all-history budget

    Gamma_n-Gamma_(n+1)>=K_n/2-e_n,
    e_n=100eta_n/a0+32b_n, sum_(n>=N)e_n<infinity.   (20)

The allowance is summable for this ONE fixed boundary map by (11),
not a fixed positive per-step term discarded in an infinite sum.
Telescoping (20) against Gamma>=log3 proves sum K_n<infinity.
This closes the cumulative PATH interaction without asserting a
pointwise sign for its naive two-edge trace.

## 5. Whole matrix limit, actual original starts and honest scope

It follows that K_n->0. The raw column vectors in (12) have sum3
and lie in the compact cube [0,3]^3; their products tend to one.
AM--GM has equality only at ones, so nu(z_n)->ones. Equation (12)
then gives alpha_n->0 and beta_n->0. The literal matrix output at
this SAME bare input, with prescribed raw targets ones, is

    X(z)=Pi*diag(1/nu)
      =[[1,alpha/nu1,0],
        [0,(1-beta)/nu1,beta/nu2],
        [0,0,1/nu2]].                              (21)

Therefore X(z_n)->I for EVERY positive cumulative starting pair.
In particular the produced profile ratios B_n/A_n and C_n/B_n
tend to zero; there is no positive limiting column direction.

For ANY positive original auxiliary v take the canonical seeds
Q0=1/v,Q1=ones of the SAME original K. The exact cumulative/output
identity says that the n-th actual original matrix, n>=1, is
X(z_n). Its applicability at this nonnegative boundary can be
justified directly by its row/column algebra, since the diagonal
support makes every required denominator positive. Equivalently,
for each fixed n apply the literal positive-kernel identity to
K+eJ and the SAME auxiliary v, and pass to the limit. Both finite
recurrences and original matrix/auxiliary updates are rational and
continuous at this support: all row/column sums are positive and
all diagonal entries remain positive. This is again only a fixed
finite-index identity, not an exchange of two infinite limits.

If BOTH original target vectors equal C/3 for ANY C>0, the ordinary
column map is unchanged and the actual original output is (C/3)X.
Thus the WHOLE original matrix history converges to (C/3)I and
BOTH original margins are C/3. This is a boundary limit: the
positive off-diagonal entries of K cannot be removed by finite
positive row and column factors. No such factors are claimed.

The argument proves convergence for the literal nonnegative,
decomposable directed-path boundary and every positive starting
pair. It neither proves the corresponding positive-epsilon
transfer nor convergence for nonsymmetric positive circulants,
arbitrary positive3x3/3xn/mx3 data or their entire histories.
The exponential ordering in (11) is special to this path; it is
not silently imposed on a circulating positive model. Independent
full mathematical/semantic review is required before using the
new budget (20). No existing mathematical, formal or production
source, runtime input, README or public status table was changed.
