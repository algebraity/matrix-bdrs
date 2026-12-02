# Actual weighted diagonal-dominant convergence: before-code formal route

Agent3, 2026-11-17 UTC. Complete mathematics and installed-API route
BEFORE new Lean source or compiler execution. All three independent
full route gates must close before implementation. The analytic input
is PROOF.md, SHA3b79d194, with the separately frozen uniform core and
finite inequality SHA0f21fad3/SHA18ada92a. No analytic document, runtime
status or unproved work premise is imported as a Lean axiom.

## 1. Exact data, complete first scope and final tops

Use ANY finite nonempty type I, with decidable equality supplied
classically. Let c:I->R, b,C:R satisfy

    c_i>0, sum_i c_i=1, b>=0, C>0, S=1+b>0.

All means below are with these FIXED weights:

    mean(f)=sum_i c_i*f_i,
    H_ij=c_j+b*1_(i=j), r_i=C*c_i.

The first principal theorem accepts EVERY positive cumulative history
of the literal SAME H,r,r, with its actual recurrence, and derives
normalize(j0,Q_n)->ones for ANY anchor j0. A second top constructs
the history from ANY positive original auxiliary v and proves

    ((bdrsStep r r)^[n] (H,v)).matrix -> Mstar,
    Mstar_ij=C*c_i*H_ij/S,
    left_i=C*c_i/S>0, right_j=1>0,
    Mstar_ij=left_i*H_ij*right_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=r_j.

Only the displayed finite input conditions occur in this final top.
No supplied scalar limit, energy, inverse, compact tail, entry,
velocity, entropy budget or future-history field is allowed. Both
original targets have common total C as a derived finite-sum identity.
The weights are arbitrary positive REAL numbers, without replication
or rational approximation. The proof includes b=0 and singleton I.

The same closure will derive exact positive row/column gauge clients,
the matching-target heterogeneous symmetric J+diag(beta_i) client,
and the literal uniform J+b_uniform*I client. Full ordinary rank for
b>0 is a separate derived algebraic corollary, never a premise.
Arbitrary independent targets and arbitrary positive kernels remain
outside these statements. An open-neighborhood follow-on is not part
of this first implementation; its base all-pair premise will become
available only after this actual theorem is proved.

## 2. Literal ordinary response, transpose and common target scale

Definitions in Cycle.lean are the actual rowDen, colDen and sinkhorn.
For x_i>0 put

    Z=mean(x)>0, a_i=1/(Z+b*x_i), W=mean(a)>0.

Expanding the finite sum and the diagonal gives, for ORIGINAL r=C*c,

    rowDen H x i=Z+b*x_i,
    colDen H r x j=C*c_j*(W+b*a_j),
    sinkhorn H r r x j=1/(W+b*a_j).                 (1)

Every denominator in (1) is positive. The row factor in the actual
row projection is C*c_i*a_i, and the sum defining colDen retains
H_ij, equivalently H^T*(C*c*a). H is generally nonsymmetric; replacing
the row factor by a or silently replacing H^T by H would be wrong.
Formula (1) derives exact cancellation of the common original C.
The existing generic sinkhorn_common_target_scale theorem in
TerminalCalibration.lean independently has this exact scope; the new
response proof can obtain (1) directly from its finite row/column
formulas, without importing any calibration or basin hypotheses.

For z=x/Z, mean(z)=1, put

    m_i=1+b*z_i, V=mean(1/m),
    rho_i=z_i*(V+b/m_i).

Then the SAME probability marginal at targets c is

    mu_i=c_i*rho_i, mean(rho)=1,
    sinkhorn H r r x=x/rho.                         (2)

To verify mean(rho)=1 directly, interchange the two finite sums in
sum_j x_j*colDen H c x j and cancel each positive row denominator.
This is also exactly marginal_mass_identity in ProjectiveReduction.
It is a probability identity for mu, not for rho with unweighted
counting measure. The response is homogeneous, positive and fixes
ones, since H*ones=S*ones and V(ones)=1/S.

