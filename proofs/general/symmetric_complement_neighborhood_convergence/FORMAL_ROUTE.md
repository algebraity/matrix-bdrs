# Before-code route for joint physical convergence neighborhoods

Agent3, 2026-11-17 UTC. Complete mathematical and actual installed-API
route BEFORE new Lean implementation. The five-section analytic source
PROOF.md has SHA256
74251d4c8fdd84feaaf34fe69b8db2d8daf42670890e4588b781b0d179131dea.
The literal positive complementary base is now fully verified by the
frozen 134-module package08a6001f. Independent full root/Agent2/Agent4
route gates are required before ANY new Lean code for this follow-on.

## 1. Final literal original theorem and precise nearby scope

The principal proposed theorem has ONLY base hypotheses

    0<=a, a<1, C>0,

and derives an ambient OPEN set U of parameters

    Parameter (Fin 3) (Fin 3)
       =(H entries, row-target r entries, column-target c entries)

containing (kernel a,targets C,targets C), with kernel a=J-aI and
targets C_j=C/3. EVERY parameter in U is positive. For EVERY
(H,r,c) in U, EVERY original positive auxiliary v, and ONLY the
necessary condition sum r=sum c, it concludes

    exists positive l_i,b_j,
    actual original (H,v) matrices ->diag(l)*H*diag(b),
    sum_j l_i*H_ij*b_j=r_i,
    sum_i l_i*H_ij*b_j=c_j.

The nearby H is unrestricted inside U: no symmetry, circulant,
equal-entry, factorization or rank condition is imposed. The nearby
positive r,c need not be uniform and their common total may differ
from the BASE C. The set U is open in the FULL ambient parameter
space; original two-margin conclusions apply to its equal-total
members. Unequal-total nearby parameters are permitted in the
projective pair theorem, not in the two-original-margin conclusion.

There is no supplied local basin, entry time, work/energy bound,
scalar limit, nearby fixed point, base-convergence field or future-tail
hypothesis in the final literal-family theorem. Its base all-pairs
premise is discharged by the completed complementary Lean theorem.
The nonnegative a=1 endpoint is excluded. No quantitative or uniform
radius, arbitrary positive3x3 theorem or all-rank-three theorem is
claimed. The separate block-lift analytic corollary is NOT part of
this first formal client: its all-pairs base has not yet been formalized.

## 2. Intermediate generic adapter, with its hypotheses visible

The reusable helper physical_neighborhood_from_allpairs may be stated
for ANY finite nonempty row/column sets I,J and a chosen anchor j0.
It takes actual positive base K0,r0,c0, a positive base column b0,
normalization b0_j0=1, the literal fixed-column identity

    sinkhorn K0 r0 c0 b0=b0,

and attraction of EVERY frozen anchored pair to

    x0=(anchoredLog j0 b0,anchoredLog j0 b0).

These are explicit hypotheses of this GENERIC intermediate implication.
It does not purport to establish global convergence for an arbitrary
base K0. A separate base equal-total hypothesis is unnecessary: the
positive literal fixed-column identity already implies both fixed
output margins and equality of their totals. It is harmless to derive
that equality explicitly if an intermediate API requires it.

The output is an ambient open parameter set about (K0,r0,c0), contained
in positive data, on which ALL anchored pairs converge to one actual
fixed pair. No local norm, spectral gap, parameter absorber, entry time,
rank, nearby fixed-column or convergence budget is a supplied input.
All such physical ingredients are derived exactly as below.

This adapter follows the FULL body of frozen
PhysicalNeighborhood.rank_two_has_all_pairs_neighborhood. Its initial
rank-two call is replaced by the stated b0/fixed-column/all-pairs
inputs. The remaining physical construction is reused. No existing
rank-two file or statement will be edited, weakened or reinterpreted.

## 3. One fixed physical coordinate frame and an open positive box

