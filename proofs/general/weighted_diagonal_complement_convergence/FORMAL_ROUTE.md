# Actual all-dimension weighted-complement convergence: before-code route

Agent3, 2026-11-17 UTC. Complete mathematical and actual installed-API
route BEFORE any new Lean source or compiler. All three independent
full route gates must close first. The analytic input is the frozen
eight-section PROOF.md, SHAdb3106d2, and its 14-file packet cf04bf26.
The positive weighted 41-file formal packet b1c25102 is unchanged.
No document, numerical status or unproved convergence premise becomes
a Lean axiom. This route includes exact implementation simplifications
of the reviewed proof, with every new mathematical step spelled out.

## 1. Literal data, first complete scope and signed clients

For ANY finite nonempty label type I let c_i>0, sum_i c_i=1, C>0 and

    0<=a, a<c_i for EVERY i,
    H_ij=c_j-a*1_(i=j), S=1-a>0, targets r_i=C*c_i.

Use namespace BDRS.WeightedDiagonalComplement and the literal definition
minusKernel c a=BDRS.WeightedDiagonalDominant.kernel c (-a). Thus the
polynomial row/column identities and fixed mean from the closed positive
family can be reused even where their algebraic statements do not
assume a parameter sign. Their positive-b convergence theorem is NOT
applied to negative b.

The principal top weighted_complement_all_pairs_attracted proves, for
ANY anchor j0 and EVERY real anchored current/previous pair p,

    (logPairMap H r r j0)^[n] p -> (0,0).

The history client derives normalize(j0,Q_n)->ones for EVERY positive
actual cumulative recurrence. The original client constructs that
history from EVERY positive original auxiliary v and proves

    ((bdrsStep r r)^[n] (H,v)).matrix -> Mstar,
    Mstar_ij=C*c_i*H_ij/S,
    left_i=C*c_i/S>0, right_j=1>0,
    Mstar=diag(left)*H*diag(right), BOTH margins r.

Only finite physical input inequalities occur in this final top. There
is no supplied scalar limit, synchronized pair, smaller-model theorem,
axis, equilibrium, local basin, compact tail, work, entry or rank field.
The a=0 and singleton endpoints are included. Strict a<c_i keeps the
original matrix positive; zero diagonal boundary kernels are excluded.

Exact positive row/column gauges and K=J-diag(beta_i),0<beta_i<1 at
their matching reciprocal-beta targets are final clients. A thin signed
client combines this theorem with the CLOSED positive weighted theorem:

    K_ij=c_j+b*delta_ij, c>0,sum c1,C>0,
    c_i+b>0 for EVERY i, b an ARBITRARY REAL number.

It splits b>=0 versus a=-b>0. The literal uniform consequence is
J+beta*I for EVERY beta>-1 in ANY nonempty finite dimension N, at BOTH
original targets C/N, with limit C*K_ij/[N*(N+beta)]. No arbitrary
independent-target or general positive-kernel convergence claim follows.

## 2. Actual response on the entire positive cone

For x_i>0 put Z=mean_c x>0, z=x/Z and d_i=1-a*z_i. The existing
weighted density identities give mean_c z=1 and c_i*z_i<=1. Since
a<c_i and z_i>0, a*z_i<c_i*z_i<=1, so d_i>0. All entries of H
are positive: off-diagonal c_j>0 and diagonal c_i-a>0.

For the unnormalized input put D_i=Z-a*x_i>0, W=sum_i c_i/D_i.
Literal row and TRANSPOSE column expansion at targets C*c gives

    rowDen H x i=D_i,
    colDen H (C*c) x j=C*c_j*(W-a/D_j),
    ordinary(x)_j=1/(W-a/D_j).                        (1)

The actual row factor is C*c_i/D_i. The coefficient W-a/D_j is
positive because it is (c_j-a)/D_j+sum_(i!=j)c_i/D_i. The common C
and c_j cancel only with these positive denominators.

At normalized z, set V=sum_i c_i/d_i and T_i=V-a/d_i>0. Then

    ordinary(z)_i=1/T_i,
    ordinary(x)=Z*ordinary(z), ordinary(ones)=ones,
    H*ones=S*ones, H^T*c=S*c.                         (2)