## 3. Fixed-weight finite algebra and three Cauchy substitutions

Implement mean linearity, positivity and the elementary density
bound: y>0 and mean(y)=1 imply c_i*y_i<=1 and y_i<=1/c_i.
For ANY real f the exact full-pair variance identity is

    mean(f^2)-mean(f)^2
      =(1/2)*sum_i sum_j c_i*c_j*(f_i-f_j)^2.        (3)

It follows by expanding squares, exchanging sums and using mean(1)=1.
Full ordered pairs avoid imposing an artificial linear order on I.

Reuse the already proved arbitrary-position Gram minor theorem
BDRS.ConditionalMoments.minor_nonneg from GramMoments.lean. It assumes
only nonnegative weights, not positive positions. Its minor is
m0*m2-m1^2. For positive normalized p,z, the following substitutions
give all required weighted Cauchy estimates:

    w_i=c_i*p_i, k_i=sqrt(z_i)/p_i:
      m0=1, m1=mean(sqrt z), m2=t=mean(z/p),
      t>=mean(sqrt z)^2;

    w_i=c_i*z_i*p_i, k_i=1/p_i:
      m0=q=mean(z*p), m1=1, m2=t,
      t*q>=1;

    w_i=c_i*m_i, k_i=1/m_i:
      m0=S, m1=1, m2=V,
      V>=1/S.                                      (4)

All weights here are strictly positive. Moment rewrites use
sqrt(z_i)^2=z_i and guarded cancellation. Applying (3) to sqrt z
also shows delta_z=1-mean(sqrt z)^2>=0; positivity of its mean gives
delta_z<1. The same statements apply to rho because mean(rho)=1.
No probabilistic inequality or outside theorem is assumed.

## 4. All-real scalar square-root response, owned by root after gates

Public names in namespace BDRS.WeightedDiagonalDominant are

    sqrtResponse b V x=x*sqrt(V+b/(1+b*x^2)),
    sqrtResponseSlope b V x
      =(V+b/(1+b*x^2)^2)/sqrt(V+b/(1+b*x^2)).

For b>=0 and V>=1/S, these are C1 on ALL REAL x. Indeed

    u=1+b*x^2>=1, v=1/u in(0,1],
    D=V+b*v>=V>=1/S>0, N=V+b*v^2>0.

Thus neither the quotient nor sqrt derivative needs an endpoint or
interior qualification. HasDerivAt.sqrt requires a nonzero radicand,
which the displayed strict positivity supplies. Product, power and
quotient rules give the raw derivative

    sqrt(D)-b^2*x^2/[u^2*sqrt(D)]=N/sqrt(D),         (5)

because D*u^2-b^2*x^2=V*u^2+b. The proposed public theorem
sqrtResponse_hasDerivAt records (5), not merely an abstract slope.

No derivative in the auxiliary V is needed. Put V0=1/S and
Q(t)=S^2*(t+b*v^2)^2-(t+b*v). Direct ring identities give

    Q(V)-Q(V0)
      =(V-V0)*[S^2*(V+V0+2*b*v^2)-1],
    Q(V0)=(b/S)*[2*(S*v-1/4)^2+7/8+(b/S)*(S*v)^4]. (6)

The first bracket is >=2*S-1>=1, since V>=V0 and S>=1.
Both expressions in (6) are nonnegative. Hence S^2*N^2>=D;
positivity of S*N and sqrt(D) gives S*N>=sqrt(D), so

    sqrtResponseSlope_lower: 1/S<=sqrtResponseSlope b V x.

Actual HasDerivAt identifies deriv with this slope. The strictly
positive constant 1/S gives sqrtResponse_strictMono using the
installed strictMono_of_hasDerivAt_pos, or strictMono_of_deriv_pos.
The global mul_sub_le_image_sub_of_le_deriv then gives, for x<=y,
(y-x)/S<=h(y)-h(x). Square its two nonnegative sides and interchange
x,y when necessary. The all-real export is

    sqrtResponse_sq_gap:
      (x-y)^2/S^2 <= (h(x)-h(y))^2.                 (7)