Use the unchanged BDRS.RankTwoNeighborhood.PairState J j0 and actual
logPairMap K r c j0. The normed state space and its anchor remain fixed
while matrix and BOTH target vectors vary. Apply the already proved

    positive_fixed_column_has_contracting_pair_frame
      j0 hK0 hr0 hc0 hb0 hb0_anchor hfix.

It DERIVES one continuous linear equivalence Cframe to a Euclidean
space Y and q0 in[0,1), with

    ||Cframe(DF_base(x0)v)||<=q0*||Cframe v||.

The balanced channel, zero modes, transverse spectral gap and frame
are outputs of that frozen proof. No rank assumption is involved.
The frame is selected ONCE from the base and used for every nearby
state and parameter. Changing c does not change Y or that frame.

Invoke exists_positive_parameter_box on the BASE triple. It constructs
actual finite positive entry bounds b and places the base inside the
OPEN parameterBox b. Work temporarily on BoxParameters b I J, its
subtype with the inherited topology. box_parameter_positive supplies
the actual positivity of each matrix and both targets at EVERY such
parameter. No rank or equal-total condition is imposed on that box.

Let p0 be the base member of this subtype and define

    F(p,y)=coordinateConjugate Cframe
               (logPairMap p.K p.r p.c j0) y,
    D(p,y)=fderiv R (F p) y,
    center=Cframe x0.

The frozen box_conjugated_joint_continuous theorem provides global
joint continuity on BoxParameters times Y. Actual differentiability
comes from logPairMap_hasFDerivAt and coordinateConjugate_hasFDerivAt;
therefore every D is the TRUE Frechet derivative. The frozen
conjugated_state_derivative_continuousAt, composed with subtype.val,
gives the exact joint derivative continuity at (p0,center).

coordinateDerivative_norm_le transports the derived base-frame bound
to ||D(p0,center)||<=q0<1. The identity
logColumnMap_fixed_of_fixed_column, with 2*x-x=x, proves F_base x0=x0.
Its conjugate is fixed at center. This supplies exactly the physical
derivative/fixed-center inputs required by the generic openness API.

## 4. The compact absorber is derived for ALL nearby initial pairs

ParameterBox.box_common_absorber b j0 constructs the SAME compact,
convex anchored pair ball B0, of radius

    absorbingRadius b.lowK b.highK b.lowC b.highC,

for every positive parameter in the open box. Its conclusion is

    forall p in BoxParameters, forall x,
                  actual_F_p^[2] x belongs to B0.

The input and both initial directions are arbitrary. This is derived
from the actual finite positive column denominator bounds, not from a
pointwise convergence hypothesis or a trajectory-dependent box. The
row targets may vary because their positive values enter as weights.

Take B=Cframe '' B0. Compactness follows by the actual continuous
linear image. coordinateConjugate_iterate proves

    forall p,y, (F p)^[2] y belongs to B.

The helper's BASE all-pairs attraction is conjugated by the unchanged
coordinateConjugate_all_attracted theorem. Thus it applies on EVERY
point of B, including its boundary and pairs outside a canonical
current-ones initialization. A weaker original-slice hypothesis would
not suffice here and is not substituted.

## 5. Apply the existing complete local-to-global openness theorem

Use the unchanged theorem

    global_attraction_neighborhood F D hF hder p0 center
          hD hDlt hfixed hB habs hbaseY.

Its actual signature requires the continuous physical joint family,
the true derivative everywhere, derivative continuity ONLY at the base
center, strict base operator norm, fixed base center, one common compact
absorber after TWO steps and base ALL-pair attraction. Every input has
been supplied or DERIVED in Sections2--4.

For clarity, its existing proof constructs the closed local ball by
halving an open derivative neighborhood, proves the same-ball strict
Lipschitz estimate using Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le,
and controls center drift by joint parameter continuity. The unchanged
fixed_center_ball_attraction theorem derives invariance, a moving fixed
point, uniqueness in the ball and attraction there. No moving fixed
point or inverse-derivative premise is assumed.

