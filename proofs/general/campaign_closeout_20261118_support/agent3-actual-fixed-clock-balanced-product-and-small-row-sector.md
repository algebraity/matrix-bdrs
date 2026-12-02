# The actual fixed clock has an original-r balanced product and a small-row sector

Agent3, 2026-11-18 UTC. Complete private derivation BEFORE use.
Agent3 found the literal balanced-product occurrence for original
uniform rows; Root independently supplied the fixed-beta extension
to arbitrary original targets. Agent4 supplied the reversible-pair
extraction for the strict sector margin. This ONE body proves the
all-target occurrence, an elementary cycle sector estimate, and the
complete finite polarization. Both the second symmetric work and
moving-metric transport remain. No cumulative sign, new descending
energy, uniformization or convergence theorem is claimed. No native
mathematical program, numerical, solver, CAS or compiler is used.

## 1. The same actual original history and one fixed scalar clock

Let K>0 have m finite positive rows and N finite positive columns.
Let r,c be the ORIGINAL positive probability targets, with common
total one, and keep every original positive cumulative start. Use

    z_n=Q_n^2/Q_(n-1), a_n=r/(Kz_n),
    y_n=Q_(n+1)=c/(K^T a_n),
    J_n=diag(a_n)Kdiag(z_n)=diag(r)pi_n=A_n diag(p_n).

Use honest n>=4. Let astar be the already derived original balanced
row factor. Define the actual stationary-relative row direction,
incoming row increment, raw inverse velocity and column velocity

    x_n=Pi0 log(a_n/astar), w_n=x_n-x_(n-1),
    R_n=a_(n-1)/a_n,
    q_n=R_n/(E_r R_n)=exp(-w_n)/(E_r exp(-w_n)),
    v_n=log y_n-log y_(n-1).

Pi0 removes the unweighted row mean. Raw R scales are not bounded.
All original r factors and normalizations below remain explicit.
For the ORIGINAL row-log potential, shifted to its minimum, put

    U(x)=sum_j c_j log(K^T[astar expx])_j-r dot x-constant,
    U(0)=0, U>=0,
    f_n=grad U(x_n)=A_n c-r,
    G_n=A_n diag(c) A_n^T,
    Ac(v)=log E_c exp(v)-E_c v>=0.

At any ordinary row-log point x write

    A_i^j(x)=astar_i exp(x_i)Kij/(K^T[astar expx])_j.

These are positive column probabilities; they need not be produced
by an intermediate matrix iterate. Direct differentiation gives

    Hess U(x)=sum_j c_j Cov(A^j(x)).              (1)

The literal update gives exp(v_n)=A_n^T R_n and

    diag(r)R_(n+1)=G_n R_n,
    lambda_n=E_r R_(n+1)/E_r R_n=1+f_n dot q_n>0.

For example z_(n+1)=y_n exp(v_n); substituting this in a_(n+1)
proves the row law. Summing it gives E_r R_(n+1)=E_c exp(v_n).
The previous instance gives E_r R_n=E_c exp(v_(n-1)). The true
acceleration v_n-v_(n-1)=-log(p_n/c) therefore proves exactly

    KL(c||p_n)+Ac(v_n)-Ac(v_(n-1))=log lambda_n.

Let ell(1-lambda)=lambda-1-log lambda>=0. Thus

    KL(c||p_n)+Delta Ac_n+ell(1-lambda_n)=f_n dot q_n.

Fix ONCE two constants satisfying

    0<alpha<4rmin, 0<beta<4rmin,
    rmin=min_i r_i>0.                            (2)

They change a work representation and its fixed storage coefficient,
not the algorithm, row targets or iteration step. If compatibility
with the already proved fully inward payment316 is desired, one
may also choose beta<=2rmin. No time derivative of alpha or beta
will occur. For the genuine ordinary U Bregman put

    DU_n=D_U(x_(n-1),x_n)>=0,
    U(x_n)-U(x_(n-1))+DU_n=f_n dot w_n.

Multiply the scalar clock by beta and add this identity. Since
f_n dot ones=0, the exact EVERY-step fixed-clock work is

    Delta Gbeta_n+Cbeta_n
         =f_n dot[w_n+beta(q_n-ones)],
    Gbeta_n=U(x_n)+beta Ac(v_n),
    Cbeta_n=beta KL(c||p_n)+DU_n+beta ell(1-lambda_n)>=0. (3)