These are genuine all-positive-input identities. The fixed-column
formula uses V=1/S at ones, so T_i=1. The old sign-free polynomial
kernel_colDen/rowDen identities can be instantiated at b=-a; positivity
of (1) is derived anew from a<c_i, not from an invalid b>=0 hypothesis.

For a>0, direct guarded subtraction gives

    ordinary(z)_i-ordinary(z)_j
      =a^2*(z_i-z_j)/(d_i*d_j*T_i*T_j).               (3)

Its multiplier is strictly positive. Thus every chosen pair preserves
strict sign and equality EXACTLY. This global order fact is used even
before a pair enters the sector; no small-gap condition is attached to it.

## 3. Full chosen-pair envelope in every dimension N>=3

For distinct i,j with z_i>=z_j and mean_c z=1, termwise c_h>=a gives

    V>=a*sum_h1/d_h, a*sum_h z_h<=1.

The output ratio (V-a/d_j)/(V-a/d_i) decreases as V increases, since
d_i<=d_j. All denominators are positive, including the comparison
denominator after one term is removed. Therefore

    ordinary(z)_i/ordinary(z)_j
      <=[sum_h1/d_h-1/d_j]/[sum_h1/d_h-1/d_i].        (4)

This monotonicity can be proved without calculus: for alpha>=beta
and V>=V0>alpha, the cleared numerator of
(V0-beta)/(V0-alpha)-(V-beta)/(V-alpha) is
(V-V0)*(alpha-beta)>=0. The later decreasing-in-U comparison is
the identical positive-denominator argument.

Let k=1/a-sum_h z_h>=0 and w_h=z_h+k/(N-1)>0. Then

    d_h=a*sum_(l!=h)w_l,
    1<=w_i/w_j<=z_i/z_j.

The denominator N-1 is positive because N>=3. Put X=w_i>=Y=w_j,
Zrest=sum_(h!=i,j)w_h>0. There is at least one such label. For
T=X+Y+Zrest, the remaining reciprocal sum satisfies

    U=sum_(h!=i,j)1/(T-w_h)>=1/T.

Every T-w_h>0 and T-w_h<=T; one witnessed term supplies the lower
bound, with all remaining terms nonnegative. The ratio
[1/(Y+Zrest)+U]/[1/(X+Zrest)+U] also decreases with U. Its value at
1/T is

    (X+Zrest)*(X+2Y+2Zrest)/[(Y+Zrest)*(2X+Y+2Zrest)].

Writing R=X/Y>=1,t=Zrest/Y>=0, its comparison with
F(R)=R*(R+2)/(2R+1) has the EXACT cleared difference

    (R-1)*t*[2R^2+3R+2+2*(R+1)*t]>=0.               (5)

No computed coefficient list is assumed: this identity is proved by
ring normalization after positive denominators are cleared. For
1<=R<=Rprime, the cleared numerator of F(Rprime)-F(R) is exactly
(Rprime-R)*(2*R*Rprime+Rprime+R+2)>=0. Thus no new derivative or
mean-value theorem is needed for F's monotonicity.
Together with w_i/w_j<=z_i/z_j, this proves

    ordinary(z)_i/ordinary(z)_j<=F(z_i/z_j).

The i=j case is1<=F(1)=1; reversed pairs are interchanged. Homogeneity
extends the statement to EVERY positive x, without a chosen-pair
low-cluster condition. Positive logs, (3) and the frozen identity
phi(t)=log(F(exp t)) then give

    |gap(ordinary(x),i,j)|<=phi(|gap(x,i,j)|),
    gap(q,i,j)=log(q_i)-log(q_j).                     (6)

The pair may cease to be low later; (6) still applies to that SAME pair.

## 4. All but one produced coordinate lie within the universal low gap

For a>0, 0<d_i<1 and every distinct pair has d_i+d_j>=1. Choose any
largest-output label top. By (3), its d_top is no larger than any other
d. For distinct i,j outside top, interchange them if necessary so
d_top<=d_i<=d_j. The three labels are distinct, and V is at least
a times these three reciprocal terms. The same decreasing-ratio
comparison as (4) gives

    ordinary(z)_i/ordinary(z)_j
      <=d_j*(d_top+d_i)/[d_i*(d_top+d_j)]
      <=(d_top+d_i)/[d_i*(d_top+1)]
      <=2/(1+d_i)<=4/3.                              (7)