There is no b>0 branch, strict derivative estimate or supplied
history in this helper. The only later substitutions are positive
sqrt(z_i), always with the SAME fixed V from the entire z.

## 5. Complete finite loss and equality without a strict-MVT branch

For positive densities p,z with mean(p)=mean(z)=1 define

    t=mean(z/p), q=mean(z*p),
    A=mean(z*(1+b*p)^2/p)=t+2*b+b^2*q,
    B=1+2*b+b^2*q>0,
    finiteLoss(p,z)=log(A/B)-mean(log rho).

If t>=1, A/B>=1>=1-delta_z/S^2. If t<1, (4) implies
q>1, whence B>=S^2. The numerator t-1 is NEGATIVE, so

    A/B=1+(t-1)/B
        >=1+(t-1)/S^2>=1-delta_z/S^2>0.            (8)

The last positivity follows from delta_z<1 and S>=1. This negative
numerator orientation must remain explicit in the formal algebra.

At the actual endpoints h(sqrt(z_i))=sqrt(rho_i): both sides are
nonnegative and their squares equal rho_i. Sum (7) with the positive
fixed weights c_i*c_j/2 and use (3). Thus

    delta_rho>=delta_z/S^2.

Apply finite Jensen to log at the positive sqrt(rho_i), with weights
c. Real.strictConcaveOn_log_Ioi supplies both weak and equality APIs.
After log(sqrt(rho_i))=log(rho_i)/2, obtain the FULL chain

    mean(log rho)
      <=log(mean(sqrt rho)^2)
      <=log(1-delta_z/S^2)<=log(A/B).               (9)

This proves finiteLoss>=0, equivalently A/B>=exp(mean(log rho)).
If finiteLoss=0, every inequality in (9) is equality. The FIRST
weighted log-Jensen equality, with all c_i>0, forces sqrt(rho_i)
constant. Since mean(rho)=1, rho=ones. StrictMono h in Section 4
then forces sqrt z constant, hence z=ones by mean(z)=1. Now
rho=ones and A/B=1 imply t=1. The exact nonnegative identity

    mean((p-1)^2/p)=mean(p)-2+mean(1/p)=0

forces each p_i=1, using c_i>0,p_i>0. Conversely p=z=ones gives
finiteLoss=0 by direct substitution. The SINGLE-zero theorem is
therefore valid for b=0 and a singleton without exceptions.

On the open positive p,z cone, every term defining finiteLoss is
continuous: 1+b*z_i>0, V>0, rho_i>0, A>0 and B>=1. The required
formal statement is ContinuousAt at EVERY positive pair. It does
not assert global continuity of Lean's zero-safe division/log formula.

## 6. Exact zero-based history and positive delayed trace

Use the repository's actual zero-based extrapolation throughout:

    bare_n=extrap Q n=Q_(n+1)^2/Q_n,
    sinkhorn H r r (bare_n)=Q_(n+2), n>=0.

The all-pair theorem first accepts arbitrary positive Q and this
literal equation. Its original client will DERIVE such Q. Define for
EVERY n>=0, without subtraction or fabricated negative-time states,

    a_n,i=1/rowDen H (bare_n) i,
    W_n=mean(a_n), p_n=a_n/W_n,
    z_n=bare_(n+1)/mean(bare_(n+1)),
    R_n=Q_(n+2)/Q_(n+1),
    A_n=mean[(rowDen H bare_n)/Q_(n+1)],
    Gamma_n=log(A_n)-mean(log R_n).                 (10)

These p_n,z_n,Gamma_n are paper p_(n+2),z_(n+2),Gamma_(n+2).
Every raw component and A_n,W_n is positive; both p_n,z_n have mean1.
Equation (1) gives for ALL n>=0

    Q_(n+2)=1/[W_n*(1+b*p_n)],
    A_n=mean[R_n*(b+1/p_n)].                        (11)

