# Before-code formal route for one globally synchronized column pair

Agent3, 2026-11-17 UTC. Complete mathematical and actual-API route
BEFORE specialized Lean source or compiler use. The independent
analytic sources are Agent2's 247-line global sector proof `acc8ddfe`
and its separate 149-line positive pair-symmetric extension `ed4d7df7`.
Their final canonical copies are `SECTOR_CRITERION.md` and `PROOF.md`
in this directory. The route receipt pins the reviewed private bytes
as well as the copies if publication has already occurred.

No earlier Lean, analytic packet, compiler receipt or README is edited.
All Root/Agent2/Agent4 full mathematical and ACTUAL-API route gates
must close before ANY new specialized Lean file or compiler invocation.
Source freezing, three full-body reviews and TWO independent complete
empty-project-cache builds remain later, separate obligations.

## 1. Exact scope, physical conventions and final statements

The generic theorem has any finite nonempty row type I and exactly
three columns J=Fin3. Its kernel K is positive, targets r,c are
positive with equal ORIGINAL total, and every positive cumulative
initial pair is included. Fix columns0,1 as the synchronized pair
and anchor at column2. The only extra generic premise is the finite,
ALL-input sector condition defined in Section2. No supplied fixed
point, scalar convergence, compact orbit, local basin, entry, work,
energy, future velocity or rank hypothesis appears in this theorem.

The concrete theorem DERIVES that sector for

    K(a,e)=[[a,1,1],[1,a,1],[1,1,e]],
    a>0, e>0, (abs(a-1)/(a+1))^2<=11/16.

Both original target vectors are C/3, with arbitrary C>0. The third
diagonal e is unrestricted beyond positivity. The result includes
rank loss and indefinite positive kernels; no PSD premise is inserted.
The full intervals1/5<=a<=5 and the older enhancement family
J+diag(b,b,d), b,d>0, under its squared-gain criterion are derived
clients. Positive row/column gauges and a fixed simultaneous relabeling
are included with their OWN original canonical seeds and auxiliaries.

Final claims include whole normalized cumulative-profile convergence,
whole literal original matrix convergence, positive factors of the
SAME input, and BOTH original target margins at their original total.
For the concrete family the limit and factors are explicit (Section10).
There is no claimed convergence for arbitrary positive3x3/m-by-3 data,
nor for paired parameters outside the stated squared-gain condition.

Use the existing conventions without replacing their states:

    extrap Q n=Q(n+1)^2/Qn,
    sinkhorn K r c z=c/[K^T(r/(Kz))],
    sinkhorn K r c (extrap Q n)=Q(n+2), n>=0.

The current-first anchored pair is
`(anchoredLog 2 Q(n+1),anchoredLog 2 Qn)`.
The exact original constructor has Q0=1/v_initial and Q1=ones.
No arbitrary initial pair is declared to be already produced.

## 2. One all-input sector, including ties and both signs

All new sources use namespace BDRS.PairedColumnSynchronization and
directory `lean/3x3/paired_column_synchronization_convergence`.
Define `Col := Fin 3`, `SmallCol := Fin 2`, and

    pairGap z=log(z0/z1),
    GlobalPairSector K r c :=
      forall z>0,
        (0<=pairGap z ->
           0<=pairGap(Sz) and pairGap(Sz)<=tubeR*pairGap z)
        and
        (pairGap z<=0 ->
           tubeR*pairGap z<=pairGap(Sz) and pairGap(Sz)<=0),
    tubeR=11/16, tubeRho=99/100.

Reuse these constants from ComplementPairPowers. The property is
about the SAME sinkhorn map and ALL positive inputs, not only an
axis, bounded tail or small-gap neighborhood. At zero gap both
branches force zero output gap. Positivity and strict monotonicity
of log then DERIVE the physical tie law

    AxisOutputTie K r c :=
      forall z>0, z0=z1 -> Sz0=Sz1.

At a nonzero real input gap d, divide its actual output gap by d.
The two sign branches give a gain t in[0,tubeR]. At d=0 choose t=0.
Thus for EVERY positive input there is an actual gain with

    pairGap(Sz)=t*pairGap z, 0<=t<=tubeR.       (1)

