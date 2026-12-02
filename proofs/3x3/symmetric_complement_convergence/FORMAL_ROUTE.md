# Before-code route for actual symmetric complementary convergence

Agent3, 2026-11-17 UTC. Complete mathematical and installed-API route
BEFORE specialized Lean implementation. The reviewed analytic source is
PROOF.md, SHA256
52b6b36b8a8f8ab72dfac0c9177b77d6b9488b5161022d61d916d5b66908dbdd.
Independent full route gates from the coordinator, Agent2 and Agent4 are
required before new Lean code. This document is not a machine proof.

## 1. Exact final scope and actual state

Use Index=Fin 3 and kernel a i j=if i=j then 1-a else 1. The proposed
formal top has ONLY

    0<=a, a<1, C>0, and v_j>0 for every j.

It proves convergence of the SAME original (kernel a,v), with both
uniform target vectors equal to C/3, to

    Mstar_i,j = C/[3*(3-a)] * kernel a i j.

The left and right factors are the positive constants C/[3*(3-a)]
and ones. Both margins are C/3. The all-pairs intermediate theorem
proves attraction of EVERY real anchored log pair to zero; the
original top constructs its own actual cumulative history. No energy,
work, scalar-limit, local-stability, entry, rank or future-tail
hypothesis occurs in either completed physical top.

The analytic PROOF.md also treats a=1. This first formal top does NOT:
it uses strictly positive-kernel compactness and local APIs. That
boundary remains an independently reviewed analytic result. The
rank-one member a=0 IS included and is handled directly.

Put s=1-a>0, S=3-a=2+s. For raw targets r=c=ones define

    m_i = s*z_i + sum_(h!=i) z_h,
    w_i = 1/m_i, W=sum_i w_i,
    ordinary_a(z)_j=1/(W-a*w_j).

Prove from Cycle.rowDen/colDen/sinkhorn that this is the literal
sinkhorn(kernel a,ones,ones,z). Every denominator is positive for
z>0. Expanding the same definitions shows that replacing both target
vectors by C/3 leaves this ordinary column map unchanged: the common
positive factor cancels. This is an exact equality for ALL z>0.

Use the frozen BDRS.RankTwoNeighborhood.anchorSpace 0 and PairState
Index 0. Its pair map is the literal frozen logPairMap, in the order
(CURRENT,PREVIOUS), with extrapolated log input 2*current-previous.
Its global C1 regularity is already derived for every positive K by
PhysicalPairSmooth.pairFamily_contDiffAt. No centered/anchored norm
identification is assumed; coordinate differences are gauge invariant.

## 2. Actual order and polynomial response certificates

For distinct i,j, direct denominator subtraction gives

    sign log(ordinary_a(z)_i/ordinary_a(z)_j)
                       = sign log(z_i/z_j), if a>0.

Prove the three order equivalents (<,=,>) separately from positive
denominators and a^2>0; no sign-function API is required. At a=0 all
ordinary output coordinates coincide. Hence its anchored pair map
reaches zero after TWO steps, from any initial pair.

The following two explicit polynomial certificates replace the
third-coordinate derivative comparisons in the analytic components.
All finite label reductions use the six possible orders/permutations
of Fin 3, retaining weak inequalities at ties.

For ANY chosen pair z_i>=z_j, divide by z_j>0 and set

    R=z_i/z_j>=1, t=z_k/z_j>0,
    A=sR+1, B=R+s, C0=R+1,
    m_i=A+t, m_j=B+t, m_k=C0+s*t,
    D=s*m_j*m_k+m_i*m_k+m_i*m_j.

Then the actual response ratio is

    ordinary_i/ordinary_j
            =1+(1-s)^2*(R-1)*m_k/D.

The EXACT cleared identity is

    C0*D-(1-s)^2*(2R+1)*m_k
      =t*[2(1+s)C0^2-s*A*B]
        +C0*(1+s+s^2)*t^2+3s*C0^2*m_k.                 (P1)

Here 0<=s<=1, A,B<=C0 and A,B>=0 imply that the square bracket
is at least (2+s)C0^2>=0. Thus, by multiplying only positive D and
2R+1 and nonnegative R-1,

    1<=ordinary_i/ordinary_j<=F(R),
    F(R)=R*(R+2)/(2R+1)=1+(R-1)*(R+1)/(2R+1).          (R1)