At the base, its smaller OPEN target ball is invariant. Individual base
entry times on the common compact B form an open cover. The existing
compact_uniform_entry theorem takes a finite subcover, uses the maximum
entry time and invariance to DERIVE one finite uniform N. The existing
parameter_uniform_entry theorem uses joint continuity of the FINITE
iterate and the compact tube lemma to transport that entry to a
parameter neighborhood. It does not assume uniform convergence.

Every nearby pair first enters B after two steps and then the local
ball after N more. Hence the result covers its WHOLE forward history.
This reuses the fully proved finite-cover/Banach mechanism; no new
conditional convergence helper is treated as an unconditional base fact.

## 6. Return an AMBIENT open set and the actual physical pair limit

The generic theorem returns an open set V in the positive-box subtype.
Set U=Subtype.val '' V. Because parameterBox b is open, the installed
IsOpen.isOpenMap_subtype_val API proves that U is open in the FULL
ambient Parameter I J space. The base lies in U by its actual box
witness. Every p in U has a representative in V and therefore derives
the positive H,r,c fields via box_parameter_positive.

For such a parameter the generic theorem supplies a fixed y in Y and
ALL conjugate iterates tending to y. Pull back by Cframe.symm. The
identity coordinateConjugate_iterate and continuity of the inverse
linear equivalence give ONE physical fixed pair z and

    forall x, actual_F_theta^[n] x ->z.

The fixed-state identity is pulled back explicitly as well. It forces
the CURRENT and PREVIOUS components to coincide, because the actual
second component is the previous current component. No equality of
nearby raw target totals is needed for this projective assertion.
Do NOT assert a raw fixed column for unequal-total nearby data.

## 7. The literal complementary base discharges EVERY base premise

The first formal client fixes Index=Fin 3, j0=0, K0=kernel a and
r0=c0=targets C from the completed BDRS.SymmetricComplement package.
Positivity is kernel_pos ha1 and targets_pos hC. Take b0=ones;
its positivity and anchor value are immediate. The frozen identities

    sinkhorn_uniform_eq ha1 hC ones_pos,
    ordinary_ones ha1

prove the literal fixed column at the ORIGINAL C/3 target scale.
anchoredLog_ones_zero identifies its pair center with zero.

The frozen all-pairs theorem complement_all_pairs_attracted ha0 ha1
is stated for raw targets ones. Its use at targets C must be justified
by an EXACT equality of actual anchored pair maps, not by an informal
target normalization argument. For any anchored input x, exp(x)>0.
The frozen logMap_eq_log_sinkhorn theorem identifies each actual log
output with log of the literal ordinary response. At both output
coordinate j and anchor0, sinkhorn_uniform_eq gives the same raw-target
ones response. Subtracting those log outputs proves

    logColumnMap K0 (targets C) (targets C) 0 x
         =logColumnMap K0 ones ones 0 x,

and therefore equality of the WHOLE current-first pair functions.
Finite iterate equality then transfers the completed all-pairs
attraction to the base target vectors C/3. No scalar trajectory,
convergence rate or entry time is requested from the caller.

Instantiate physical_neighborhood_from_allpairs with these derived
objects. Its final literal-family pair theorem now has ONLY
0<=a<1 and C>0 as base hypotheses. a=0 is included by the completed
rank-one branch; no positivity argument at a=1 is attempted.

## 8. SAME original H, arbitrary nearby targets and BOTH margins

For each (H,r,c) in the returned U, derive hH,hr,hc and ALL physical
pair attraction from the generic adapter. For any positive original
auxiliary v and the necessary equality sum r=sum c, apply unchanged

    original_converges_of_all_pairs_attracted
              0 hH hr hc hmass hv hatt.