For the second inequality, t/(d_top+t) increases and d_j<=1.
For the third, left minus right after clearing denominators is
(d_i-1)*(d_i-d_top)<=0. Finally d_top+d_i>=1 and d_top<=d_i
imply d_i>=1/2. Every denominator is strictly positive.

Thus ANY largest-output label, including tied maxima, may be excluded:
ALL remaining distinct pairs have |gap|<=h0=log(4/3). No permanently
fixed largest label is assumed. For an actual history this bound is
applied to Q_(n+2), the produced ordinary output at actual step n.
It is not applied to arbitrary seeds Q0,Q1.

## 5. Reuse the exact dimension-free scalar synchronization APIs

The frozen namespace BDRS.SymmetricComplement supplies scalar constants
lowGap=h0, sectorWidth=log(5/2), tubeR=11/16, tubeRho=99/100 and
tubeBoxCoeff=11/5. Its real_tube_storage and real_tube_converges have
d:Nat->R, with NO Fin3, kernel, target or physical-local hypothesis:

    hstep: for every n, |2*d(n+1)-d(n)|<=sectorWidth implies
      exists l,0<=l<=tubeR and d(n+2)=l*(2*d(n+1)-d(n));
    |d0|<=lowGap, |d1|<=lowGap
      => WHOLE d_n->0.                              (8)

Their already proved storage bounds use the exact scalar sSup power
construction and strict bootstrap margin
(tubeRho/tubeR)*tubeBoxCoeff*lowGap<sectorWidth. The separate frozen
phi_sector theorem gives phi(t)<=tubeR*t for 0<=t<=sectorWidth.
These generic signatures are reused unchanged; their later Fin3
physical wrappers are NOT instantiated at an arbitrary label type.

For a>0 and card(I)>=3, let d_n=gap(Q_n,i,j) in an actual positive
history. Positive logs
and extrapolation give the exact all-time identity

    gap(extrap Q n,i,j)=2*d(n+1)-d(n).

If this bare gap e is within sectorWidth, (3),(6),phi_sector prove
the premise hstep of (8). At e=0 the output gap is0, choose l=0.
For e!=0 choose l=d(n+2)/e; exact sign preservation gives l>=0,
and |d(n+2)|<=tubeR*|e| gives l<=tubeR. Thus EVERY adjacent low
pair in the actual history synchronizes forever, with no later-label
or work premise. Tail shifts are exact positive recurrences, and the
installed tendsto_add_atTop_iff_nat removes their finite prefix.

## 6. A derived open local basin for the ACTUAL arbitrary-size map

In the nontrivial induction branch a>0 and card(I)>=3, fix ANY
anchor j0 and F=logPairMap H r r j0 on
anchorSpace j0 x anchorSpace j0. Use the actual open set

    U=Metric.ball(0,lowGap/2).

It contains zero since lowGap>0. For p in U each anchored coordinate
in both components has absolute value at most its component norm,
at most the product norm, and therefore <lowGap/2<lowGap. Realize p
by the existing exact positive exp-seed history. For each label i,
the pair (i,j0) consequently has both initial gaps <=lowGap. Apply
the DERIVED actual hstep and (8) to every such pair. Since the anchor
coordinate is zero, all coordinates of BOTH actual anchored-log
components tend to zero. Finite-product/subtype topology gives

    every p in U has F^[n] p ->0.                   (9)

This proves the local-basin field from the ACTUAL family. It does not
import ComplementLocalBasin's Fin3 theorem, assume a local derivative,
or assume that U itself is invariant. The cluster-entry helper needs
only the open set and the convergence property (9).

## 7. A finite common small pair, with honest Q2..Q6 indices

First prove a finite-generic pure helper finite_labels_small_pair.
Its inputs are x:Nat->I->R, card(I)>=3, a nonnegative bound h, and
the EXACT interface of the frozen Fin3 five_labels_small_pair:
for n<=4 every nonmaximum pair is h-small, and for n<=2 the strict
negative/positive bare-gap sign propagates to the gap two frames later.
Its conclusion is some n<=3 and distinct i,j small in x_n AND x_(n+1).