For a real anchored log vector x, exponentials are positive, and
the difference of two anchored output coordinates is exactly the
raw log response ratio. At an anchored pair p put

    G(p)=(p.current0-p.current1,p.previous0-p.previous1).

The actual logPairMap F therefore satisfies, with one gain depending
on this actual p,

    G(Fp)=linearPairStep t (G p),
    linearPairStep t (d,b)=(2t*d-t*b,d).        (2)

No positive-history realization is required to prove(2): use exp of
the literal real extrapolated log input. Existing history APIs later
bind real pair iterates to each actual positive original history.

## 3. Reuse only the dimension-free real-pair storage

The unchanged files ComplementPairPowers and ComplementPairStorage
prove for ALL real pairs z and ALL gains0<=t<=11/16:

    N(linearPairStep t z)<=rho*N(z),
    abs(z.first)<=N(z),
    abs(2z.first-z.second)<=(rho/r)*N(z),
    N(z)>=0, rho=99/100<1.                    (3)

Here N is literally `pairStorage`; its finite supremum, power bounds
and zero-gain branch are already kernel checked. These real-pair
lemmas have no kernel, produced-profile, low-gap or tube-invariance
premise. DO NOT instantiate `real_tube_converges` by forgetting its
small initial gaps; DO NOT import a Fin3 actual-history theorem as
an all-input statement.

Induct directly on n using(2),(3):

    N(G(F^[n] p))<=rho^n*N(G p), EVERY p.      (4)

The geometric right side tends to zero. The first-coordinate bound
gives the current gap limit. Either shift the actual pair orbit by
one step for the previous gap, or use

    abs(z.second)<=[2+rho/r]*N(z)

from(3). Both state gaps therefore tend to zero for the WHOLE
sequence, without an entry assumption or a restriction on initial
amplitude. Actual output backgrounds may vary arbitrarily.

## 4. Root-owned literal3-to-2 axis merge and its exact interfaces

Root owns ONLY the new `SectorAxisMerge.lean`. It imports the new
SectorParameters and unchanged actual log/response definitions.
All generic row types stay finite nonempty; no row proportionality
or original auxiliary constancy is assumed. Public names/signatures:

    groupKernel K i := ![K i 0+K i 1,K i 2],
    groupTargets c := ![c0+c1,c2],
    profileLift q := ![q0,q0,q1].

Export `groupKernel_pos hK`, `groupTargets_pos hc`,
`sum_groupTargets c`, and `profileLift_pos hq`. The latter sum
identity is sum(groupTargets c)=sum c, so the ORIGINAL total is
retained. Grouping columns does NOT add a grouped mass to each
individual column of the original model.

For q>0 the row denominator is exactly

    rowDen K (profileLift q) i
                 =rowDen (groupKernel K) q i.

If Dj are the original column denominators at that SAME input,
the first grouped denominator is D0+D1. The physical tie law gives
c0/D0=c1/D1=:s, so

    (c0+c1)/(D0+D1)=s.

All Dj and both targets are strictly positive. This proves the
requested `sinkhorn_profileLift hK hr hc hTie hq`:

    sinkhorn K r c (profileLift q)
      =profileLift(sinkhorn (groupKernel K) r (groupTargets c) q). (5)

This statement requires hTie, which Section2 DERIVES from the sector.
It is not an unconditional merge of arbitrary nonproportional columns.
No mass assumption is needed for the algebra(5).

Export `profileLift_extrap Q n`; copying coordinates commutes exactly
with componentwise squares/division, including the totalized Lean
operations. Positivity is imposed only at subsequent physical uses.

Define the continuous linear coordinate-copying maps

    axisLogLift : anchorSpace (1:Fin2) -> anchorSpace (2:Fin3),
    axisPairLift : PairState Fin2 1 -> PairState Fin3 2.

Their coordinates are the same0,0,1 lift. Export their continuity,
`anchoredLog_profileLift` for positive q, and the exact identities

    logColumnMap_axisLift hK hr hc hTie x,
    logPairMap_axisLift hK hr hc hTie p,
    logPairMap_axisLift_iterate hK hr hc hTie p n.       (6)

