# Actual three-block complementary convergence: before-code formal route

Agent3, 2026-11-17 UTC. Complete mathematical and installed-API route
BEFORE new Lean code. All three independent full route gates must close
before implementation. This route preserves every closed source packet.
It implements the fully reviewed PROOF.md, SHA6aa6fe8d, and then uses the
now certified generic physical-neighborhood adapter. No analytic proof,
runtime status, supplied scalar limit or unproved block-base attraction
is imported as a Lean premise.

## 1. Exact data and final statements

Use finite nonempty row and column types I,J and Index=Fin 3. Given
surjective pi:I->Index and tau:J->Index, let

    0<=a<1, C>0, d_i>0, e_j>0, r_i>0, c_j>0,
    sum_(pi(i)=u) r_i=C/3, sum_(tau(j)=v) c_j=C/3.

The ORIGINAL kernel and explicit positive profile are

    H_ij=d_i*k_a(pi(i),tau(j))*e_j,
    p_j=3*c_j/(C*e_j), S=3-a>0.

The first principal top will prove ALL positive cumulative-pair histories
of SAME H,r,c converge projectively to p. Equivalently, at ANY original
column anchor j0, the actual anchored-log pair map attracts EVERY real
pair to (anchoredLog(j0,p),anchoredLog(j0,p)). No produced-shape premise
is imposed on either initial vector.

The original theorem, for EVERY positive original auxiliary v, proves

    ((bdrsStep r c)^[n] (H,v)).matrix -> Mstar,
    Mstar_ij=3*r_i*c_j*k_a(pi(i),tau(j))/(C*S),
    left_i=r_i/(d_i*S), right_j=p_j,
    Mstar_ij=left_i*H_ij*right_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=c_j.

Both original totals equal C as a DERIVED block-sum identity; their
equality is not a separate dynamical hypothesis. A corollary accepts an
arbitrary H with its literal displayed factorization, rather than
changing the original input to a gauge-normalized matrix.

Only AFTER the all-pair top is proved, a second principal top will
derive an AMBIENT open neighborhood of (H,r,c). Every nearby positive
matrix/target datum at THEIR arbitrary common total, with EVERY positive
original auxiliary, converges to positive factors of that SAME nearby
matrix and BOTH individual nearby margins. Nearby matrices need not
retain the block structure or its block-mass equalities. No effective
radius or arbitrary positive rank-three convergence claim is made.

## 2. Existing generic interfaces and their limits

`BDRS.GroupedRows` in GroupedRows.lean is genuinely finite-generic.
Its groupMass is the sum over an arbitrary finite row fiber, and

    sinkhorn_grouped hN ha hz
      : S_(groupedMatrix N pi d),r,c(z)
          =S_N,groupMass(pi,r),c(z).

The theorem assumes positivity of N,d,z, without requiring grouped
columns, uniform targets or a canonical auxiliary. Its exact colDen
and rowDen lemmas apply to our H. Its full original_matrix_lift also
handles arbitrary auxiliaries, but the final client below can use the
existing R1_original reconstruction directly.

`BDRS.PositiveColumnSplit.sum_fibers` is also finite-generic:

    sum_b f_b*fiberMass(tau,beta,b)
      =sum_j f_(tau(j))*beta_j.

It is the finite-sum primitive for the new column-push algebra. Existing
`PositiveColumnSplit.original_state_lift` requires its auxiliary to be
`vectorLift tau v`, constant within every fiber. That hypothesis is NOT
available for arbitrary original starts and will NOT be applied to
them. Its exact state-lift theorem remains valid on its stated domain.

Existing `BDRS.GroupedColumns` push/lift/extrapolation lemmas have their
base type hard-coded to Fin 2. They cannot be instantiated at Fin 3.
A new thin finite-generic column algebra, in the NEW source family,
will derive the needed identities using the existing sum_fibers.
No frozen two-column source is edited or silently generalized.

## 3. Finite-generic column push/lift algebra

For a positive base B:L->Jbase->R, write the split column type A and
a surjection g:A->Jbase. Let column weights e_a>0 and individual
targets c_a>0. Define

    N_ia=e_a*B_i,g(a), Cbar_b=sum_(g(a)=b)c_a,
    G(z)_b=sum_(g(a)=b)e_a*z_a,
    weight_a=c_a/[e_a*Cbar_g(a)],
    L(U)_a=weight_a*U_g(a).

