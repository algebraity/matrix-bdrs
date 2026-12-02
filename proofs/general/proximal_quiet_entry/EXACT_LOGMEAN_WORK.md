# Exact logmean and latent-information work for every positive matrix

Root, 2026-11-17 UTC. Complete actual-history derivation BEFORE use.
This extends the exact logmean presentation from the heterogeneous
family to EVERY finite positive kernel and arbitrary positive targets.
It uses the already proved rank-free Fenchel construction, not an
inverse of the output map. It also permits an arbitrary FIXED nonnegative
splitting of the original kernel. No convergence or signed-transport
absorption is claimed, and no code or parameter evaluation is used.

## 1. Rank-free fixed potential and honest physical indices

Let K>0 have finite nonempty row/column sets. Normalize the ORIGINAL
positive equal-total targets to probabilities r,c. Write N for the
column count and Pi for the Euclidean mean-zero projection. Let

    Q_(n+1)=S_K(Q_n^2/Q_(n-1)), n>=1,
    S_K(z)=c/[K^T(r/(Kz))], u_n=Pi log Q_n.

Both starting profiles are arbitrary positive. At each actual update
define its actual intermediate column probability

    p_(n+1)=nu(2u_n-u_(n-1)),
    nu_j(x)=exp(x_j)*sum_i r_i*Kij/(K exp(x))_i.

The existing rank-free source
`proofs/general/two_reversible_row_metrics/RANK_FREE_FIXED_TARGET_SLOW_WORK.md`
proves, for

    F(x)=sum_i r_i log(sum_j Kij exp(x_j)),
    H(p)=KL(p||c), Psi(p)=Fstar(p)-H(p),

that bareLog=grad Fstar is a global smooth inverse of nu on the
positive simplex, Psi is smooth convex, and

    u_n=grad Psi(p_n), n>=2.

Strict convexity of Psi is NOT needed. Its conjugate defines a
finite nonnegative convex potential on the ENTIRE mean-zero space:

    P(u)=Psi(c)+Psi^*(u)-c dot u,
    P(grad Psi(p))=D_Psi(c,p).

The actual p-c is a selected SUBGRADIENT of P at u=gradPsi(p).
No unique marginal is assigned to an output by inversion. The first
defined physical marginal is p2. Thus set

    v_n=u_n-u_(n-1), n>=3,
    g_(n+1)=Pi log(p_(n+1)/c), n>=3.

The literal update and the Fenchel expansion give exactly

    v_(n+1)-v_n=-g_(n+1),                         (1)
    P(u_(n+1))-P(u_n)
      =(p_(n+1)-c) dot v_(n+1)-D_Psi(p_(n+1),p_n). (2)

Equations(1),(2) are valid even when Psi is degenerate or P is
nondifferentiable. They refer only to actual bare-input marginals.

## 2. A positive exact mass and the unchanged physical entropy

For x,y>0 let LM(x,y) be their logarithmic mean, extended by
LM(x,x)=x. At EACH actual p_n define

    ell_n,j=LM(c_j,p_n,j), s_n=sum_j ell_n,j,
    M_n=diag(ell_n)-ell_n*ell_n^T/s_n.

The integral LM(x,y)=integral_0^1 x^(1-t)y^t dt gives positivity
and LM(x,y)<=(x+y)/2. Thus s_n<=1. Also

    h^T M_n h=min_b sum_j ell_n,j*(h_j-b)^2.

Hence M_n kills constants, is positive on the mean-zero plane,
and satisfies0<=M_n<=Id/2. For the last bound use
M_n=s_n*Cov(ell_n/s_n) and the pairwise variance estimate
Cov(mu)<=Id/2 for every probability mu. This needs no kernel rank.

Put J_n=Jeff(c,p_n)=KL(c||p_n)+KL(p_n||c). Since
ell_n,j*log(p_n,j/c_j)=p_n,j-c_j and both totals are one,

    M_n*Pi log(p_n/c)=p_n-c,
    [Pi log(p_n/c)]^T M_n[Pi log(p_n/c)]=J_n.       (3)

All equal-coordinate cases are included by the definition of LM.
There is no free or independently selected metric. In particular
M_(n+1)*(v_(n+1)-v_n)=c-p_(n+1) by(1).

## 3. Universal exact finite work, including signed mass transport

For n>=3 define the ACTUAL nonnegative energy

    E_n=P(u_n)+(1/2)*v_n^T M_n v_n,
    DP_n=D_Psi(p_(n+1),p_n),
    L_n=J_(n+1)/2+DP_n>=0,
    T_n=(1/2)*v_n^T[M_(n+1)-M_n]v_n.

