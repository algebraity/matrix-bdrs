# Complete actual delayed-trace convergence implementation route

Agent3, 2026-11-17 UTC. This is a complete mathematical and installed-API
route BEFORE new Lean implementation. The input is the fully reviewed
six-section proof35135063. The final theorem has only original positivity,
uniform targets, a positive common total, a positive original auxiliary,
and the explicit entrywise coefficient inequalities below. Curvature,
storage, finite entry, future slow velocities and a supplied cumulative
history are NOT final premises. All closed153 files and the universal
produced-payment26-file package de301678 remain unchanged.

## 1. Exact final input and theorem scope

Use Index=Fin3. For an arbitrary strictly positive original H set

    Kij=Hij/Hii,  alpha=min_(i!=j)Kij,
    beta=max_(i!=j)Kij, chi=beta^2/alpha,
    tau=1/65536, B=log(1/alpha),
    N=Nat.ceil(2048*sqrt3*B)+1,
    d=min(1/[4096*(N+1)],tau/1536,1/16).

The minimum/maximum may be implemented as the literal six-entry finite
minimum/maximum. Prove their attainment, positivity and all six bounds.
The complete numerical criterion is

    chi<1/82944, beta<=tau/1152,
    4chi<=d^2/(288*N).                            (1)

Since alpha<=beta and chi>=beta, (1) derives 0<alpha<=beta<1,
B>0, N>=1 and d>0. In particular EVERY entry of K lies in[alpha,1].
No separate upper bound, fixed-pattern parameterization or computed
epsilon threshold is supplied. The optional fixed-coefficient
small-epsilon nonvacuity corollary is not needed for the pointwise top.

For r=c=(C/3,C/3,C/3), C>0, and arbitrary v>0, the final actual original
top must produce positive factors a,b of the SAME H, convergence of
((bdrsStep r c)^[n](H,v)).1 to a_i*H_ij*b_j, and BOTH original margins
C/3. There is no rank or symmetry restriction. This is a sufficient
pointwise class, not unrestricted positive3x3 convergence.

## 2. Frozen interfaces, raw histories, and the exact indices

Reuse the complete de301678 produced-payment package. Its literal
definitions are ordinaryK=S_K with raw ones, rowProb=A, mass=nu_raw,
bare(q,p)=q^2/p, uniformKL(nu)=-(1/3)sum lognu and kineticLog=logJ0.
Reuse exact product-KL, positivity and original construction; do not
modify them or replace their normalization by a different entropy.

For a positive cumulative history Q use the raw recurrence

    Q(k+2)=ordinaryK(extrap Q k),
    extrap Q k=Q(k+1)^2/Qk.

Do NOT independently renormalize the raw Q inside trace identities.
Centered logarithms are a separate projective representation used for
the energy and compactness. The complete trace index convention is:

| Trace index k>=0 | Paper notation | Original time |
| --- | --- | --- |
| current Q(k+2), previous Q(k+1) | current Q_n, n=k+2 | t=n-1=k+1 |
| extrap Q k | previous bare input z_(n-1) | preceding output input |
| R=Q(k+2)/Q(k+1) | R_n | literal original auxiliary v_t |
| extrap Q(k+1) | current bare input z_n | literal original entropy at t |

Thus trace payment is available from original time1. The detector starts
at paper n>=3, when BOTH current and previous cumulative profiles have
been produced. Every omitted prefix is finite and derived explicitly.

For the original H, original_has_recurrence constructs Q0=1/v,Q1=ones
and the SAME seed(H,v). Common C/3 scaling cancels. Row normalization
preserves rowProb and ordinary response for EVERY positive input, so this
same Q is also the raw K recurrence. This will be proved, not assumed.

## 3. Complete finite physical probability and curvature layer

Work first with arbitrary diag-one K satisfying the entry bounds. On
EuclideanSpace R Index, with its actual L2 inner product, define

    P x=x-mean(x)*ones,
    V(x)=sum_i log(sum_j Kij*exp(xj))-sum_i xi,
    G(x)=massK(exp x)-ones.

The mean-zero plane E is closed. P is the orthogonal projection onto E
and has operator norm<=1. V and G are invariant under adding constants,
V>=0 because Kii=1, and G takes values in E. Prove actual C2 regularity
from finite sums, exp, log and the everywhere positive row denominators.
Identify the FULL Frechet derivative, not only directional derivatives:

    HasGradientAt V G(x) x,
    DG(x)[h]=sum_i Cov(rowProbK(exp x)_i) h.       (2)