This is the literal316 identity with its original raw clock. It
does not identify Cbeta with a new copy of canonical information.

## 2. Two actual radial secants are reversible original-r stochastic maps

For a real row vector w let

    P_w(t)=r exp(-t w)/(E_r exp(-t w)), 0<=t<=1,
    Lx(x)=integral_0^1 Hess U(t x)dt,
    Lw(w)=integral_0^1 Cov(P_w(t))dt,
    Dr=diag(r).

Both matrices are symmetric complete-edge positive Laplacians:
off-diagonal entries are strictly negative, row sums are zero, and
their quadratic forms are positive on the constant-perpendicular
plane. These facts follow from the displayed positive covariances.
They hold at every ordinary rank and for proportional row directions.

Since grad U(0)=0, ordinary finite differentiation gives

    f_n=Lx(x_n)x_n.

Also Jminus_r(w)=log E_r exp(-w)+E_r w has gradient r-P_w(1),
gradient zero at0, and Hessian Cov(P_w(1)). Therefore

    r-P_w(1)=Lw(w)w,
    q(w)-ones=-Dr^(-1)Lw(w)w.                  (4)

The path t w is only an exact velocity-function secant. Likewise
the path t x is an ordinary U secant. Neither path is assigned an
algorithmic history or a free target.

For every positive categorical probability p,

    Cov(p)_ii=p_i(1-p_i)<=1/4.

Consequently Lx_ii,Lw_ii<=1/4. With the SAME fixed constants(2), set

    S_n=I-alpha Dr^(-1)Lx(x_n),
    T_n=I-beta Dr^(-1)Lw(w_n), W_n=S_n T_n.      (5)

Every off-diagonal entry of S_n,T_n is strictly positive. Their
diagonal entries satisfy the strict data-only bounds

    S_n,ii>=1-alpha/(4r_i)>0,
    T_n,ii>=1-beta/(4r_i)>0.

They are therefore entrywise POSITIVE ROW-STOCHASTIC matrices.
Furthermore Dr S_n=Dr-alpha Lx and Dr T_n=Dr-beta Lw are symmetric.
Thus S_n and T_n are reversible with the SAME stationary ORIGINAL r,

    S_n ones=T_n ones=ones,
    r^T S_n=r^T T_n=r^T.

Their generally nonreversible product is also positive stochastic
and stationary for r. Its flux

    F_n=Dr W_n                                     (6)

has row AND column margins r, exactly. No srow-to-r replacement,
derived balancing center or target-current Gram substitution is used.

Equations(4),(5) give T_n w_n=w_n+beta(q_n-ones).
Since Dr(I-S_n)=alpha Lx, the actual work in(3) has the EXACT form

    alpha f_n dot[w_n+beta(q_n-ones)]
       =x_n^T Dr(I-S_n)T_n w_n
       =x_n^T Dr[(I-W_n)-(I-T_n)]w_n.           (7)

This is an occurrence in the literal original history, rather than
only the existence of an auxiliary balanced product. In particular
the SECOND term Dr(I-T_n)=beta Lw(w_n) stays in(7).

The construction(2)--(7) is valid for ANY finite row count. Through
four rows the sector bound below has coefficient at most one; the
mere ability to choose smaller alpha,beta does not prove a threshold.

## 3. An elementary weighted-cycle sector bound

We prove the precise finite-flow statement needed for(6). Let F be
any finite nonnegative matrix with equal row and column margins d,
and put

    L=diag(d)-F, A=(L+L^T)/2, Ksk=(L-L^T)/2.

Then A is a positive edge Laplacian, Ksk is skew-symmetric and both
annihilate constants. Diagonal flux contributes nothing to either.
In particular

    u^T A u=(1/2)sum_(i,k) Fik*(u_i-u_k)^2.      (8)