For card(I)=3 use Fintype.equivFinOfCardEq to reindex ONLY the real
observations x. The frozen pure five_labels_small_pair handles all
ties. This does NOT reindex the physical kernel to uniform weights.
For card(I)>=4 choose a maximum at each of x0,x1. There are two
distinct labels outside these at most two excluded labels, hence a
common low pair already at n=0. One can construct them without a
subtraction-cardinality API: select one label outside the two, then
one outside those two and the first. Otherwise univ is contained in
a set of at most two, respectively three elements, contradicting
card(I)>=4 by Finset.card_le_card.

The finite-max witnesses use Finset.exists_max_image on nonempty univ.
The card=3 equivalence preserves maxima and strict sign laws through
its bijection, so the pure helper has no uniformity or trajectory premise.

For the actual wrapper put x_n,i=log(Q_(n+2),i). Equation (7) supplies
the low condition for EVERY chosen maximum. Equation (3) and the
literal recurrence at step n+2 supply both strict sign-forward fields.
The helper returns a pair with gaps <=lowGap at Q_N,Q_(N+1), with
2<=N<=5. Equation (8) then makes this ONE pair synchronize forever.
This is a uniform finite prefix of every actual history, not a bound
on periods and not a periodic-orbit exclusion strategy.

## 8. Exact finite-fiber merge on the equal-coordinate axis

Let pi:I->J be ANY surjection of finite nonempty label types and set

    cbar_l=sum_(pi(i)=l)c_i,
    lift(u)_i=u_(pi(i)).

Use the existing finite-generic PositiveColumnSplit.fiberMass and
sum_fibers as finite-sum primitives. Surjectivity and c_i>0 imply
cbar_l>0; total mass remains1. For a witness i with pi(i)=l,
cbar_l>=c_i>a, so the SAME a satisfies the lower-model domain.
For EVERY positive grouped input u,

    mean_c(lift u)=mean_cbar(u),
    D_i(lift u)=Dbar_(pi(i))(u),
    sum_i c_i/D_i=sum_l cbar_l/Dbar_l.

The literal response (1) therefore gives the EXACT all-input identity

    ordinary_H(lift u)=lift(ordinary_Hbar(u)),
    Hbar_lm=cbar_m-a*delta_lm, targets C*cbar.         (10)

There is no changed a, aggregate scalar, altered original total or
missing target factor in (10). It is an equal-profile response
semiconjugacy. The original rows of H need NOT be proportional; the
ordinary matrix-row coalescence theorem is not misapplied to them.

At ANY anchor j0 define

    liftLog(pi,j0):anchorSpace(pi j0)->anchorSpace j0,
    liftLog(y)_i=y_(pi(i)),
    liftPair(ycur,yprev)=(liftLog ycur,liftLog yprev).

The anchor condition follows from y(pi j0)=0. Coordinatewise finite
topology proves continuity and liftPair(0)=0. Exp and anchored log
commute with this lift at the same anchor pi(j0). Equation (10) then
proves the exact Function.Semiconj orientation

    liftPair(Fbar(y))=F(liftPair(y)).                 (11)

Bottom/current coordinates are lifted identically. Existing
Function.Semiconj.iterate_right gives (11) for EVERY iterate; or its
same one-line induction with iterate_succ_apply' can be used.

## 9. Concrete proper merge, lower cardinality and axis preimages