This argument also covers s=1 without dividing by 1-s. Swap i,j
for the other input order. Define Phi(t)=log F(exp t). Positive log
arguments, F(1/R)=1/F(R), and log_div give the actual ANY-pair bound

    |log(ordinary_i/ordinary_j)|
                   <=Phi(|log(z_i/z_j)|).              (R2)

For the produced LOW pair, sort an input z_max>=z_med>=z_min,
divide by z_med, and put z_max=R=1+u, z_min=t, with u>=0 and
0<t<=1. Write d=1+s+t, e=2+s*t and

    m_max=d+s*u, m_med=d+u, m_min=e+u,
    Dlow=m_med*m_min+s*m_max*m_min+m_max*m_med.

The actual low response ratio is
1+(1-s)^2*(1-t)*m_max/Dlow. Its cleared comparison with 4/3 is

    Dlow-3(1-s)^2*(1-t)*m_max
      =(1+s+s^2)*u^2+J*u
        +d*[3s*(3-s)+(4-5s+4s^2)*t],                  (P2)
    J=2(1+s)*d+(1+s^2)*e-3s*(1-s)^2*(1-t).

Every term is nonnegative: d>=1, e>=2, and
s*(1-s)^2*(1-t)<=1 imply J>=1. Also
4-5s+4s^2=4*(s-5/8)^2+39/16>0. Consequently EVERY produced
profile has lower-coordinate log gap at most c=log(4/3). In a
history Q with Q_(n+2)=ordinary(extrap Q n), this assertion is used
ONLY for Q_n with n>=2. No arbitrary starting profile is called produced.

The formal polynomial lemmas use ring, field_simp only after
recording nonzero positive denominators, and ordered arithmetic.
No approximate numerical bound or external certificate is involved.

## 3. Sector and logarithm margin, with finite arithmetic

Set r=11/16, rho=99/100, Cbox=11/5 and L=log(5/2). Direct actual
scalar differentiation, with R=exp t>0, gives

    Phi'(t)=1+R/(R+2)-2R/(2R+1),
    Phi''(t)=2R/(R+2)^2-2R/(2R+1)^2.

On [0,L], R>=1, so Phi''>=0. Installed
convexOn_of_deriv2_nonneg supplies convexity on the CLOSED interval;
all continuity and interior differentiability hypotheses are proved
from the displayed positive rational/exponential/log expression.
Use ConvexOn's defining weighted-endpoint inequality with weights
1-t/L,t/L, Phi(0)=0 and Phi(L)=log(15/8).

The endpoint sector is the finite exact integer comparison

    3^16*5^5=134521003125<137438953472=2^37,

which gives log(15/8)<r*L by log monotonicity and log_pow/log_mul.
Thus 0<=t<=L implies Phi(t)<=r*t.

For the bootstrap margin the route may use the equivalent single
exact integer comparison

    2^917 < 3^396 * 5^125.                              (P3)

It gives, using positive log arguments and exact log_pow/log_mul,

    (396/125)*log(4/3)<log(5/2).

This is the SAME strict margin already proved with finite logarithm
remainders in PROOF.md; the integer version avoids introducing a
series/integration client. P3 will be checked in Lean by exact natural
number normalization, not a trusted decimal evaluation. Positivity of
c and L follows from 4/3>1 and 5/2>1.

## 4. A real supremum storage for every gain 0<=lambda<=r

Use pairs of reals and the linear operation

    A_lambda(x,y)=(2lambda*x-lambda*y,x), A=A_r,
    P(x,y)=x^2-2r*x*y+r*y^2.

Reuse frozen ModalEnergy.modeEnergy0_actual_linear_step for
P(Az)=r*P(z), and modeEnergy0_lower/nonneg with l=mu=r for
(1-r)*x^2<=P(x,y) and P>=0. Induction gives

    P(A^[m]z)=r^m*P(z).

Define ONLY the real nonnegative storage needed by the proof:

    term(z,m)=|fst(A^[m]z)|/rho^m,
    pairStorage(z)=sSup(range(term z)).                 (N1)