The off-diagonal flux is balanced. Starting at a positive edge and
following positive outgoing edges must eventually repeat a vertex:
at a reached vertex positive incoming mass implies positive outgoing
mass by balance. The first repeated vertex gives a simple directed
cycle. Subtract its smallest edge weight from that cycle. This keeps
nonnegativity and balance and removes at least one positive edge.
Repeating terminates after at most m(m-1) cycles. Thus the original
off-diagonal flow is a finite nonnegative sum of simple directed
cycle flows of lengths k<=m. No rationality of F is needed.

For a unit directed k-cycle, ignore the coordinates outside its
vertices and let P be its cyclic shift. Its two matrices are

    Acyc=I-(P+P^T)/2, Kcyc=(P^T-P)/2.

Here is the elementary finite diagonalization. For omega=exp(2pi i/k)
the vectors (1,omega^j,...,omega^((k-1)j))/sqrt(k), j=0,...,k-1,
are orthonormal: their cross inner products are finite geometric
sums. The shift eigenvalues are omega^j, up to reversing j.
Therefore on mode j the two magnitudes are

    a_j=1-cos(2pi j/k), abs(k_j)=abs(sin(2pi j/k)).

The constant mode contributes zero. On every other mode,

    abs(k_j)/a_j=abs(cot(pi j/k))<=cot(pi/k).

Weighted Cauchy in these orthonormal coordinates proves, for real
vectors u,v as well,

    abs(u^T Kcyc v)
           <=cot(pi/k)*sqrt[(u^T Acyc u)(v^T Acyc v)].

For k=2 the skew matrix is zero and the coefficient is0 directly.
Summing the finite cycle decomposition, applying the triangle
inequality and then Cauchy to the cycle weights proves for m>=2

    abs(u^T Ksk v)<=c_m sqrt[(u^T A u)(v^T A v)],
    c_m=cot(pi/m).                              (9)

The only values needed through four ORIGINAL rows are

    c_2=0, c_3=1/sqrt(3), c_4=1.

This is a weighted-flux statement. It does not assume uniform d or
replace the original stationary r in(6). No external sector theorem
is imported.

## 4. The actual positive product has a strict compact sector margin

Apply(8),(9) to F_n=Dr W_n, whose margins are r. Write

    Aflow_n=Dr-(Dr W_n+W_n^T Dr)/2,
    Kflow_n=(W_n^T Dr-Dr W_n)/2,
    Bsym_n=Dr(I-T_n)=beta Lw(w_n)>=0.           (10)

All matrices in(10) are the actual ones from(5). The raw c-weighted
Gram G_n, a canonical logmean mass and a derived-center Gram are NOT
identified with these matrices.

For m>=2 define at this point

    theta_n=min_(i<k) 2min(F_n,ik,F_n,ki)/(F_n,ik+F_n,ki)>0.

Extract the symmetric pair flow F0_ik=F0_ki=min(F_n,ik,F_n,ki)
on each unordered off-diagonal pair. Its skew matrix is zero, and
its symmetric Laplacian A0 satisfies A0>=theta_n Aflow_n by the
edge formula(8). The remaining nonnegative flux is balanced because
the subtracted flux is symmetric. Its symmetric part is
Ares=Aflow_n-A0<=(1-theta_n)Aflow_n, and its skew is still Kflow_n.
Apply(9) to that residual flow and then the quadratic comparison:

    abs(u^T Kflow_n v)
       <=c_m(1-theta_n)
                       sqrt[(u^T Aflow_n u)(v^T Aflow_n v)]. (11)

If theta_n=1 the entire off-diagonal flow is symmetric and Kflow_n=0,
so(11) is direct. No division by1-theta_n is used.

On the honest original history, the projective row directions x_n
and increments w_n lie in fixed compact sets from the positive
original row/input bounds. Their radial secants stay in compact
ordinary domains. The displayed integrands are continuous positive
probabilities; fixed(2) supplies positive diagonal floors. Hence S,T,
W and F vary continuously on a compact set of POSITIVE matrices.
There is consequently ONE theta_*>0 with theta_n>=theta_* at every
honest index and every original start. This proves the actual bound

    abs(u^T Kflow_n v)
        <=rho_m sqrt[(u^T Aflow_n u)(v^T Aflow_n v)],
    rho_m=c_m(1-theta_*).                       (12)