All Cbar and G(z) are positive, using surjectivity, positivity and
one witnessed positive term in a nonnegative finite sum. The generic
finite identities, with every division guarded, are

    rowDen N z i=rowDen B (G z) i,
    colDen N R z a=e_a*colDen B R (G z) (g a),
    S_N,R,c(z)=L(S_B,R,Cbar(G z)),
    G(L(U))=U.                                       (1)

The first is sum_fibers with beta_a=e_a*z_a. The second factors
the fixed e_a out of the row sum. In the third, cancel Cbar_g(a)
against its positive denominator; its coordinates are

    c_a/[e_a*D_g(a)]
      =[c_a/(e_a*Cbar_g(a))]*[Cbar_g(a)/D_g(a)].

For the fourth, e_a*weight_a=c_a/Cbar_g(a), and the fiber sum
is one. Finally, for positive U,V,

    L(U)^2/L(V)=L(U^2/V).                             (2)

This uses weight_a^2/weight_a=weight_a, NOT additivity of ratios.
No identity G(Q^2/R)=G(Q)^2/G(R) is claimed for arbitrary Q,R.
This is the only new generic column layer required by the lift.

## 4. Bind the literal H and BOTH block marginals

Apply Section3 with base B=k_a, g=tau and individual e,c. Let
N_uj=k_a(u,tau(j))*e_j. Then H is exactly
GroupedRows.groupedMatrix N pi d, after harmless real multiplication
associativity. The existing row-coalescence theorem gives S_H=S_N
with row target Rbar=groupMass(pi,r). Its six given block equations
give Rbar=targets(C) and Cbar=targets(C), as actual function equalities.

The generic weight becomes exactly p_j=3*c_j/(C*e_j). Thus, for
EVERY positive original input z,

    rowDen H z i=d_i*rowDen k_a (G z) (pi i),
    colDen H r z j=e_j*colDen k_a (targets C) (G z) (tau j),
    S_H,r,c(z)=L(S_k_a,targets C,targets C(G z)),
    G(S_H(z))=S_k_a(G z), G(L(U))=U.                  (3)

Here and below L uses this SAME p. Positivity of every actual
denominator follows from H,k_a,r,c,z>0. The literal d,e gauges
are accounted for; there is no transposition or independent model.

`ComplementParameters.sinkhorn_uniform_eq` and the certified
`ComplementNeighborhood.uniform_logPairMap_eq` identify the group
map at unnormalized total C with the existing raw-ones base map.
The cancellation accounts for BOTH anchored output coordinates.
No normalization of the original target total is silently assumed.

## 5. The honest produced prefix and exact shifted group recurrence

Take an arbitrary positive Q:Nat->J->R satisfying the ACTUAL relation

    S_H(extrap Q n)=Q(n+2),
    extrap Q n=Q(n+1)^2/Q(n), for every n>=0.

Equations(3) prove, for EVERY n>=0,

    Q(n+2)=L(G(Q(n+2))).                             (4)

In particular neither Q0 nor Q1 is assumed in the produced image.
Define the ACTUAL shifted group history

    U_n=G(Q(n+2)).

It is positive. For n>=0, use the original recurrence at index n+2.
Its current and previous vectors are Q(n+3)=L(U(n+1)) and
Q(n+2)=L(U(n)). Equations(2)--(3) give

    U(n+2)=S_k_a,targets C,targets C(extrap U n).      (5)

The group seeds are literally G(Q2),G(Q3). They are arbitrary
positive group vectors. This is why the already certified ALL-pair
base theorem, rather than a canonical-current-one theorem, applies.
The shift is by TWO outputs, not by one, and the corresponding
original recurrence index is n+2 throughout.

## 6. Derive the whole actual profile limit and ALL-pair attraction

At group anchor0, use `logPairMap_iterate_history` and the certified
`complement_uniform_all_pairs_attracted ha0 ha1 hC` on the initial
pair (anchoredLog0 U1,anchoredLog0 U0). Equation(5) supplies its
literal recurrence. Continuous second projection gives

    anchoredLog0(U_n)->0,
    U_n,b/U_n,0->1 for every group b.                 (6)

The second statement follows by continuous exp and exp_log on the
positive actual ratios. It does NOT assert convergence of raw U_n,0.
From(4),

    Q(n+2),j/U_n,0=p_j*(U_n,tau(j)/U_n,0)->p_j.

For ANY original anchor j0, divide these coordinate limits. Its
limiting denominator p_j0 is positive, so

    normalize(j0,Q(n+2))->normalize(j0,p).            (7)