Finite component differentiation or the existing positive physical C1
operations provide these identities. Each covariance is symmetric PSD.
It is strictly positive on a nonconstant h because EVERY row has full
support. Thus G has at most one zero on E: along any nonconstant segment,
the scalar derivative of <G(x+t*h),h> is strictly positive. This proves
stationary uniqueness without supplying a scaling fixed point.

The explicit curvature proof17ce is now derived from the actual input:
retain diagonals and off-edges whose actual probability is >=eta,
eta=1/288. A retained distinct two-edge path i->j->l would give

    Aij*Ajl=(Kij*Kjl/Kil)*Ail*Ajj<=chi<eta^2,

contradicting its two lower bounds. An opposite pair is impossible by
Aij*Aji=Kij*Kji*Aii*Ajj<=beta^2<=chi<eta^2. The six-edge graph is
therefore one of13 identity/wall/fork/star supports. Prove this finite
classification exhaustively on Fin3; no external graph claim is a field.

Discarded row mass e_i<2eta. Its retained renormalization has exact L1
distance2e_i<4eta. For probability rows p,q, derive

    ||Cov(p)-Cov(q)||op<=3||p-q||1.

This follows from diag(p-q) and
pp^T-qq^T=(p-q)p^T+q(p-q)^T, with ||p||2,||q||2<=1.
One may instead prove the corresponding scalar quadratic bound for all
h and obtain the operator bound by finite Hilbert duality. Both are
exact finite inequalities, not coordinatewise bounds with a lost factor.

Each retained support has covariance<=3/4 I: deterministic rows give0,
one arbitrary probability row has covariance<=1/2 I, and two distinct
binary edges sharing a head give one quarter of a path Laplacian. Prove
the exact identity

    3||h||^2-[(h0-h1)^2+(h0-h2)^2]
       =[(h0+2h1)^2+(h0+2h2)^2]/2>=0.

The universal one-row1/2 bound can be proved without a max/min API:
Var_p(h)=sum_(j<l)p_j*p_l*(hj-hl)^2
<=2sum_j p_j*(1-p_j)*hj^2<=||h||^2/2.
Three covariance errors total<=36eta=1/8. Consequently derive

    0<=DG(x)<=7/8 I on ALL ambient R3,
    <h,DG(x)h>>0 for nonzero h in E.             (3)

The constant direction has derivative0. Covariance Cauchy-Schwarz or
the symmetric PSD operator bound proves ||DG||op<=7/8. The installed
global convex MVT then gives the actual gradient Lipschitz constant7/8.
Integrating (2)--(3) along a segment gives BOTH the convex support bound
and the upper smoothness bound for V, with coefficient7/16. No curvature
field remains when these helpers are applied to K.

## 4. Global inverse and SAME W without a Fenchel/IFT dependency