Substitute(3) into(2) and polarize with the symmetric M_(n+1):

    E_(n+1)-E_n=T_n-L_n.                         (4)

Indeed vnext^T Mnext(vnext-v) equals one half of the difference
of the two Mnext kinetic squares plus the acceleration square.
The acceleration square is EXACTLY J_(n+1). The remaining old-
velocity mass change is exactly T_n, with its displayed sign.

For every fixed physical K,r,c there is a finite Emax with
0<=E_n<=Emax for ALL n>=3 and all positive starting pairs. Every
ordinary output has the uniform positive component-ratio bounds

    (c_j/c_k)*min_i(Kik/Kij)
      <=Q_j/Q_k<=(c_j/c_k)*max_i(Kik/Kij).

Thus u_n for n>=2 and v_n for n>=3 lie in fixed compact sets.
The potential P is finite convex on the entire finite-dimensional
space, so is continuous and bounded on that compact set. The
uniform upper bound M_n<=Id/2 bounds the kinetic. No lower
eigenvalue of HessPsi or inverse of gradPsi is used here.

Consequently every honest finite block3<=e<=T has the exact
bounded-endpoint identity

    sum_(n=e)^T [L_n-T_n]=E_e-E_(T+1),
    abs(sum [L_n-T_n])<=Emax.                     (5)

This is a SIGNED identity. Compactness does not bound sum L_n or
sum T_n separately, and it gives no sign to their time variation.

## 4. The paid position term is physical conditional information

For any interior marginal p use its SAME bareLog(p) and define

    J^p_ij=r_i*Kij*exp(bareLog_j(p))
                              /(K exp(bareLog(p)))_i.

Every row marginal is the ORIGINAL r and every column marginal
is p. The log coupling ratio is the bare-log difference at j minus
the log row-denominator difference at i. Summing proves
KL(J^q||J^p)=D_Fstar(q,p), without any matrix-rank assumption.
Subtracting KL(q||p) and using the finite chain rule gives

    D_Psi(q,p)=sum_j q_j KL(J^q_(.|j)||J^p_(.|j)). (6)

In(4), q=p_(n+1) and p=p_n: the NEXT marginal supplies the column
weight. Thus DP_n is the same positive physical conditional loss
already counted in L_n, not an extra reserve added to it.

Now split the FIXED original kernel as any finite sum

    K=sum_l K_l, K_l>=0,
    Jtilde^p_(i,l,j)=r_i*(K_l)ij*exp(bareLog_j(p))
                                  /(K exp(bareLog(p)))_i.

The posterior l|(i,j) is (K_l)ij/Kij, independent of p, so lifting
does not change the joint KL. Permanently zero component supports
are omitted in conditional expressions. The chain rule then splits
(6) into nonnegative latent-weight and conditional-row divergences.
If eta^p_(i,l)=sum_j Jtilde^p_(i,l,j), marginalization gives

    KL(eta^q||eta^p)<=D_Psi(q,p)+KL(q||p).       (7)

These changing component rows are NOT fixed targets. No K_l is
declared to have generated an actual predecessor or its own orbit.
This permits, for example, a fixed PATH-plus-remainder splitting
of a positive kernel without substituting the PATH dynamics.

## 5. Three-column specialization and the remaining general obligation

For EXACTLY THREE columns and uniform c, the complete scalar proof
in `root-three-label-time-marginal-entropy-budget.md` gives

    KL(q||p)<=4*[Jeff(c,p)+Jeff(c,q)].

Put eta_n=eta^(p_n). At the actual indices in(4),(7) this yields

    KL(eta_(n+1)||eta_n)<=DP_n+4*(J_(n+1)+J_n),
    sum_(n=e)^T KL(eta_(n+1)||eta_n)
      <=16*sum_(n=e)^T L_n+4*J_e-4*J_(T+1).    (8)

Thus the coefficient16 information budget applies to EVERY positive
m-by-3 kernel with uniform column target, regardless of row targets,
rank, symmetry or diagonal pattern. The exact work identity(4) and
conditional identification(6),(7) hold for arbitrary finite shapes
and arbitrary positive targets. The one-column case is the zero-
dimensional identity, with all displayed losses and velocities zero.

Neither(4) nor(8) pays the signed T_n. No domination by the latent
variation with coefficient below1/16 is proved or assumed. The
remaining absorption problem is genuinely the general actual
matrix problem, not a property inferred from a symmetric or PSD
representative. No global convergence, all-start entry, additional
loss counted twice, periodic counterexample, formal certificate,
solver/numerical process or frozen-source/README edit is claimed.