All finite-time denominators are positive. The installed
`Filter.Tendsto.div` requires exactly the nonzero LIMIT denominator;
the algebraic equality with Q_j/Q_j0 uses the positive U_n,0.
Remove the honest finite shift with `tendsto_add_atTop_iff_nat 2`.

Put u=normalize(j0,p). It is positive and u_j0=1. The frozen
`anchoredLog_tendsto_of_profile_limit` turns(7) into anchored-log
convergence to anchoredLog(j0,u)=anchoredLog(j0,p). Every real
anchored pair is supplied by `every_pair_has_positive_history` of
SAME H,r,c. Apply the just-derived profile limit to that history;
`logPairMap_iterate_history`, both projections, and the finite
one-step shift yield ALL pair iterates converging to (logu,logu).
No original-current-one restriction or initial produced shape is used.

## 7. Literal fixed profile, explicit output and SAME original completion

Equations(3), G(p)=ones and ordinary_ones give S_H(p)=p. Also

    rowDen H p i=d_i*(3-a)=d_i*S.

For any anchor, u=normalize(j0,p) is the positive scalar multiple
(1/p_j0)*p. `sinkhorn_homogeneous` proves its actual fixed-column
identity; `output_homogeneous` gives

    scaledOutput H r c u=scaledOutput H r c p=Mstar.   (8)

The installed project APIs require the scalar nonzero and positive
rowDen/colDen at p, all already derived. The last equality is literal
substitution of S_H(p)=p, rowDen=d_i*S and the displayed H,p.

Both totals are DERIVED: GroupedRows.groupMass_sum for pi and tau,
or the same sum_fibers primitive, gives

    sum_i r_i=sum_u C/3=C=sum_v C/3=sum_j c_j.

For EVERY positive ORIGINAL auxiliary v, use
`original_has_recurrence hH hr hc hv`. It constructs the SAME
canonical Q0=1/v,Q1=ones, exact recurrence, and seed H Q=(H,v).
Apply Section6 and `R1_original` at u, with the derived equal mass.
Equation(8) and the seed equality give the WHOLE original matrix
limit Mstar. No changed H*diag(Qcur), fabricated past or limit of an
auxiliary scalar is needed.

The explicit left/right factors are positive and multiply to Mstar.
Its individual margins can be obtained from R1_original after(8),
and independently checked by the exact block sums:

    sum_j Mstar_ij=(r_i/S)*sum_v k_a(pi i,v)=r_i,
    sum_i Mstar_ij=(c_j/S)*sum_u k_a(u,tau j)=c_j.

This preserves every original individual mass at total C.

## 8. Genuine rank three and small-shape scope

No rank premise occurs in the convergence theorem. A separate
algebraic leaf will verify the family is genuinely rank three when
0<a<1. Write A_i,u=d_i if pi i=u and zero otherwise, and
B_u,j=k_a(u,tau j)*e_j. Finite expansion gives H=A*B, hence

    rank H<=rank A<=card(Fin 3)=3.

Choose one i_u and j_v in each nonempty fiber. No additional
injectivity premise is needed: they are right inverses of pi,tau.
The selected minor is diag(d_i_u)*k_a*diag(e_j_v), whose determinant
is

    product_u d_i_u * [(3-a)*a^2] * product_v e_j_v>0.

The base determinant follows by Matrix.det_fin_three and real ring
normalization. `rank_of_det_ne_zero` makes the selected rank3;
`rank_submatrix_le` and the upper bound give rank H=3. At a=0 the
all-pair proof still applies; no nonzero determinant is used there.

Taking one original side to have three singleton blocks gives positive
3xn or mx3 families for every opposite size>=3, with arbitrary positive
within-block masses at fixed block total. Both uniformly distributed
marginals require equal block cardinalities, so the uniform3xn and
uniformmx3 specializations require divisibility by3 on the longer side.
No assertion about all rank-three matrices or all uniform sizes is made.

## 9. Derive lifted open neighborhoods only from the proved base

For the literal base data above, Section7 derives positive normalized
u, u_j0=1 and S_H(u)=u. Section6 proves ALL pair attraction to
(anchoredLog u,anchoredLog u). Only NOW invoke the certified
`BDRS.ComplementNeighborhood.physical_neighborhood_from_allpairs`
at H,r,c,j0. ALL its base premises have been derived in this new
source family; none is a supplied final-top dynamical field.