The anchors1 and2 are corresponding physical coordinates, so there
is no unaccounted normalization constant in(6). Iteration follows by
ordinary induction. Finally export

    axisPairLift_preimage p
      (hcur:p.current0=p.current1)
      (hprev:p.previous0=p.previous1) :
      exists q,axisPairLift q=p.

Construct q from each original coordinate0 and the zero anchored
coordinate2. This is an inverse ONLY on that two-state axis. It
does not assign a grouped predecessor to an arbitrary off-axis pair.

## 5. The verified all-pair rank-two theorem derives a common axis fixed point

Let L=groupKernel K, d=groupTargets c. L>0, r>0,d>0 and
sum r=sum d follow from the original assumptions and Section4.
The installed theorem `Matrix.rank_le_card_width L` gives
rank L<=card(Fin2)=2. This rank bound is INTERNAL, not a final
physical hypothesis. Apply the actual existing theorem

    BDRS.RankTwoNeighborhood.rank_two_all_pairs_attracted
      (1:Fin2) hL hRank hr hd hMassGrouped.

Its implementation calls the fully verified actual API
`RankTwoAllPairs.positive_rank_two_history_has_profile_limit` on
K diag(Q1), so it covers EVERY positive cumulative starting pair,
not merely the original-current-one initialization. The route pins
BOTH source bodies, plus rank-two-neighborhood PROOF Section2.

The result DERIVES u2>0, u2(1)=1, sinkhorn L r d u2=u2, and
ALL real anchored-pair attraction to its repeated log direction.
Put u3=profileLift u2. Equations(5),(6) derive u3>0, u3(2)=1,
sinkhorn K r c u3=u3 and attraction of EVERY exact original axis
pair to star=(anchoredLog 2 u3,anchoredLog 2 u3).

This supplies existence of the generic positive fixed direction
before invoking any local theorem. No new optimization/existence
theorem, scalar profile premise or a separately supplied full-system
fixed point is required. If a later client has an explicit fixed
column, unchanged `normalized_fixed_column_unique` identifies it
with u3 after positive anchor normalization.

## 6. Derive a genuine full-system open local basin at that fixed direction

New `SectorLocalBasin.lean` proves a reusable generic statement for
finite positive I-by-J data at ANY derived positive fixed column b
with b(j0)=1. Only hK,hr,hc,hb,hb0,hfix are inputs to this helper.
Its all-pair client supplies them from Section5; no local-stability
field remains in either final physical theorem.

Use `positive_fixed_column_has_contracting_pair_frame` unchanged.
It derives a linear equivalence C from the actual pair space to
a finite Euclidean modal space and q0 in[0,1) such that

    norm(C DF(star)v)<=q0*norm(Cv).

This theorem uses the actual balanced Gram channel, includes its
zero/nilpotent modes, and assumes NO rank, matrix spectrum or PSD
condition. In particular negative eigenvalues of K(a,e) are not
mistaken for eigenvalues of the ordinary log-map derivative.

Let g=coordinateConjugate C F and center=C star. The existing
coordinateDerivative_norm_le and HasFDerivAt conjugacy give
norm(Dg(center))<1. `conjugated_state_derivative_continuousAt`
at ((K,r,c),center) gives continuity of the ACTUAL state derivative.
Choose qr strictly between its norm and1, then a positive ball
radius R whose CLOSED ball still has derivative norm<=qr.
Convex MVT gives LipschitzOnWith qr on that closed ball.

The actual fixed column gives F(star)=star, hence g(center)=center.
The unchanged `fixed_center_ball_attraction` applies with ZERO center
drift. Its uniqueness identifies the derived Banach fixed point with
center. Pull the open ball back through C. This yields an OPEN U
containing star and attraction to star of EVERY original pair in U.

This is the full ComplementLocalBasin argument at a nonzero derived
center, with all kernels/targets generic. Its proof is ported into
a NEW module, never by editing the old frozen source. It derives
existence and attraction; it does not assert an explicit radius.

## 7. Actual compact absorption, one axis cluster and finite local entry

Existing `exists_positive_parameter_box (K,r,c) hK hr hc` produces
finite positive lower/upper bounds for K and c. Feed their weak
bounds into `common_compact_absorber (j0:=2)`. It gives a genuine
compact pair ball B and F^[2]p in B for EVERY initial real pair p.
This uses only original positivity; the first two arbitrary profiles
do not need to be already produced or bounded.