The trace is defined from the SAME unmodified row denominators and
raw Q ratios. No free rescaling of a_n,p_n,R_n or changing weights is
introduced in (10). Its drift below will use the CURRENT bare_(n+1).

## 7. Sharp lower storage bound using only log concavity

The analytic paper's second-derivative proof is replaced by the
following complete elementary argument, included here BEFORE code.
For a positive scalar p, two-point concavity of log at points 1,p,
with nonnegative weights 1/S,b/S summing to1, says

    log(1+b*p)-log S >= (b/S)*log p.

Hence

    log(b+1/p)>=log S-(1/S)*log p.                 (12)

The weak concavity theorem permits b/S=0, so this needs no b>0 split.
All arguments of logs are positive. Fixed-weight Jensen gives
mean(log p)<=log(mean p)=0. Taking means in (12) gives
mean(log(b+1/p))>=log S. Finally Jensen on the positive values
R_i*(b+1/p_i), together with log of a positive product, yields from
(11)

    Gamma_n>=mean(log(b+1/p_n))>=log S.             (13)

This derives a lower bound on the actual trace, not a supplied
Lyapunov field. No strict convexity or f'' theorem is needed.

## 8. Exact SAME-history trace/KL drift, with every scale retained

At index n in (10), let a=a_n,W=W_n,p=p_n and let
x=bare_(n+1),Z=mean(x),z=x/Z. Use (11), x=Q_(n+2)^2/Q_(n+1),
and the definition of a to calculate the OLD trace exactly:

    A_n=mean[x*W^2*(1+b*p)^2/(W*p)]
       =W*Z*finiteTraceA(p,z).

The NEXT trace has the SAME positive prefactor:

    A_(n+1)=mean[(H*x)/Q_(n+2)]
           =W*Z*mean[(1+b*z)*(1+b*p)]
           =W*Z*finiteTraceB(p,z).                 (14)

Here mean p=mean z=1; neither raw W nor Z is set to1. The actual
response at current x is x/rho, so

    R_(n+1)/R_n=Q_(n+3)*Q_(n+1)/Q_(n+2)^2=1/rho.

Taking positive logs and fixed weighted means, cancelling the
IDENTICAL W*Z in (14), gives for EVERY n>=0

    Gamma_(n+1)-Gamma_n=-finiteLoss(p_n,z_n).       (15)

This is the FULL signed work law. In particular the entropy term
-mean(log rho)=KL(c||mu) has the correct orientation and SAME actual
mu=c*rho. There is no separate scalar-normalization or unpaid
changing-measure remainder in (15).

By (13),(15), Gamma is antitone and bounded below. The installed
tendsto_atTop_ciInf gives its finite limit. Shift by1 and subtract:
Gamma_n-Gamma_(n+1)->0, so finiteLoss(p_n,z_n)->0. This uses actual
all-time telescoping; no summability assumption is needed.

## 9. Honest positive compact tail without a minimum-choice API

Use the conservative explicit constants

    D=sum_i 1/c_i>=1, B=1+b*D>=1, ell=B^(-3)>0.

For any positive mean-one y, y_i<=1/c_i<=D. Thus
1<=1+b*y_i<=B. Apply this to bare_n/mean(bare_n). Its actual row
reciprocal satisfies 1/(Z*B)<=a_n,i<=1/Z and W_n<=1/Z. Therefore

    p_n,i>=1/B>=ell, p_n,i<=D, ALL n>=0.

By (11), EVERY produced Q_(n+2) has each coordinate ratio in
[1/B,B]. Only when n>=1 are BOTH Q_(n+2) and Q_(n+1) produced.
For such n, bare_(n+1) has all coordinate ratios in [B^-3,B^3].
For each i, mean(bare_(n+1))<=B^3*bare_(n+1),i; hence

    z_n,i>=ell, z_n,i<=D, n>=1.                    (16)