For each x in ambient R3 the actual map z->x+G(z) is a7/8 contraction.
Use ContractingWith.fixedPoint on this complete nonempty Euclidean
space and derive its unique point Y(x):

    Y(x)-G(Y(x))=x, ||Y(x)-Y(x')||<=8||x-x'||.

The two-sided inverse of U=id-G is derived by uniqueness. No inverse
of K, constrained image, differentiable inverse theorem or supplied
inverse function is needed. Y preserves the mean of x because sumG=0.
Define the global SAME physical storage

    W(x)=V(Y(x))-||Y(x)-x||^2/2,
    h(x)=G(Y(x))=Y(x)-x.

The upper smoothness inequality at Y(x), whose gradient is Y(x)-x,
gives for every z

    V(z)-||z-x||^2/2
      <=W(x)-(1/16)||z-Y(x)||^2.                 (4)

Thus W is exactly the physical supremum in the reviewed papers. Testing
z=x gives W>=V>=0. Testing x-G(x)/(7/8) in the nonnegative potential
gives ||G(x)||^2<=2*(7/8)*V(x). Completing the upper quadratic square
then gives W<=8V. Y Lipschitz yields global continuity of W and h.

No derivative of Y or W is required for the energy proof. The translated
candidate z=Y(x)+(x'-x) in the maximum at x', plus the convex support
inequality for V at Y(x), gives

    W(x')>=W(x)+<h(x),x'-x>.

Swapping endpoints gives W(x')-W(x)<=<h(x'),x'-x>. These are the exact
global convex support inequalities used below. They also prove convexity
of W, equivalently by writing W(x)=sup_u[V(x+u)-||u||^2/2]. No smooth
conjugate or domain hypothesis is silently imported. Properness on E
may be proved separately; compactness below uses the actual absorber.

## 5. Softmax and the actual all-position slow-step inequality

For a mean-zero g set d0(g)=3softmax(g)-ones. A probability covariance
has operator norm<=1/2. Differentiating it gives

    DCp[u]=diag(p')-p'p^T-p(p')^T,
    p'=Cp*u, ||DCp[u]||op<=3||u||/2.

Therefore Dd0 is globally9/2-Lipschitz. Since d0(0)=0 and its derivative
at0 is P, the one-segment Taylor/FTC integral gives

    ||d0(g)-g||<=9||g||^2/4, g in E.             (5)

All functions here are finite smooth softmax expressions. The vector
FTC and integral of t on[0,1] prove the factor1/2 explicitly; no sampled
Taylor bound or dimension-dependent coordinate estimate is substituted.

For an ACTUAL centered bare z let g=P log(massK(exp z)). Exact total3
gives softmax(g)=mass/3, so G(z)=d0(g). The actual centered output is
xnext=z-g. Since U(z)=xnext-(d0(g)-g), the global inverse estimate gives

    ||h(xnext)-g||=||Y(xnext)-z||<=18||g||^2.     (6)

For current centered x, previous y, v=x-y and bare z=x+v, actual
vnext=v-g. Define Epair(x,y)=W(x)+||x-y||^2/2. The endpoint support
inequality for W and the EXACT kinetic expansion give

    Epair(next)-Epair(current)
      <=-||g||^2/2+<h(xnext)-g,vnext>
      <=-(1/2-18||vnext||)*||g||^2.              (7)

Thus every actual step with ||vnext||<=1/72 pays ||g||^2/4. It does not
assert all-step descent before deriving this premise. The actual map is
not replaced by U or by a gradient step.

## 6. Derived invariant terminal and whole-tail completion

Suppose Epair(x,y)<=tau. Nonnegativity and W>=V imply

    ||v||<=1/128, V(x)<=Epair,
    each physical row off-sum at x<=exp(Epair)-1<=2Epair.

Since exp(2||v||)<=2, each bare off-sum is<=4Epair. Direct positive
posterior estimates give1-4Epair<=nu_j<=1+8Epair. Elementary guarded
logarithm inequalities then give |lognu_j|<=8Epair, and orthogonal
projection gives ||g||<=8sqrt3 Epair<=16Epair. Consequently

    ||vnext||<=1/128+16tau=33/4096<1/72.

Equation(7) now DERIVES forward invariance of Epair<=tau and the exact
force-square loss there. No eventual-slow hypothesis remains.

To finish whole tails without an unproved global fixed point, use the
actual compact produced-position absorber from Section9 below. Its
product intersected with the closed terminal set is compact and forward
invariant. Epair and the actual pair map are continuous. One-step loss
may vanish at a nonfixed pair with zero current force; do NOT invoke a
strict-one-step compact theorem with a false premise. Instead derive

    Epair(p)-Epair(F^2 p)>=
       [||g(p)||^2+||g(Fp)||^2]/4.

If both forces vanish, their two bare inputs are stationary points of
V in E. The strict stationary uniqueness proved in Section3 forces the
two bare inputs equal, then x=y and Fp=p. Two fixed pairs are likewise
equal. A compact cluster point exists; monotone nonnegative energy makes
the two-step energy drop tend to0. By continuity that cluster point is
a fixed pair. Every cluster point is that same point, hence the WHOLE
pair history converges. The installed compact mapClusterPt APIs derive
existence and convergence. No supplied star, summability or periodic/
aperiodic classification is needed. This is a new explicit two-step
variant of the old compact-descent helper, not a change to its bytes.

## 7. Actual all-input cycle cancellation and force detection

For ANY positive input use the SAME off-posterior flow f_ij=Aij, i!=j.
Its divergence is nu-ones. Actual simple-cycle product identities give
two-cycle products<=beta^2 and triangle products<=beta^3. Subtract the
three opposite-pair minima, then any remaining directed-triangle minimum.
Each pair removes at most2beta, the triangle at most3beta. The resulting
acyclic nonnegative flow admits one of the six literal topological label
orders with levels0,1,2. Summing level*divergence proves its total mass
<=||nu-ones||1. Restoring removed mass proves

    Eoff<=||nu-ones||1+9beta.                     (8)

Every min/product bound and the finite ordering is proved in Lean. This
is not an independently chosen stochastic-channel assertion. It uses
no selected graph along time and no support-switch bookkeeping.

When ||g||<=d, osc(lognu)=osc(g)<=2d. The raw total3 implies the raw
logarithms straddle0, so ||nu-ones||1<=3(exp(2d)-1)<=12d. Hence
Eoff<=12d+9beta<=tau/64. Direct division by the positive diagonal
posterior gives sum of bare off/diagonal ratios<=2Eoff. Actual output
ratios change by factors exp(g_i-g_j)<=2, so

    W(xnext)<=8V(xnext)<=32Eoff
                <=384d+288beta<=tau/2.           (9)

For a whole block of N forces<=d, exact finite kinematic summation yields

    x_(n+N)-x_n=N*v_n-sum_(k=0)^(N-1)(N-k)*g_(n+k),
    ||v_(n+1)||<=2sqrt3*B/N+(N+1)d
                         <=5/4096<1/256.         (10)

Both endpoint positions in(10) are actual produced positions; their norm
bound is derived, not postulated. Combining(9)--(10) forces the FIRST
output into Epair<=tau. This is a finite future-block implication, not
a runtime first-hit prediction.

## 8. Entropy floor, exact delayed trace, and finite error payment

If a positive raw-total3 nu has a log-ratio gap>=c>0, the selected pair
with sum S has product<=S^2/(exp c+2+exp(-c)). The exact identity

    4-S^2*(3-S)=(S-2)^2*(S+1)>=0

gives product_j nu_j<=4/(exp c+2+exp(-c)), hence

    uniformKL(nu)>=(1/3)log[(exp c+2+exp(-c))/4].

The inequalities exp c+exp(-c)>=2+c^2 and log(1+u)>=u/2 on[0,1]
then give KL>=c^2/24 for0<c<=1. Since g has mean0,
||g||<=sqrt3*osc(g). Any block avoiding the terminal therefore has
one force>d and total nonnegative KL at least d^2/72. All constants and
logarithm denominators are guarded; no Pinsker citation is required.

For trace index k in Section2 put w=1/(K*extrapQk), D=K^T*w and
current=Q(k+2)=1/D. Define

    R=current/Q(k+1), T=sumR,
    A_k=sum_j1/[Q(k+1)_j*w_j]=sum_jRj*Dj/wj,
    Gamma_k=log A_k-(1/3)sum logRj.

All terms are positive. Kii=1 gives D>=w, hence A>=T and Gamma>=log3
by the frozen kinetic lower bound. Let O=K-I, f=O^T*w, g2=(O^T)^2*w.
The next actual bare input is current*R, so finite sum interchange gives
A_(k+1)=sumRj*(1+(O^T*D)_j/Dj). Expanding D=w+f proves EXACTLY

    A_(k+1)-A_k=sum_j Rj/(wj*Dj)*(wj*g2_j-fj^2). (11)

The signed negative square is retained through the identity. Since every
K entry lies in[alpha,1], the actual w has wi/wj<=1/alpha. Every row of
O^T has at most two off-entries<=beta, giving g2_j<=4chi*wj. Dropping
ONLY -fj^2 in(11) now derives A_next<=(1+4chi)A. The frozen exact
same-input product-KL law gives

    Gamma_k-Gamma_(k+1)
      >=KL(massK(extrapQ(k+1)))-log(1+4chi)
      >=KL(massK(extrapQ(k+1)))-4chi.            (12)

This storage is defined on the actual delayed history. Its lower bound
does not require continuity or a memoryless pair representation. No
infinite fixed error is discarded. On any N-block avoiding the terminal,
(12), KL>=0 and (1) imply a drop>=d^2/288. Arbitrarily many such blocks
contradict Gamma>=log3. A finite integer chosen larger than
288*(Gamma_start-log3)/d^2 makes this contradiction explicit. Thus EVERY
positive actual pair enters the terminal after a finite derived prefix.
Section6 completes its entire projective history.

## 9. Actual absorber, original trace and SAME-original completion

For any produced Q=S_K(z), the ratio Qj/Ql is a positive weighted
average of row ratios K_i,l/K_i,j. Entries in[alpha,1] give every ratio
in[alpha,1/alpha], so the centered log position has oscillation<=B and
norm<=sqrt3 B. This holds for EVERY positive input z. Therefore after
two productions both centered coordinates of the actual pair belong to
the fixed compact box used in Sections6--7. The bare inputs on that
tail are compact too. No orbit-dependent bound is supplied.

The exact original construction from H and v in Section2 supplies all
raw Q. At original time t=k+1 the old R3 identity gives

    originalAux_t,j=Rj,
    originalX_t,jj=(C/3)*Hjj*Q(k+2)_j/(H*extrapQk)_j
                 =(C/3)*Q(k+2)_j*wj.

Thus the actual delayed storage also has the literal ORIGINAL formula

    Gamma_k=log[(C/3)*sum_j originalAux_t,j/originalX_t,jj]
                    -(1/3)sum_j log originalAux_t,j.          (13)

It is not a fabricated past. The frozen original entropy identity and
row-normalization invariance identify its KL in(12) with the normalized
literal original relative entropy at that SAME t. Equations(11)--(13)
and positivity are derived, not final original-top premises.

Whole centered-log convergence to a mean-zero xstar gives positive
anchored ratios u_j=exp(xstar_j-xstar_0) by continuous exp. Apply the
frozen R1_original DIRECTLY with original H, original targets C/3,
the constructed Q and SAME seed(H,v). The recurrence for H is retained
from original_has_recurrence; only its convergence proof used normalized
K. R1_original supplies the actual fixed response, both original margins
and entire original matrix convergence, including the finite prefix.
Its scaled output has positive factors (C/3)/(H*u)_i and u_j. No
separate universal scalar-transfer premise or limit-row normalization
is supplied. This direct use also avoids an unnecessary new gauge
equivalence assumption on the whole original matrix orbit.

## 10. Installed APIs and implementation boundaries

The following installed API bodies/types have been inspected directly:

* Mathlib.Topology.MetricSpace.Contracting: ContractingWith.fixedPoint,
  fixedPoint_isFixedPt, fixedPoint_unique and dist_le_of_fixedPoint.
  EuclideanSpace is complete/nonempty; rational7/8<1 and the actual
  Lipschitz proof discharge every metric hypothesis.
* Mathlib.Analysis.Calculus.MeanValue: the global
  lipschitzWith_of_nnnorm_fderiv_le and convex segment MVT require full
  differentiability and an operator bound. Section3 derives both from
  the literal finite Hessian. No directional-only inference is used.
* Mathlib.Analysis.Calculus.Gradient.Basic: HasGradientAt is exactly
  HasFDerivAt with InnerProductSpace.toDual; its equivalence/uniqueness
  and fderiv_apply connect finite coordinate calculations to gradients.
* Mathlib.Analysis.InnerProductSpace.PiL2: EuclideanSpace.real_norm_sq_eq
  exposes the actual sum of squares. The ordinary function-Pi norm is
  not silently identified with L2; explicit continuous linear coordinate
  conversions or direct Euclidean components are used throughout.
* intervalIntegral.integral_eq_sub_of_hasDerivAt requires derivatives
  on the whole closed segment and interval-integrability of the finite
  continuous derivative. norm_integral_le_of_norm_le preserves the
  variable linear-in-t majorant for the Taylor factor1/2 in Section5.
* IsCompact.exists_mapClusterPt and
  IsCompact.tendsto_nhds_of_unique_mapClusterPt give the actual compact
  terminal completion. The two-step zero-loss argument supplies the
  unique cluster point; a strict-one-step hypothesis is not claimed.
* ProjectiveReduction.original_has_recurrence, R3_orbit, R1_original,
  normalize and scaledOutput are the actual original interfaces. Their
  positivity, equality of prescribed totals, exact seed and positive
  profile limit hypotheses are all explicitly derived in Section9.

Prospective NEW files, outside all frozen source families, separate:
literal parameters/centering; finite probability covariance; actual
potential derivatives; active-edge classification; explicit curvature;
Banach inverse/storage; softmax remainder; actual slow-step/terminal;
cycle cancellation; detector/entropy gap; signed trace/physical trace;
finite-block entry; compact terminal convergence; final original client.
Intermediate generic convex/storage/finite-block helpers may have
explicit assumptions, but the final actual criterion top constructs
and proves every one of them for the actual K and actual original Q.

Before any new Lean source, root/Agent2/Agent4 full mathematical and
installed-API reviews of this route must close. Then implement in a NEW
lean/3x3/diagonal_trace_convergence namespace with one compiler at a time.
Freeze the complete true custom-import closure and every before-use
source pin. Require all-body semantic reviews, every named top with
exactly the standard3 axioms, and two independent whole-closure canonical
empty-project-cache rebuilds. No Python runtime PASS, numerical sample,
solver claim, earlier restricted theorem or currently analytic-only
paper is accepted as a Lean axiom. The final criterion remains formal
pending until that complete physical/original closure is finished.