For each p the tail F^[n+2]p lies in B. The installed
`IsCompact.exists_mapClusterPt` produces a cluster point x of that
tail. `MapClusterPt.of_comp` with the Nat shift transfers it to
the WHOLE actual pair orbit. The continuous current/previous gap
evaluations and Section3 force BOTH gaps of x to be zero.
Use the actual `MapClusterPt.continuousAt_comp` and Hausdorff real
limit uniqueness; no recurrence is assigned to a fictitious limit
profile outside the state space.

Root's exact axis preimage and semiconjugacy(6), together with the
Section5 all-pair theorem, prove that x's OWN full forward orbit
converges to star. Apply the already closed generic theorem

    BDRS.SymmetricComplement.attracted_cluster_implies_attraction
      hF hU hStar hBasin hCluster hAxisAttraction.

It uses MapClusterPt.frequently on the finite-iterate preimage of U
to DERIVE actual finite entry. It does not assume that compactness
alone supplies entry, or that an arbitrary nearby history follows
the limiting axis orbit forever. The result is ALL original real
pair histories attracted to the SAME derived star.

Proposed main export `sector_all_pairs_attracted` returns the
positive normalized fixed u3, its physical fixed equation, and
ALL-pair anchored attraction. No energy, work, eventual velocity,
scalar convergence, rank or local-entry premise is retained.

## 8. Honest profile and original-matrix completion

For any positive actual cumulative history, the unchanged
`logPairMap_iterate_history` identifies its iterates with actual
current/previous anchored logs. Taking the second coordinate of
Section7's whole-pair limit gives anchoredLog(Qn)->anchoredLog(u3).
Coordinatewise continuous exp and positivity give

    normalize 2 (Qn) -> u3.

Use `original_has_recurrence hK hr hc hv` for the SAME original
kernel and arbitrary positive original auxiliary. Its `seed K Q`
is EXACTLY (K,v), rather than a gauged or restarted input.
The unchanged `R1_original 2` gives the whole original matrix limit
`scaledOutput K r c u3` and BOTH original margins.

Since the fixed equation is already known,

    left_i=r_i/rowDen K u3 i>0, right_j=u3_j>0,
    scaledOutput K r c u3 i j=left_i*Kij*right_j.

Thus the generic export `sector_original_converges` has the exact
existential positive-factor conclusion for arbitrary original r,c
of equal total. It assumes the ALL-input sector only as the stated
generic finite criterion. The concrete exports below DISCHARGE it.
Its implementation may call the already checked generic
`original_converges_of_all_pairs_attracted` unchanged: its proof is
exactly the original constructor/log-exp/R1 completion just described,
and its declaration has NO rank premise despite its source directory.
The new wrapper therefore need not duplicate that existing proof.

## 9. Broader positive paired family: actual all-input sector derivation

New PairedResponse defines K(a,e), common targets C/3 and a raw
ordinary map with row/column targets one. Direct finite-sum algebra
proves that multiplying BOTH targets by C/3 cancels from the SAME
response, for C>0. Its actual row denominators at z>0 are

    m0=a*z0+z1+z2, m1=z0+a*z1+z2,
    m2=z0+z1+e*z2, wi=1/mi.

All denominators are positive for a,e>0. The response ratio is

    S0/S1=(w0+a*w1+w2)/(a*w0+w1+w2).

The exact numerator difference is
(a-1)^2*(z0-z1)/(m0*m1). Consequently the response gap has the
SAME sign as the input gap, including a=1 and exact ties.

To handle both a>1 and a<1 without an unjustified increasing-map
premise, prove the elementary SAME-input damping lemma

    X,Y>0, w>=0 =>
    abs(log((X+w)/(Y+w)))<=abs(log(X/Y)).       (7)

Its two cases X<=Y and Y<=X follow from the exact ratio lying
between1 and X/Y and monotonicity of log. This is a finite ratio
bound, not removal of a physical row from the recurrence.

Put f_a(R)=(1+a*R)/(a+R), R>0, and
psi_a(t)=log f_a(exp t). Positivity guards hold for ALL real t.
Differentiate using the actual HasDerivAt.log/div/exp APIs:

    psi_a'(t)=(a^2-1)/[a(exp t+exp(-t))+a^2+1].