This is the exact TWO-output prefix; no bound is applied to the
arbitrary Q0,Q1. The finite box [ell,D]^I is compact by the installed
Pi CompactIccSpace instance and isCompact_Icc. Its product intersected
with the two closed equations mean(p)=mean(z)=1 is compact. The
closed equations follow from continuity of finite weighted sums.
All points in this compact set are strictly positive because ell>0.

Apply compactness to the tail (p_(n+1),z_(n+1)). At any cluster pair
(p,z), finiteLoss is ContinuousAt there by Section5. The actual loss
limit from (15) forces finiteLoss(p,z)=0. The single-zero theorem
gives p=z=ones. The installed
IsCompact.tendsto_nhds_of_unique_mapClusterPt now gives convergence
of the WHOLE tail, and finite-shift removal gives p_n,z_n->ones.
There is no autonomous-map or global-continuity premise imposed on
this auxiliary pair; the compact-cluster proof uses only its actual
membership, local continuity and vanishing actual loss.

## 10. ALL-pair direction and anchored-log attraction

Fix ANY coordinate j0. Formula (11) gives

    Q_(n+2),i/Q_(n+2),j0
      =(1+b*p_n,j0)/(1+b*p_n,i) ->1.               (17)

The limiting denominator is S>0. Use coordinatewise finite-product
topology and remove the shift2 to obtain normalize(j0,Q_n)->ones
for EVERY positive pair and EVERY actual positive recurrence.

For an actual anchored-log pair map, use the existing genuinely
finite-generic BDRS.RankTwoNeighborhood interfaces:
every_pair_has_positive_history realizes ANY real anchored pair by
the positive exp seeds and the SAME kernel/targets;
logPairMap_iterate_history identifies all its actual iterates; and
anchoredLog_tendsto_of_profile_limit converts (17) into convergence
to (0,0). The namespace's historical rank-two name adds NO rank
assumption to these actual signatures. No high-level neighborhood,
rank-two attraction theorem or supplied scalar premise is used.

The public targets are weighted_history_profile_converges and
weighted_all_pairs_attracted. Their only dynamical argument at the
intermediate history level is the literal positive recurrence. The
real-pair top constructs it using the closed exp-seed API.

## 11. SAME original H,C*c,v and both original margins

For ANY positive original v, original_has_recurrence constructs
Q0=1/v,Q1=ones, with positivity, the exact recurrence and
seed H Q=(H,v). Formula (1) applies directly at both targets C*c;
there is no need to replace the user's original matrix or total.
Apply the all-pair direction theorem, then R1_original with u=ones.
Its required equal original totals are both C, from mean(1)=1.

The scaledOutput at ones is explicitly

    (C*c_i)*H_ij*1/rowDen H ones i=C*c_i*H_ij/S.

This gives ALL original matrix times, including finite prefix
removal already inside R1_original, not merely a subsequence. Row
sums use sum_j H_ij=S. Column sums use
sum_i c_i*H_ij=S*c_j. Both positive scaling factors in Section1
and BOTH original margins follow directly; no inverse or rank of H
is needed. Public final name: weighted_original_converges.

## 12. Exact positive gauges and heterogeneous symmetric clients

For arbitrary d_i,e_j>0 set Hprime_ij=d_i*H_ij*e_j, preserving the
literal ORIGINAL targets C*c. Direct actual finite algebra gives

    rowDen Hprime x i=d_i*rowDen H (e*x) i,
    colDen Hprime r x j=e_j*colDen H r (e*x) j,
    S_Hprime(x)=e^-1*S_H(e*x).                      (18)

Row factors d_i cancel only because they are positive/nonzero.
These identities can also be obtained from the existing finite-
generic GroupedRows.sinkhorn_grouped at the IDENTITY row map, and
BlockColumnAlgebra.column_sinkhorn_lift at the IDENTITY column map.
The identity fibers give the entire positive cone. The original
fiber-constant-auxiliary PositiveColumnSplit.original_state_lift
is NOT applied to an arbitrary original auxiliary.