There is no need to install a new NormedAddCommGroup structure.
First prove the range is nonempty and bounded above. For every m,

    term(z,m)^2 <= [(r/rho^2)^m]*P(z)/(1-r)
                 <=P(z)/(1-r),

since 0<r<rho^2. Thus sqrt(P(z)/(1-r)) is an upper bound. The
installed le_csSup/csSup_le APIs apply only AFTER this boundedness
and nonemptiness have been established. In particular

    0<=pairStorage(z), |x|<=pairStorage(x,y),
    |2x-y|<=(rho/r)*pairStorage(x,y).                  (N2)

The second observation uses m=1 and the exact first coordinate
r*(2x-y). It does not require positivity of either coordinate.

For b_m=fst(A^[m](0,1)), prove |b_m|<=rho^(m+1). At m=0,1,2
this is rational arithmetic (0,r,2r^2). For m>=3,

    b_m^2<=r^(m+1)/(1-r).

The base comparison r^4/(1-r)<rho^8 is exact rational arithmetic;
increasing m multiplies the left bound by r and the right by rho^2.
This proves ALL powers. Shifting indices in N1 yields
pairStorage(Az)<=rho*pairStorage(z). Since A_0z=(0,x), the b-bound
gives term(A_0z,m)<=rho*|x|<=rho*pairStorage(z).

For 0<=lambda<=r use

    A_lambda=(lambda/r)*A+(1-lambda/r)*A_0.

Every iterate A^[m] is linear, and both coefficients are nonnegative.
The triangle inequality termwise, followed by csSup_le, gives

    pairStorage(A_lambda z)<=rho*pairStorage(z).        (N3)

This proof needs no unproved common quadratic inequality and no
assumption about how the actual gains vary in time.

The SHARP box bound needed for entry is

    |x|,|y|<=c => pairStorage(x,y)<=Cbox*c.             (N4)

The first rows of A^m have absolute row sums 1,33/16,275/128 for
m=0,1,2, and the rho-weighted comparisons with Cbox are direct
rational inequalities. For m>=3, P(z)<=(1+3r)c^2 gives

    term(z,m)^2<=((1+3r)/(1-r))*(r/rho^2)^m*c^2.

The factor decreases in m, and at m=3 it is strictly less than
Cbox^2, by exact rational arithmetic. Taking the nonnegative square
root and then csSup_le proves N4 for ALL m. These are finite
base checks plus induction, not sampled matrix powers.

## 5. Actual invariant tube and synchronization

For a fixed distinct pair i,j let d_n=log(Q_n,i/Q_n,j), and set
v_n=(d_n,d_(n-1)). Exact log_div/log_pow give the actual bare gap
b_n=2d_n-d_(n-1). If |d_N|,|d_(N-1)|<=c, then N4 and N2 imply

    |b_N|<=(rho/r)*Cbox*c=(396/125)c<L.

R2, the sector from Section3 and the actual sign comparison imply

    d_(N+1)=lambda_N*b_N, 0<=lambda_N<=r.

Define lambda=d/b when b!=0 and lambda=0 when b=0; prove the
zero case separately. The sign and absolute-value inequalities
derive both endpoints of the gain interval. No free gain premise
is added to the actual history.

N3 now implies pairStorage(v_(N+1))<=rho*pairStorage(v_N), keeping
the SAME tube bound. Induction derives

    pairStorage(v_(N+k))<=rho^k*Cbox*c for every k,
    d_n -> 0 as n -> infinity.                        (S1)

Use the existing geometric-power limit and squeeze theorem for the
last assertion, and remove the finite prefix. Labels and the third
coordinate may change arbitrarily during this entire induction.

## 6. A five-state finite lemma, including ties

Select any largest coordinate at each produced Q_2,...,Q_6, using
Finset.exists_max_image on the nonempty finite label set. The finite
lemma uses only these weak maximum inequalities, the actual signed
second-order response, and the lower-pair bound from Section2.

If adjacent largest labels agree, their two other coordinates are
the lower pair at both states and give the required two gaps <=c.
If a three-label block has pattern A,B,A, its AB gaps satisfy
d0>=0,d1<=0,d2>=0. Actual strict sign preservation for a>0 forces
2d1-d0=0, hence d0=d1=0, again an adjacent small pair.