For x=exp t>0, x+1/x>=2 follows from (x-1)^2/x>=0.
The denominator is therefore at least(a+1)^2. Since
abs(a^2-1)=abs(a-1)*(a+1), its derivative magnitude is bounded
by kappa=abs(a-1)/(a+1). The installed scalar convex MVT on
Set.univ gives abs(psi_a(t))<=kappa*abs(t), because psi_a(0)=0.

Apply(7) first to the common z2 in m0,m1, obtaining
abs(log(m0/m1))<=kappa*abs(log(z0/z1)). Apply it a SECOND time
to common w2 in the output ratio. Here w1/w0=m0/m1 EXACTLY.
The second application gives

    abs(log(S0/S1))<=kappa^2*abs(log(z0/z1)).  (8)

This derivation is valid even when BOTH half maps reverse for a<1.
Combining(8), the exact sign square and kappa^2<=11/16 proves
GlobalPairSector for the literal K and its common-C targets at
EVERY positive input. It is not merely a local derivative bound.

## 10. Explicit limit, old clients, gauges and fixed relabeling

New PairedScaling defines

    R=(sqrt(1+4e(a+1))-1)/(2e)>0,
    q=![1,1,R], H=a+1+R>0,
    Mstar i j=(C/(3H))*q_i*K(a,e)ij*q_j.

Positive square-root algebra gives eR^2+R=a+1. Direct multiplication
then gives q_i*(Kq)_i=H for EVERY i. This derives the physical
fixed-column equation for BOTH targets C/3. Normalize q at column2
and use `normalized_fixed_column_unique` to identify Section7's
derived fixed u3. Positive homogeneity of response/output removes
the scalar normalization from its actual matrix limit.

Explicit row factors are C*q_i/(3H), column factors q_j. Every
row and column sum is C/3, with no target normalization left in
the original conclusion. The actual canonical auxiliary remains
arbitrary. The determinant identity

    det K=(a-1)*[(a+1)*e-2]

can be recorded by finite ring algebra; neither its nonzero value
nor a rank hypothesis is required in the top theorem.

Derive the old enhancement client by a=1+b,e=1+d, b,d>0. Its
gain is exactly(b/(b+2))^2. Derive the interval client1/5<=a<=5
by elementary sign cases giving kappa<=2/3, hence kappa^2<=4/9.
No positive e bound is introduced in either client.

For positive diagonal factors D,E and a fixed permutation sigma of
Fin3, let Hinput_ij=D_i*K(a,e)(sigma i)(sigma j)*E_j. Reindexing
finite sums and cancelling the positive row factors derives

    S_Hinput(z)_j
      =[S_K(fun l=>E_(sigma^-1 l)*z_(sigma^-1 l))]_(sigma j)/E_j. (9)

Both targets are uniform, so their permutation is exactly unchanged.
Given an ACTUAL Hinput history, the positive profiles
Z_n,l=E_(sigma^-1 l)*Q_n,(sigma^-1 l) satisfy K's literal
second-order recurrence: fixed scaling and relabeling commute with
extrapolation. Apply the concrete all-pair theorem to THIS derived
history, then transfer normalized directions back and apply
R1_original directly to Hinput and ITS own canonical seed.

The explicit limit is Mstar(sigma i,sigma j). Its factors of the
SAME Hinput are C*q_(sigma i)/(3H*D_i), q_(sigma j)/E_j. Thus
the numerical gauge cancellation and both ORIGINAL C/3 margins
are literal. No transverse trajectory is assigned a component past.

## 11. New files, disjoint ownership and truthful formal boundaries

Planned modules, with necessary changes in split allowed only if
their statements/proofs retain this reviewed route:

    SectorParameters          Agent3: exact physical criterion/types.
    SectorAxisMerge           Root ONLY: all Section4 interfaces.
    SectorSynchronization     Agent3: global gain/storage/whole gaps.
    SectorLocalBasin          Agent3: universal derived local helper.
    SectorAllPairs            Agent3: rank2 axis/compact/cluster closure.
    SectorOriginal            Agent3: ALL profiles/SAME-original margins.
    PairedResponse            Agent3: exact broader all-input criterion.
    PairedScaling             Agent3: explicit root/fixed/limit algebra.
    PairedClients             Agent3: concrete/old/range/gauge/relabel tops.