Multiplication U_n=e*Q_n commutes with actual extrapolation, so
(18) gives the base recurrence at the HONEST seeds e*Q0,e*Q1.
All-pair attraction gives normalize(j0,Q_n)->e_j0/e_j. Apply
R1_original to the SAME Hprime, r and original v. This positive
profile is fixed; scaledOutput is invariant under its common anchor
factor. The resulting matrix is EXACTLY the base Mstar and has
positive factors C*c_i/(S*d_i) and1/e_j of Hprime, both margins r.
Public name: weighted_gauged_original_converges.

For ANY beta_i>0, let T=sum_i1/beta_i>0,
c_i=1/(T*beta_i),b=1/T. Then mean(1)=1 and

    K=J+diag(beta_i), K*diag(c)=H.

Use (18) with d=ones,e=1/c, so the SAME original K at targets C*c
converges to C*c_i*K_ij*c_j/S. Its positive factors are C*c_i/S
and c_j. The prescribed targets are matching; independent arbitrary
targets are not added to this corollary.

## 13. Uniform exact parameter client and derived ordinary rank

Let N=Fintype.card I cast to R; N>0 by the installed card_pos.
For c_i=1/N and b=b_uniform/N, b_uniform>=0,

    H=(J+b_uniform*I)/N.

Use the gauge client with d_i=N,e_j=1. The literal ORIGINAL kernel
K=J+b_uniform*I at BOTH targets C/N and EVERY positive auxiliary
therefore has limit

    Mstar_ij=C*K_ij/[N*(N+b_uniform)].              (19)

This is the uniform theorem in its original parameter convention.
No previously frozen uniform paper is changed. Singleton and zero
parameters remain included by the same positive formulas.

For b>0 let P_ij=c_j. Finite multiplication gives P^2=P and
H=b*I+P. The explicit two-sided inverse is

    Hinv=b^-1*I-[b*(1+b)]^-1*P.                    (20)

Expanding products with P^2=P and b,S nonzero proves H*Hinv=I.
Determinant multiplicativity then gives det(H)!=0; the installed
Matrix.rank_of_det_ne_zero derives rank(Matrix.of H)=card I.
Positive row/column diagonal gauges are invertible by their explicit
reciprocals and preserve this full rank. No supplied rank condition
or theorem asserting convergence from full rank is introduced.

## 14. Actual installed APIs and domain checks

The source-pinned author receipt records the FULL files inspected.
The relevant installed signatures have been read directly:

* Analysis/Convex/Jensen.lean: ConcaveOn.le_map_sum takes nonnegative
  weights, sum1 and points in the domain. The strict log equality API
  StrictConcaveOn.map_sum_eq_iff_of_pos takes strictly positive
  weights and returns equality of EVERY pair of support points.
  Finset.univ and real scalar multiplication implement our exact mean.
* Analysis/Convex/SpecificFunctions/Basic.lean provides
  Real.strictConcaveOn_log_Ioi; its concaveOn includes zero weights.
  Analysis/Convex/Function.lean spells out the two-point property used
  at weights1/S,b/S. No second derivative API is needed.
* Analysis/SpecialFunctions/Sqrt.lean: HasDerivAt.sqrt requires the
  radicand !=0. The all-real positive D in Section4 discharges it.
  Analysis/Real/Sqrt.lean supplies sq_sqrt, sqrt_pos and sqrt_mul
  with their explicit nonnegativity/positivity guards.
* Analysis/Calculus/Deriv/MeanValue.lean provides global
  mul_sub_le_image_sub_of_le_deriv for a differentiable real function,
  a pointwise derivative lower bound and x<=y. It also provides
  strictMono_of_hasDerivAt_pos and strictMono_of_deriv_pos.
* Topology/Order/MonotoneConvergence.lean gives tendsto_atTop_ciInf
  from Antitone and BddBelow(range). Topology/ClusterPt.lean gives
  MapClusterPt.continuousAt_comp at one cluster point, sufficient for
  our positive compact slice. Topology/Compactness/Compact.lean gives
  IsCompact.inter_right and tendsto_nhds_of_unique_mapClusterPt.