The unchanged adapter derives the actual common physical frame/C1
family, common two-step compact absorber, finite uniform robust entry
and an ambient open U containing (H,r,c), with positive nearby data
and all-pair attraction for every member. Its generic projective
conclusion permits unequal nearby totals; the ORIGINAL conclusion
is asserted only when the nearby target totals agree.

For each such nearby H',r',c' and any positive ORIGINAL v', use
the frozen `original_converges_of_all_pairs_attracted`. The resulting
positive factors are of SAME H', and BOTH individual original
r',c' margins are at THEIR common total. Nearby data may break all
block/gauge/mass symmetries. No compact family, explicit radius,
boundary a=1 or block-base hypothesis is smuggled into this step.

## 10. Actual APIs read and implementation obligations

The following current project bodies and required interfaces were read for this route:

- Cycle: actual rowDen/colDen/sinkhorn and denominator positivity.
- GroupedRows: groupMass_pos/sum, sum_group_fibers,
  rowDen_grouped, colDen_grouped and sinkhorn_grouped; generic fibers.
- GroupedRowsOriginal: original_matrix_lift and convergence_iff,
  inspected as valid alternatives, not needed for arbitrary-column prefix.
- PositiveColumnSplit: fiberMass/sum_fibers; original_state_lift's
  block-constant auxiliary condition is explicitly respected.
- GroupedAlgebra: actual finite-two limitations; its old source is held.
- ProjectiveReduction: normalize, recurrence_positive/relation,
  original_has_recurrence, sinkhorn/output_homogeneous and R1_original.
- AnchoredLogDynamics: actual anchored spaces, every_pair history,
  iterate_history, positive profile-to-log limit and anchoredLog_exp.
- ComplementParameters/AllPairs/TargetScale: positivity, ones fixed,
  actual total-scale identities and full literal group pair attraction.
- PhysicalNeighborhoodFromAllPairs and OriginalNeighborhood: exact
  derived-open-set and SAME-original interfaces, used after Section6.

Installed Mathlib types were read directly. Matrix.rank_mul_le_left,
rank_le_card_width, rank_submatrix_le and rank_of_det_ne_zero have
their finite-type/real-field hypotheses met. Matrix.det_fin_three,
det_mul and det_diagonal supply the explicit positive minor. The
actual `tendsto_add_atTop_iff_nat k` equivalence removes the specified
finite prefix; `tendsto_pi_nhds` and `tendsto_subtype_rng` handle the
finite and anchored limits. `Filter.Tendsto.div` requires a nonzero
limiting denominator, derived from p>0. Real.continuous_exp,
exp_log and continuousAt_log apply only at positive actual ratios.
The route source-check receipt pins every direct project/installed API.

## 11. New source organization and certification sequence

Use a NEW namespace BDRS.ThreeBlockComplement and a new directory
lean/general/three_block_symmetric_complement_convergence. Planned
necessary components are finite-generic column algebra, literal
response/profile data, produced-prefix/history convergence, original
completion, rank-three algebra, and the thin neighborhood client.
Splitting a long body for elaboration does not change theorem scope.

After all three saved full mathematical/actual-API route gates close,
implement with at most ONE owned compiler. Each top must print its
actual axiom dependencies. Freeze the exact source/import/top closure
and unchanged complete canonical driver. Root, Agent2 and Agent4
must full-read every new final body and authenticate its exact bytes.
Author and root must separately run the WHOLE canonical closure in
different EMPTY project caches; preserve actual consumed terminal
exits, every main/private hash, ordered zero exits, nonempty objects,
all allowed reports and EXACT standard-three named tops. No numerical
or Python PASS stands in for any proof. Publication waits for all
source and both full cold-build gates.

## 12. Scope and held sources

The new formal scope is the actual positive three-block family and
its DERIVED nearby open convergence neighborhoods in all finite
shapes admitting the three surjective blocks. Both original targets
and EVERY auxiliary start are retained. The base restriction is its
literal positive block/gauge factorization and equal positive block
totals, not rank3 alone. No a=1 boundary or quantitative neighborhood
radius is proposed. The global unrestricted positive 3x3/3xn/mx3
problem remains open; general circulant coefficients are not reduced
to a symmetric block base without an actual hypothesis.

No new Lean source or compiler is authorized by this file alone.
The closed 80a6/153, 08a6/141, analytic13, boundary24 and every older
referenced packet remain byte-identical. In particular no old driver,
formal theorem, analytic REPORT, original input or README is edited.