For m<=4 this has rho_m<1, with rho_2=0. This is a genuine strict
sector at the actual balanced product. It is NOT a sign for(7).
The row-count coefficient is one eligible bound: some larger-row
flows or smaller chosen factors may also have a strict sector.
Nothing here asserts that a five-row flow or history must fail.

## 5. Full finite polarization retains both symmetric work and transport

Define the SAME signed symmetric matrix and actual skew area by

    M_n=Aflow_n-Bsym_n,
    Area_n=x_n^T Kflow_n w_n.                   (13)

M_n need not be positive. Equation(7) is exactly

    alpha f_n dot[w_n+beta(q_n-ones)]
                          =x_n^T M_n w_n+Area_n.

Because w_n=x_n-x_(n-1), ordinary symmetric polarization gives

    x_n^T M_n w_n
      =[x_n^T M_n x_n-x_(n-1)^T M_n x_(n-1)
                                      +w_n^T M_n w_n]/2.

For ANY honest block e<=n<T, summing with the moving M_n proves

    alpha sum_(e<=n<T) Cbeta_n
      =alpha[Gbeta_(e-1)-Gbeta_(T-1)]
       +[x_(T-1)^T M_(T-1)x_(T-1)
                            -x_(e-1)^T M_e x_(e-1)]/2
       +(1/2)sum_(e<=n<T-1) x_n^T(M_n-M_(n+1))x_n
       +(1/2)sum_(e<=n<T) w_n^T[Aflow_n-Bsym_n]w_n
       +sum_(e<=n<T) Area_n.                    (14)

The entry metric is M_e acting on x_(e-1); the exit is M_(T-1)
acting on x_(T-1). The internal transport has sign M_n-M_(n+1),
and there is no transport term when the block has one step.
These indices follow by finite cancellation; no infinite continuity
or bounded-per-return replacement is used.

The two displayed boundary expressions are uniformly bounded on
the honest compact domain. There is ONE endpoint allowance for
the whole block. Bounded M values do NOT bound its accumulated
transport. The skew area in(14) has the LEGAL same-index estimate

    abs(Area_n)<=rho_m
        sqrt[(x_n^T Aflow_n x_n)(w_n^T Aflow_n w_n)].       (15)

For example Young may replace the right side by
rho_m[delta x_n^T Aflow_n x_n+delta^(-1)w_n^T Aflow_n w_n]/2
for any fixed delta>0. Both resulting quadratic charges remain.
In particular the NEGATIVE symmetric term -w_n^T Bsym_n w_n
has not been dropped from the exact formula or counted twice.

## 6. What is now bound, and what is still required

This construction repairs a precise previous obstacle: the flow
used for a small-row sector is now balanced at ORIGINAL r and
occurs in the literal fixed-clock work. It is not the unbalanced
raw flow G_n diag(R_n), the row-normalized flow with changed column
margin, or an unused product of two physical Grams.

Nevertheless rho_m<1 alone does NOT pay(14). Its remaining actual
terms are the signed area, the symmetric difference Aflow-Bsym,
and the SAME moving-metric transport. Neither positivity nor a
sector bound removes any of them. A further three-time inequality
must compare their complete sum with the SAME positive left side.

The factor1/alpha in the unmultiplied work is real, Bsym depends on
beta, and W depends on BOTH constants. Taking alpha or beta small
does not delete these factors, produce a new budget, or create a
free strict gain for the unchanged iteration. This matters because
the stochastic representation itself exists at every finite row
count after choosing(2).

The original all-target inward316 estimate remains available when
beta<=2rmin and the observed FULL inward order holds. The outward
345 block keeps all true entries/exits. Neither fact establishes
boundedly many phases, a signed return payment or mixed-order
coverage. No fixed-current-p unit EVEN Bregman from279/361 is
identified with Aflow or Bsym, and the 403 changing axis secants
keep their actual probability metrics and cross terms.

All statements preserve original K,r,c, positive starts, auxiliary,
factors, individual margins and literal matrices. Restoring the
common total scales the same work consistently. Deficient rank,
repeated directions and one column cause no failure of the finite
formulas; for m=1 the projective state and every work term are zero
directly. No universal <=4-direction convergence, minimum-five
theorem, standalone publication, Lean extension, mathematical
execution, old-source change or README edit is claimed.