* Topology/Order/Compact.lean supplies compact Icc for real function
  spaces and products. Topology/Algebra/Monoid.lean supplies the
  generated continuous_finsetSum and tendsto_finsetSum APIs.
* Order/Filter/AtTopBot/Basic.lean supplies tendsto_add_atTop_nat and
  tendsto_add_atTop_iff_nat for every finite prefix removal.
  Topology/Constructions.lean supplies tendsto_pi_nhds and subtype
  topology transfer; positive limit denominators use Tendsto.div.
* Log/Basic.lean supplies positive-domain log monotonicity, log of
  nonzero products/quotients and continuousAt_log. No unconditional
  continuity of zero-safe log is asserted.
* Matrix/Determinant/Basic.lean supplies det_mul/det_one; Matrix/Rank
  supplies rank_of_det_ne_zero. Function-valued kernels are explicitly
  Matrix.of H at these interfaces. Data/Fintype/Card supplies card_pos.

Existing project interfaces used have been read in actual source:
Cycle positivity and the literal step; GramMoments.minor_nonneg;
ProjectiveReduction row/column formulas, marginal_mass_identity,
homogeneity, recurrence positivity/relation, R1_original and
original_has_recurrence; AnchoredLogDynamics' exact generic positive
history/real-pair bridge. The optional identity-gauge APIs in Section12
are finite-generic and have no two-column or auxiliary-shape leak.

## 15. New source plan, disjoint ownership and final certification

Every new body lives in lean/general/weighted_diagonal_dominant_convergence,
namespace BDRS.WeightedDiagonalDominant. Planned functional split:

    WeightedParameters: input data, mean, literal kernel, positivity;
    WeightedFiniteSums: exact mean algebra, full-pair variance, Cauchy;
    WeightedSqrtResponse: ALL-real scalar derivative and gap (ROOT ONLY);
    WeightedResponse: actual row/column/rho and common-C response;
    WeightedFiniteLoss: complete finite inequality, equality, continuity;
    WeightedHistory: zero-based actual histories and positive traces;
    WeightedTrace: sharp lower bound and full SAME-history drift;
    WeightedCompact: derived positive density/product tail;
    WeightedConvergence: loss->0, compact unique-cluster/profile limit;
    WeightedAllPairs: exact anchored-log all-pair attraction;
    WeightedOriginal: SAME original C*c/v, explicit factors/both margins;
    WeightedGauge: exact gauges and original gauge client;
    WeightedSymmetricClients: heterogeneous and uniform exact clients;
    WeightedRank: explicit inverse and ordinary-rank corollaries.

Files may be split along these dependencies if an elaboration issue
requires it; no theorem scope or premise may be weakened silently.
Root owns ONLY WeightedSqrtResponse.lean AFTER all three route gates.
Agent3 owns every other new file. No new source is created before
those gates. Each owner keeps at most one incremental compiler and
consumes each terminal result; neither polls the other's handle.

After actual leaves compile, freeze the literal complete custom
import closure, actual import edges, source/helper/driver hashes and
the exact named final tops. Root/A2/A4 each read EVERY new body,
actual API binding and final frozen delta. Author and root run ONE
separate whole canonical build each from EMPTY project caches,
without copied project objects. Both actual terminal exits, ordered
module exits, all nonempty objects, source copies, every printed
axiom report and ALL named tops are reconciled. Required axioms are
exactly propext, Classical.choice and Quot.sound; no sorry, custom
axiom, paper/Python PASS or unverified numeric fact is accepted.

All earlier frozen 183/153/141/132/68/26 source packets and the new
weighted/uniform analytic packets remain byte-identical. README is
not edited. Formal completion is claimed only after the actual full
weighted/original/gauge/uniform client and all final gates close.
Unrestricted positive3x3/3xn/mx3 convergence remains a separate open
research objective, not a consequence asserted by this route.