After excluding those cases, exactly THREE labels force the word
A,B,C,A,B with A,B,C distinct. The first two AB gaps have d0>=0,
d1<=0 and are not both zero. Thus d2<0. The fourth maximum A
implies d3>=0, whence the next bare gap is positive and d4>0.
The fifth maximum B requires d4<=0: contradiction.

This is a finite 3-label argument; it can be implemented by isolated
Fin 3 cases with ordered-real lemmas, not a huge general tautology.
Weak maximum inequalities handle every tie; no pairwise-distinct
profile or strict maximum assumption is used. a=0 was discharged
before this strict-sign branch.

Consequently some adjacent pair Q_N,Q_(N+1), 2<=N<=5, and some
fixed i!=j have BOTH gaps <=c. Apply Section5 starting at N+1.
Every actual history therefore has ONE fixed synchronized pair.
This is a structural prefix bound, not a period or convergence-rate
bound for the whole three-coordinate dynamics.

## 7. Exact axis convergence using the frozen scalar theorem

For an exact axis state the same two coordinates are equal in BOTH
current and previous anchored vectors. Their equality is invariant
under the actual map by symmetry. Relabel the outlier and write t
for its log ratio to either common coordinate. Direct evaluation of
the literal row/column denominators gives

    t_(n+2)=sigma(2t_(n+1)-t_n),
    sigma(t)=log[(A+B*exp t)/(D+E*exp t)],
    A=3+3s, B=1+s+s^2, D=4+s+s^2, E=3s.              (A1)

For the strict-positive, nonconstant branch 0<a<1, all A,B,D,E
are positive and Delta=B*D-A*E=a^2*(s+2)^2>0. Derive

    sigma'(t)=Delta*h/[(A+B*h)*(D+E*h)], h=exp t,
    0<sigma'(t)<=kappa=Delta/(B*D+A*E)<1.              (A2)

For the upper bound expand the positive denominator as
AD+(BD+AE)h+BE*h^2 >=(BD+AE)h. Continuity and strict
monotonicity follow from the actual expression and derivative.
The ALL-real range is bounded by

    log(A/D)<=sigma(t)<=log(B/E).

These are positive-denominator cross multiplications using Delta>0;
they do not use a compactness or future-tail premise. The installed
image_sub_le_mul_sub_of_deriv_le derives the exact ordered secant
bound required by the existing theorem

    BDRS.scalar_orbit_converges
      hc hm h_kappa_positive h_kappa_lt_one hslope hbounded hrec.

That frozen ScalarBridge theorem constructs its own inverse-domain
potential and proves convergence. We do not restate its conclusion
as an assumption. It yields a fixed scalar limit. Since sigma(0)=0
and kappa<1, the same secant inequality makes this limit uniquely
zero (apply it between 0 and the candidate, in the appropriate order).
At a=0 the actual map is constant, already handled directly.

For any anchored axis initial pair, apply A1 to its exact pair-map
iterates and all three finite coordinate cases. Their outlier/common
log ratio tends to zero, and the common gap is exactly zero. Thus
the whole anchored pair tends to zero. There is no supplied scalar
history, independent two-column kernel, inverse-force domain or
permanent-largest-label premise in this actual axis theorem.

## 8. Derive an actual local basin from universal positive-K APIs

The formal proof only needs SOME actual open neighborhood of zero
in its basin, for each fixed a<1. It does not need a uniform explicit
radius. The separate reviewed UNIFORM_SYMMETRIC_LOCAL_BASIN.md
retains its analytic [0,1] radius; no claim is made here that its
explicit constants have already been formalized.

For kernel a, raw targets ones and b=ones, prove directly that every
row/column sum is S>0 and sinkhorn(...,b)=b. The frozen theorem

    positive_fixed_column_has_contracting_pair_frame

then DERIVES a continuous linear equivalence C from the actual
anchored pair space to a Euclidean space, and 0<=q0<1, with
||C(DF(0)v)||<=q0*||Cv||. It has NO rank or spectral-gap premise.
Its dimension and zero modes are handled by that existing proof.