For a synchronized distinct pair i!=j define the LOWER label type

    J={k:I // k!=j}, star=(i,proof i!=j),
    pi(k)=star if k=j, otherwise (k,proof k!=j).

J is nonempty because star exists. pi is onto: pi(l.val)=l for each
l:J. Its fiber weights are exactly c_i+c_j at star and c_k elsewhere,
although the generic fiber formulation in Section8 is sufficient.
The subtype inclusion J->I is injective and NOT surjective because
j has no preimage. The installed
Fintype.card_lt_of_injective_not_surjective therefore proves

    card(J)<card(I).                                 (12)

No equality cast or assumed cardinal decrease is left in the client.
Both I and its subtype J stay in the SAME universe, permitting strong
induction over all finite nonempty types of that universe.

If p is an anchored current/previous pair whose i,j coordinates are
equal in BOTH components, it has an exact lower preimage y with
liftPair(y)=p. Take the two restricted coordinate functions on J.
At lower anchor pi(j0), the restriction is zero: if j0!=j this is
the original anchor, and if j0=j then pi(j0)=star and equality of
i,j gives zero. Lifting recovers coordinate j by that same equality;
all other coordinates are unchanged. This derives every lower-seed
and anchor condition from the actual axis, not a factor-model premise.

## 10. Small-cardinality base without a new scalar-energy proof

For card(I)<=2 derive Matrix.rank(Matrix.of H)<=card(I)<=2 using
the installed Matrix.rank_le_card_width. Apply the FULLY CERTIFIED
rank_two_all_pairs_attracted theorem in RankTwoGlobalAttraction.lean.
Its actual signature accepts positive K, positive row/column targets,
equal totals and an ordinary rank<=2 proof, and returns ONE normalized
positive fixed column u attracting EVERY real anchored pair.

Our positivity and equal totals are already derived; the rank bound
comes only from the small cardinality. Formula (2) gives the actual
fixed column ones. The existing normalized_fixed_column_unique, at
the same anchor and SAME kernel/targets, forces u=ones. Hence the
base conclusion is attraction to zero. No rank premise occurs in
the new final all-dimension theorem. This is a direct use of the
closed all-positive-pair rank-two result, including its genuine
arbitrary-pair realization; an original-current-one theorem is not
silently used as an all-pair statement.

The a=0 branch in EVERY dimension may directly reuse the now CLOSED
weighted_all_pairs_attracted theorem at b=0, since minusKernel c 0
is exactly its kernel. Alternatively the constant-direction response
proves it in two produced outputs. The implementation chooses the
closed b=0 theorem, without modifying its frozen source.

## 11. Actual compact tail and continuity, with no uniform-boundary premise

For a fixed valid positive model define the conservative positive
constants

    eta=(sum_i1/(c_i-a))^-1>0,
    gamma=(sum_i1/c_i)^-1>0.

Each reciprocal is a term of its positive sum, so eta<=c_i-a and
gamma<=c_i. Since c_i<=1 and a>=0, EVERY kernel entry lies in
[eta,1], and BOTH targets C*c lie in [C*gamma,C]. In particular
eta<=1 and gamma<=1 follow by choosing any label.

The existing finite-generic common_compact_absorber at bounds
(eta,1,C*gamma,C) gives the actual closed ball in the anchored pair
space, its compactness, invariance and absorption of EVERY pair
after TWO steps. All required positive bounds, entry inequalities
and target inequalities are constructed here. No supplied compact
orbit, common-time entry or boundary-uniform radius is used.

The actual map F is continuous because the existing
logPairMap_hasFDerivAt has only positive K/r/c assumptions, already
discharged. Its ContinuousAt at every state gives global continuity.
The use is continuity ONLY; no derivative-spectrum or local-stability
condition is smuggled in.

## 12. Strong cardinal induction and direct compact-cluster entry

Strongly induct over card(I), with the proposition quantified over
ALL finite nonempty label types in the fixed universe, ALL valid
c,a,C, ALL anchors and ALL real initial pairs. The small-cardinality
and a=0 cases are Section10. For a>0 and card(I)>=3, realize the
arbitrary pair p by the existing positive exp-seed history.

Section7 gives one fixed synchronized pair i!=j. The actual compact
tail has a cluster point x, using IsCompact.exists_mapClusterPt on
the tail shifted by2 and MapClusterPt.of_comp to remove that shift.
Current and previous coordinate-gap functions are continuous. Their
actual limits are both zero, by Section5 and the exact
logPairMap_iterate_history. MapClusterPt.continuousAt_comp and
eq_of_nhds_neBot therefore force BOTH gaps of x to be zero.

Construct the proper lower type, weights and preimage y from Section9.
The induction hypothesis applies by (12), with the same a,C and all
lower input inequalities derived in Section8. It gives Fbar^[n]y->0.
Continuity of liftPair, liftPair(0)=0 and the exact iterate version
of (11) imply F^[n]x->0.

Now reuse the CLOSED generic attracted_cluster_implies_attraction
from ComplementClusterEntry.lean. Its exact inputs are continuous F,
open U containing zero, convergence of EVERY initial state in U,
an actual orbit cluster x, and F^[n]x->0. These are ALL derived in
Sections6,11 and this paragraph. Its proof finds a finite iterate
preimage neighborhood, uses MapClusterPt.frequently and removes
the finite tail. It concludes F^[n]p->0 for the WHOLE actual orbit.

This direct cluster-entry proof is equivalent to the analytic paper's
omega argument and avoids formalizing a separate omega-limit set.
No original finite-entry, axis convergence, local basin or equilibrium
field is assumed. The induction therefore closes every finite dimension.

## 13. SAME original reconstruction, exact gauges and rank

For any positive history, logPairMap_iterate_history and the proved
all-pair theorem give anchoredLog(Q_n)->0. Coordinatewise exp_log,
positivity and finite-product topology yield normalize(j0,Q_n)->ones.
For any original positive v, original_has_recurrence constructs the
SAME original H,r,r history with Q0=1/v,Q1=ones and seed H Q=(H,v).
R1_original now gives whole-time matrix convergence and both margins.
At ones the scaled output is exactly C*c_i*H_ij/(1-a), by (2).
The factors C*c_i/(1-a) and ones are positive.

For arbitrary positive gauges Hprime=diag(d)*H*diag(e), direct actual
finite algebra or the CLOSED generic identity-fiber row/column
interfaces give, on EVERY positive input,

    S_Hprime(x)=e^-1*S_H(e*x).

Do NOT instantiate the positive-weighted gauged_response lemma with
b=-a: its stated b>=0 premise is unavailable. Instead use the
genuinely generic GroupedRows.sinkhorn_grouped at the identity row
map and BlockColumnAlgebra.column_sinkhorn_lift at the identity
column map, or reproduce their thin denominator cancellation from
our actual H>0. No fiber-constant-auxiliary original theorem is used.

Thus U_n=e*Qprime_n has the exact base recurrence from the honest
original seeds e/v,e. The SAME-original Hprime limit is Mstar, with
positive factors C*c_i/[(1-a)*d_i],1/e_j and both margins C*c.

For a>0, P_ij=c_j satisfies P^2=P and H=P-aI. Its displayed explicit
inverse is -a^-1 I+[a*(1-a)]^-1 P. Direct multiplication, det_mul
and rank_of_det_ne_zero derive full ordinary rank. For
K=J-diag(beta_i),0<beta_i<1, set a=1/sum_i1/beta_i,c_i=a/beta_i.
Then c_i>a,sum c1,H=K*diag(c); the exact gauge theorem proves the
SAME original K limit C*c_i*K_ij*c_j/(1-a), at BOTH matching targets.
No arbitrary other targets or mixed-sign heterogeneous diagonal
claim is added.

## 14. Thin complete signed-b and literal uniform clients

For c>0,sum c1,C>0 and an arbitrary real b with c_i+b>0 for every i,
the literal kernel is BDRS.WeightedDiagonalDominant.kernel c b.
If b>=0 use the frozen weighted_original_limit/converges and all-pair
top directly. If b<0 let a=-b; then a>0 and a<c_i follow exactly
from c_i+b>0. The new complement theorem applies to the IDENTICAL
kernel, targets and original auxiliary. Since c_i<=1, these input
conditions also derive 1+b>0. Both branches therefore have the SAME
explicit limit C*c_i*K_ij/(1+b), positive factors and both margins.

Public signed_weighted_original_limit and signed_weighted_all_pairs
carry no parameter-sign hypothesis beyond literal positivity. Rank
is derived when b!=0 by the corresponding positive/negative branch.

For ANY nonempty finite dimension N and ANY beta>-1, put

    c_i=1/N,b=beta/N, H=(J+beta*I)/N.

Then c_i+b=(1+beta)/N>0 and N+beta>0 because N>=1. The signed
theorem and the positive constant row gauge N give the literal SAME
original K=J+beta I at BOTH targets C/N, every positive auxiliary,
with limit C*K_ij/[N*(N+beta)] and positive factors. This includes
both previously closed beta>=0 and the new -1<beta<0 interval,
without changing either old source packet or parameter convention.

## 15. Exact API plan, new ownership and certification gates

Actual existing project interfaces read and to be source-pinned are:
the current weighted mean/kernel polynomial identities and b=0/allpair
original tops; the exact generic ProjectiveReduction R1/original
history and anchored-log realization; the scalar real_tube_storage /
real_tube_converges and phi_sector; the pure Fin3 five_labels_small_pair;
finite-generic PositiveColumnSplit.sum_fibers; actual rank-two allpair
attraction and normalized fixed uniqueness; common_compact_absorber;
logPairMap_hasFDerivAt; and the generic attracted_cluster helper.
No Fin3 physical wrapper or Fin3-local attraction premise is used
for an arbitrary type or nonuniform target.

Installed declarations read directly include Fintype.card_lt_of_injective_not_surjective,
Fintype.equivFinOfCardEq, Finset.card_le_card/exists_max_image,
Function.Semiconj.iterate_right, iterate_add_apply and iterate_succ_apply',
the finite Pi/product/subtype continuity and Tendsto APIs,
IsCompact.exists_mapClusterPt, MapClusterPt.of_comp/frequently/
continuousAt_comp, finite-prefix removal, and Matrix.rank_le_card_width /
det_mul / rank_of_det_ne_zero. The proper merge uses only a subtype
of the SAME universe; its inclusion is visibly nonsurjective at j.
The new local basin is an actual open ball and is proved by the
generic scalar theorem, not by assuming an installed stability API.

All new bodies will live under lean/general/weighted_diagonal_complement_convergence,
namespace BDRS.WeightedDiagonalComplement. Planned dependency split:

    WeightedComplementParameters / Response: actual valid data, positive
      kernel, literal transpose/ordinary formula, fixed ones and order;
    WeightedComplementEnvelope / LowCluster: full chosen-pair F3 and
      every-produced-output cluster, with the exact finite polynomial;
    WeightedComplementSynchronization / Basin: derived actual scalar
      hstep, arbitrary fixed-pair synchronization and actual open basin;
    WeightedComplementCommonPair: pure finite-label helper of Section7;
    WeightedComplementMerge: generic fiber response/log semiconjugacy,
      proper subtype/card drop and exact equal-axis preimages;
    WeightedComplementSmallCard / Induction: internally derived rank
      base and actual strong-cardinality/compact-cluster completion;
    WeightedComplementOriginal / Gauge / Rank / Clients: SAME original
      completion, gauges, negative heterogeneous and complete signed /
      uniform clients, with derived ordinary rank.

AFTER all three full route gates, root owns ONLY the two NEW necessary
helpers WeightedComplementMerge.lean and WeightedComplementCommonPair.lean,
with the precise interfaces below. Agent3 owns all other new bodies.
No old source is edited. Each owner uses at most one compiler and
alone consumes its own terminal handles.

The pure common-pair export finite_labels_small_pair has exactly the
x/card/nonnegative-low/hlow/hneg/hpos inputs of Section7 and returns
some n<=3 and two distinct adjacent-small labels. It assumes no kernel.
The actual history wrapper and synchronization remain Agent3-owned.

The merge exports are mergeProjection (i!=j), its surjectivity and
proper-subtype card drop; mergeWeights=the literal fiberMass; positive,
normalized and a-bounded merged weights; continuous zero-preserving
liftLog/liftPair at anchor pi(j0); grouped_ordinary of (10) for EVERY
positive grouped input; merge_log_pair_semiconj with orientation
Function.Semiconj liftPair Fbar F of (11); and axis_has_merged_preimage
from equality of both actual i,j coordinates. Every field is DERIVED
from finite input conditions, not accepted as a final client premise.

After all actual final leaves compile, freeze the complete literal
custom import closure, every dependency edge, source/helper/driver
hash and named actual top. Root/A2/A4 read EVERY final new body and
source delta. Author and root each perform ONE independent unchanged
canonical build from EMPTY project caches, without copied project
objects. Both actual terminal exits, module order/zero exits, nonempty
objects, main/private source pins and every axiom report are reconciled.
All named tops must use exactly propext, Classical.choice, Quot.sound;
no sorry, custom axiom, paper status, solver or numerical PASS is used.

The complete positive41, negative analytic14 and every earlier frozen
packet and README remain byte-identical. Specialized negative/signed
formal certification is pending this new chain and its final gates;
the already CLOSED positive weighted theorem is not reopened or altered.