This frozen theorem constructs the literal SAME original recurrence
Q0=1/v,Q1=ones, derives its positive normalized column limit, and uses
the proved R1_original reconstruction. It returns positive factors of
the SAME H, convergence of the WHOLE original matrix history, and
BOTH individual original marginals r,c. The nearby common total is
not replaced by1 or required to equal the BASE C.

The actual nearby positive profile is exp of the anchored pair limit;
at equal target totals R1 derives its raw fixed-column property. No
nearby scaling factors, balancing coupling, auxiliary scalar limit or
universal scalar-convergence premise is supplied. At the exact base,
the already completed theorem gives the explicit balanced limit, but
no closed formula for general nearby factors is asserted.

## 9. Proposed source family and immutable dependencies

Use a NEW lean/general/symmetric_complement_neighborhood_convergence
family and a new namespace, for example BDRS.ComplementNeighborhood.
The complete required source plan is small:

1. PhysicalNeighborhoodFromAllPairs.lean: generic actual physical
   adapter from Sections2--6, with its base hypotheses explicit.
2. ComplementTargetScale.lean: exact common-uniform-scale identities
   for actual log column/pair maps and the derived literal base data.
3. ComplementNeighborhood.lean: literal Ka all-pairs neighborhood and
   SAME-original nearby H/r/c/v theorem from Sections7--8.

Import the frozen ParameterBox, GenericNeighborhood,
PhysicalLocalCoordinates, ConjugatedPhysicalFamily,
CoordinateConjugacy, UniformAbsorber and OriginalNeighborhood APIs;
the completed complementary base may be imported through its final
original/convergence module. Reuse rather than edit/refactor the old
PhysicalNeighborhood or OriginalNeighborhood files.

The completed134-module/141-file complementary package08a6001f and
the old132-file neighborhood package9c083099 remain byte-identical,
as do all other closed packages. The analytic openness13-file packet
be1bda88 is also held unchanged; adding this separate route does not
change its report or proof. The analytic three-block lift6aa6fe8d is
NOT imported as a Lean axiom or an unformalized base premise. A future
block-lift formal client requires its own complete all-pairs derivation.

## 10. Actual API audit and required final gates

Before this route, the entire current bodies of ParameterBox,
CompactFiniteEntry, GenericNeighborhood, PhysicalNeighborhood,
OriginalNeighborhood, PhysicalLocalCoordinates,
ConjugatedPhysicalFamily and CoordinateConjugacy were read directly.
Their exact types were checked against every argument above. In
particular:

* BoxParameters has only a topological parameter subtype; the complete
  contraction space is the fixed Euclidean state Y.
* box_common_absorber returns one compact convex B0 and TWO-step
  absorption for ALL box parameters and ALL initial states.
* global_attraction_neighborhood supplies the moving fixed point and
  full nearby ALL-pair attraction after deriving compact uniform entry.
* The convex mean value API uses the true derivative on the SAME
  closed ball. Parameter derivative continuity is at the base center.
* parameter_uniform_entry uses joint finite-iterate continuity and
  generalized_tube_lemma on a compact state set; it has no uniform
  asymptotic-convergence premise.
* The ambient image is open because the parameter box is open;
  equality of target totals is a predicate in the ORIGINAL conclusion.
* original_converges_of_all_pairs_attracted uses the actual canonical
  seed and R1_original; it requires equal totals and preserves them.

All three independent complete mathematical/installed-API route gates
must close before specialized new Lean implementation. Then freeze the
whole new source/import/canonical-driver closure and obtain independent
full-body/hash/semantic gates. Two actual complete canonical builds
must start from different empty project caches, preserve every frozen
main/private source hash, have the exact ordered zero exits and
nonempty objects, and show only the standard three axioms at all named
tops. Both tool terminal statuses must be consumed and the receipts
reconciled before formal promotion. A paper gate or imported base
theorem alone does not certify this new physical original client.
No solver, interval experiment, Python PASS premise or README edit is
part of this route.