Let g=C o F o C.symm. CoordinateConjugacy gives the actual iterate
identity and derivative. coordinateDerivative_norm_le bounds
||Dg(0)||<=q0. ConjugatedPhysicalFamily supplies actual C1 and
continuity of the STATE derivative at zero. Choose q1 strictly
between q0 and 1. Derivative norm continuity yields R>0 with
||Dg(y)||<=q1 on the CLOSED radius-R ball, after shrinking an open
neighborhood by a factor two.

Installed Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le gives
the true Lipschitz bound on that convex closed ball. The frozen
fixed_center_ball_attraction theorem applies with center zero,
zero center shift and q1<1. Its fixed point equals zero by its
in-ball uniqueness, because g(0)=0. Pull back the OPEN ball by C:

    exists U, IsOpen U and 0 in U and
      forall x in U, F^[n] x -> 0.                     (L1)

All local hypotheses are DERIVED from the same positive physical K
and its computed fixed column. In particular the generic
global_attraction_neighborhood theorem is NOT used here: its
all-pairs base-attraction hypothesis would be circular at this stage.

## 9. Compact cluster, finite axis entry, and whole-history completion

For fixed a<1, entry bounds s<=kernel a i j<=1 and raw targets ones
allow the unchanged UniformAbsorber.common_compact_absorber with
low=s, high=1, g=d=1. It derives a compact invariant closed ball
B of radius log(1/s) in the actual anchored pair space and

    forall p, F^[2] p in B.

The a=0 radius-zero case is legitimate but has already been solved
directly. We do NOT introduce the much larger all-a boundary
absorber as a premise or a new formal dependency.

Given ANY real initial pair p, use every_pair_has_positive_history
and logPairMap_iterate_history to obtain its exact positive history
and the synchronization of Section6. On the compact tail choose
one cluster point x with IsCompact.exists_mapClusterPt. Both current
and previous ij-gap functionals tend to zero. They are continuous
linear coordinate differences, so MapClusterPt.continuousAt_comp
and uniqueness against the limit zero show that BOTH ij gaps of x
are exactly zero. Thus x lies on the exact axis of Section7.

Use a DIRECT finite cluster-entry argument instead of building an
omega-limit set. By axis convergence, some finite m has F^[m]x in
the open local basin U from L1. Continuity of F and its finite
iterate makes (F^[m])^-1(U) a neighborhood of x. The installed
MapClusterPt.frequently theorem gives an actual tail index n with
F^[m](F^[n]p) in U. Rewrite by iterate_add_apply to obtain actual
entry at n+m. L1 proves convergence of that entire forward tail;
tendsto_add_atTop_iff_nat removes the prefix. Therefore

    forall p, Tendsto (fun n=>F^[n]p) atTop (nhds 0).   (G1)

No compactness-only inference, assumed omega classification,
assumed local entry or periodicity premise is used. One cluster
point and its exact axis orbit suffice.

## 10. Same original total, matrix, auxiliary, and both margins

For arbitrary C>0 and v>0, original_has_recurrence constructs the
literal same-K history with Q0=1/v,Q1=ones and seed=(kernel a,v).
The exact common-target cancellation from Section1 identifies its
recurrence with raw-target ones. G1 and logPairMap_iterate_history
therefore give anchoredLog(Q_n)->0, with the harmless +1 shift
removed by tendsto_add_atTop_iff_nat.

For every j, exponentiation of
log(Q_n,j/Q_n,0)->0 gives normalize 0 (Q_n)->ones. Apply the
unchanged ProjectiveReduction.R1_original with the ORIGINAL target
vectors C/3, actual hQ/hrec, equal masses and this derived positive
profile limit. R1 returns convergence of the WHOLE original matrix
history, with its exact original seed, and BOTH margins.

Finally evaluate scaledOutput at ones: rowDen=S and ordinary=ones,
so its entries equal C/[3S]*kernel a i j. This proves the explicit
limit, strictly positive factors and both margins asserted in
Section1, at the original common total. The final original theorem
does not accept a caller-supplied history or a scalar-convergence
hypothesis. Optional positive gauges/permutations are outside this
first literal top and require their own exact corollaries.