Root's component exports are conditional ONLY on the explicit physical
tie premise; SectorParameters derives it from the generic criterion.
All original-dynamics predicates are discharged in the concrete tops.
No pre-existing statement or source is weakened or modified.

The later thin all-pairs-openness adapter is logically available after
this base closes, but is NOT required to finish this route. No new
radius, openness, boundary-zero-entry, arbitrary-target concrete
client, unrestricted three-column theorem or positive-parameter
range outside(1) is included silently. No solver/CAS/numerical
program or period search is proposed.

## 12. Actual API reads, immutable source pins and final validation gates

The companion route receipt hashes every actual project and installed
source read. Critical actual project declarations are:

* ComplementPairStorage.pairStorage_gain_contract: ALL real pairs,
  gains0<=t<=tubeR; no physical/tube premise.
* RankTwoAllPairs.positive_rank_two_history_has_profile_limit:
  arbitrary positive Q0,Q1 of SAME kernel via K diag(Q1), actual
  recurrence and equal original target totals.
* RankTwoGlobalAttraction.rank_two_all_pairs_attracted: DERIVED
  common positive fixed column plus ALL real anchored-pair attraction.
* PhysicalLocalCoordinates.positive_fixed_column_has_contracting_pair_frame:
  positivity and an actual positive normalized fixed column only.
* ConjugatedPhysicalFamily.conjugated_state_derivative_continuousAt,
  AnchoredPairDerivative.logPairMap_hasFDerivAt, and the exact linear
  coordinateDerivative/coordinateConjugate APIs.
* FixedBallAttraction.fixed_center_ball_attraction: complete space,
  positive radius, q<1, actual CLOSED-ball Lipschitz bound and center
  drift bound; all are derived here, with drift zero.
* UniformAbsorber.common_compact_absorber and ParameterBox's actual
  positive finite bounds; no trajectory bound is supplied.
* ComplementClusterEntry.attracted_cluster_implies_attraction:
  actual continuous map/open basin/one actual cluster whose OWN
  forward orbit converges, not an assumed original finite entry.
* ProjectiveReduction.original_has_recurrence and R1_original:
  SAME original input/auxiliary/equal total and BOTH final margins.
* OriginalNeighborhood.original_converges_of_all_pairs_attracted:
  rank-free original positive-factor completion from precisely the
  ALL-pair convergence derived here, not a rank-two-only client.

Installed API hypotheses have been read directly: Matrix.rank_le_card_width;
IsCompact.exists_mapClusterPt with its genuine NeBot/map-filter bound;
MapClusterPt.of_comp, continuousAt_comp and frequently; scalar and
vector Convex mean-value inequalities with the stated convex-domain
and derivative bounds; HasDerivAt.log/div/exp; Real logarithm positivity
and quotient identities; Real square-root positivity/square identity;
Equiv.sum_comp/Fintype.sum_equiv and finite iterate/tail-shift APIs.
The sqrt bound uses only exact algebra; no root approximation occurs.

The receipt rechecks all explicitly inherited frozen manifests and
README. No new Lean source exists at author route freeze. Once ALL
three saved route reviews close, implementation may begin in the new
family, with each agent owning only its assigned compiler handles.
Every nonzero attempt remains a nonzero attempt until corrected and
actually consumed. No preliminary incremental result is a final gate.

After actual clients compile: reconstruct the literal transitive import
DAG, freeze ALL source/math/driver pins and named top axioms, obtain
three full final-body/API reviews, then run TWO separate complete
canonical builds with EMPTY project caches. Reconcile their actual
terminal ledgers, nonempty objects, every allowed axiom report and
all named exact Std3 tops, both private source copies, full object/log
bytes and inherited pins. Publish only separate honest formal records
after those gates. No frozen analytic report is retroactively edited.

The original four-agent unrestricted small-shape objective remains
ACTIVE. This route formalizes a complete new all-start criterion and
its broad paired-positive client; it does not pay the general signed
changing-mass transport, arbitrary active interactions or all-input
positive matrix convergence problem.