## 11. Proposed new modules and dependency discipline

Use a NEW lean/3x3/symmetric_complement_convergence source family,
namespace BDRS.SymmetricComplement. Proposed modules, in dependency
order (splitting purely algebraic bodies is allowed without changing
the route):

1. ComplementParameters: literal K, targets, ordinary response,
   positivity, fixed ones and common-target cancellation.
2. ComplementResponse: order/sign, P1/P2, any-pair envelope and
   honest produced lower-gap bound.
3. ComplementSector: actual Phi calculus, integer comparisons,
   sector and strict logarithm margin.
4. ComplementPairPowers: actual A-iterate/ModalEnergy transfer,
   bounded term ranges, b-powers and sharp initial-box estimates.
5. ComplementPairStorage: real sSup storage and all-gain contraction.
6. ComplementSynchronization: actual gain selection and invariant
   tube/geometric pair synchronization.
7. ComplementFiveLabels: finite weak-max/tie argument and one fixed
   synchronized coordinate pair for every actual history.
8. ComplementAxis: literal Mobius response, derived scalar API
   hypotheses and all exact axis histories attracted to zero.
9. ComplementLocalBasin: actual positive fixed-column frame/C1
   instantiation and derived open basin L1.
10. ComplementClusterEntry: generic compact cluster-to-basin lemma
    and actual positive-kernel all-pairs G1 client.
11. ComplementOriginalConvergence: SAME original recurrence/R1,
    explicit limit/factors and both original margins.

The existing ModalEnergy, ScalarBridge/ImplicitEnergy,
AnchoredLogDynamics, UniformAbsorber, PhysicalPairSmooth,
CoordinateConjugacy, ConjugatedPhysicalFamily,
PhysicalLocalCoordinates, FixedBallAttraction and
ProjectiveReduction sources are imported unchanged. In particular,
no part of the closed 3,833-line diagonal-trace chain is duplicated
or weakened. The previous ac1b6a6f 68-file closure and all other
frozen sources remain byte-identical.

## 12. Installed APIs read and final verification gates

The actual project source definitions/types above were read before
this route was written. Relevant installed Mathlib APIs were also
read directly:

* Analysis.Convex.Deriv: convexOn_of_deriv2_nonneg requires actual
  continuity on the set and both differentiabilities on its interior.
* Analysis.Convex.Function: ConvexOn's defining weighted endpoint
  inequality has nonnegative weights summing to one.
* Analysis.Calculus.Deriv.MeanValue: strictMono_of_hasDerivAt_pos
  and image_sub_le_mul_sub_of_deriv_le give the exact scalar API.
* Analysis.Calculus.MeanValue:
  Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le requires the
  actual derivative on the SAME convex closed ball.
* Order.ConditionallyCompleteLattice.Basic: le_csSup requires
  BddAbove and membership; csSup_le requires nonempty range.
* Topology.Compactness.Compact: IsCompact.exists_mapClusterPt
  requires the tail map filter to be supported on the compact set.
* Topology.ClusterPt: MapClusterPt.continuousAt_comp and
  MapClusterPt.frequently apply to the ACTUAL orbit filter; no
  subsequence choice or globally continuous zero-safe inverse is used.
* Analysis.SpecialFunctions.Log.Basic: log_mul/log_div/log_pow
  and strict monotonicity are used only with the displayed positive
  arguments/nonzero denominators. The geometric-power limit uses
  rho in [0,1), not a floating-point spectral estimate.

After all three independent full mathematical/API route gates,
implementation may proceed with at most one owned compiler at a
time. Before any formal promotion, freeze the complete new source
and import closure, exact canonical driver and top statements;
obtain independent full-body/hash/semantic gates from all reviewers;
then run author and coordinator whole-closure cold builds with
separate empty project caches. Check all ordered exit codes,
nonempty objects, main/private-copy hashes, actual terminal status
and exactly the standard propext/Classical.choice/Quot.sound axiom
set for every named top. A successful imported older theorem, a
paper gate, a partial module or a compiler that has not terminated
does not close this result. No new solver, interval run, period
exclusion, Python PASS axiom or README edit belongs to this route.
