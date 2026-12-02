# Formal route for the explicit physical terminal basin and finite entry

Agent3, 2026-11-17 UTC. Complete implementation route BEFORE new Lean code.
The fully reviewed sources are [LOCAL_TERMINAL_BOX.md](LOCAL_TERMINAL_BOX.md),
SHA `bd63fc711b255b31b74091eb808c048467173437b9604ff582b580921ceb8ac8`,
and [SIGNED_TERMINAL_ENTRY_ROUTE.md](SIGNED_TERMINAL_ENTRY_ROUTE.md),
SHA `046ad536c3aa01881f988fcc0857fd2b334267c036f0dc6af449719390e62e43`.
The signed physical and centered-enclosure prerequisites remain respectively
[400d26de](SIGNED_RESIDUAL_CHART.md) and
[353911f0](CENTERED_SIGNED_STATE_ENCLOSURE.md), unchanged.

The completed qualitative physical-neighborhood package has frozen manifest
[9c083099](../../../results/general/rank_two_neighborhood_convergence/LEAN_SOURCE_MANIFEST.json).
Its actual derivative, fixed anchored spaces, finite-power Banach theorem and
SAME-original completion are reused without editing its 132 pinned files.
This route derives an explicit physical LOCAL basin. A concrete all-start
parameter interval still needs a fully checked entry cover. The existing Python
entry implementation is not a Lean proof of such a cover.

## 1. Literal model, spaces, constants and required final statements

Use row and column types Fin3 and anchor2. Define the exact real matrix

    Kbase=[[1,11/2,10],[11/2,11/2,11/2],[10,11/2,1]],
    kernel(d)_ij=Kbase_ij + if i=j then d_i else 0.

The diagonal d has THREE independent real components. Put

    delta0=1/32768, T=10001/10000, a=log T, q=15/16,
    I=[10000/10001,10001/10000].

Prove positivity of kernel(d) from 0<=d_i<=delta0. Raw row and column
weights are both the constant1. The original physical targets will be
both constant C/3 for arbitrary C>0, and the original matrix remains
kernel(d), with arbitrary positive auxiliary start v.

Use the frozen `anchorSpace (2:Fin3)` and its inherited coordinate MAX norm.
Write E for this fixed two-dimensional anchored space, and E2=E x E
with CURRENT then PREVIOUS order and the maximum product norm. Define

    Td=logColumnMap kernel(d) ones ones 2,
    Fd=logPairMap kernel(d) ones ones 2,
    A=closedBall (0:E2) a.

Thus A is exactly the pair cube with both anchored log norms <=a.
The physical profile box is the four-free-coordinate I^4, with BOTH
anchors identically1. It is the image of A under coordinate exponentiation.
The q contraction is in LOG coordinates; do not assert q-Lipschitzness
in the ordinary positive-profile or signed chart maximum metric.

Required actual local top, with no supplied local-stability premise:

    for all d with 0<=d_i<=delta0:
      MapsTo Fd A A,
      LipschitzOnWith (15/16) (Fd^[2]) A,
      exists z in A, Fd z=z and
        every x in A has Fd^[n](x) -> z,
        every one-step fixed point in A equals z.

All quantities in this statement are the literal physical functions above.
A later top takes an explicit complete finite-entry certificate for a rational
0<delta<=delta0 and concludes convergence for EVERY real d in [0,delta]^3
and EVERY positive original start, with positive factors of the SAME kernel(d)
and BOTH original targets (C/3,C/3,C/3). A bare assertion that a local ball is
attracting, a supplied abstract stability field, or a Python PASS string is not
a replacement for either theorem.

## 2. Actual finite probabilities and an L1 path lemma without dimension loss

For positive K, fixed positive row weights r and bare input exp(w), reuse
`BDRS.PosteriorOverlap.rowProb` and `posterior`. Write

    pi_i,h=K_i,h exp(w_h)/(K exp(w))_i,
    alpha_i,j=r_i*pi_i,j / sum_l r_l*pi_l,j,
    P_j,h=sum_i alpha_i,j*pi_i,h.

Positivity and probability sums already have frozen proofs. The full P is
exactly `RankTwoNeighborhood.logJacobian K r w`, not an approximation or a
balanced-point-only matrix. The actual Frechet derivative of the log map is
already `logVector_hasFDerivAt`; the actual pair derivative is already
`logPairMap_hasFDerivAt`.

First prove one finite-vector path lemma. If every component f_h(t) has the
specified derivative on [0,1] and

    sum_h |f'_h(t)| <= L,

then sum_h |f_h(1)-f_h(0)|<=L. Avoid applying separate coordinate MVT bounds
followed by a dimension factor. Choose fixed endpoint signs
s_h=sign(f_h(1)-f_h(0)), form g(t)=sum_h s_h*f_h(t), and use

    g(1)-g(0)=sum_h |f_h(1)-f_h(0)|,
    g'(t)<=sum_h |f'_h(t)|<=L.

`HasDerivAt.fun_sum` and the scalar convex-segment mean-value theorem prove
the claim. Endpoint signs are constant along the path; no differentiability
of absolute value or sign is used. Bounds are needed only on [0,1], where
all physical denominators are proved positive, not on an arbitrary extension
of the affine parameter path.

This supplies the exact L1 constants used in Sections3--4. It can also be
used directly for each row of P, avoiding any ambiguous Lean matrix norm.

## 3. Derive the uniform actual state sensitivity constant8

Fix K>0 and r>0. Along w(t)=w0+t*v, set mu_i=sum_h pi_i,h*v_h. Differentiate
the finite positive quotient definitions to obtain

    pi'_i,h=pi_i,h*(v_h-mu_i),
    alpha'_i,j=alpha_i,j*(-mu_i+sum_l alpha_l,j*mu_l).

If |v_h|<=eta, eta>=0, then |mu_i|<=eta and

    sum_h |pi'_i,h|<=2eta,
    sum_i |alpha'_i,j|<=2eta.

The product rule and the probability sums give

    sum_h |P'_j,h|
      <=sum_i |alpha'_i,j|*sum_h pi_i,h
           +sum_i alpha_i,j*sum_h |pi'_i,h|
      <=4eta.

For j,h in Fin2 define the actual anchored coefficient table

    B(K,w)_j,h=P_j,h-P_2,h.

The third anchor component of an admissible velocity is zero, so this table
is precisely the free-coordinate action of the actual anchored derivative.
Subtracting the anchor row yields

    sum_(h:Fin2) |B'_j,h|<=8eta.

The path lemma gives, for every anchored w,

    max_j sum_h |B(K,w)_j,h-B(K,0)_j,h| <= 8*||w||_max.       (S)

One can keep the sum over all three columns before restricting to Fin2;
nonnegativity then permits restriction without an extra constant.

The norm on the LEFT of (S) is the explicit maximum ROW SUM of absolute
coefficients. It is not the default entrywise norm on a Lean function-valued
matrix. Operator bounds on E will be proved from finite sums and the zero
anchor coordinate, or by `ContinuousLinearMap.opNorm_le_bound` after that
pointwise proof. This avoids the matrix/function instance ambiguity encountered
in the earlier radius wrapper.

## 4. Derive parameter sensitivity12 and the exact rational reference table

Fix d in [0,delta0]^3 and hold bare input w=0. Use K(t)=kernel(t*d), t in[0,1].
Every entry is at least1. Define its literal log velocity

    kappa_i,h=K'_i,h(t)/K_i,h(t), |kappa_i,h|<=delta0,
    nu_i=sum_h pi_i,h*kappa_i,h.

Direct finite differentiation gives

    pi'_i,h=pi_i,h*(kappa_i,h-nu_i),
    g_i,j=kappa_i,j-nu_i,
    alpha'_i,j=alpha_i,j*(g_i,j-sum_l alpha_l,j*g_l,j).

The safe bounds |nu_i|<=delta0, |g_i,j|<=2delta0 give

    sum_h |pi'_i,h|<=2delta0,
    sum_i |alpha'_i,j|<=4delta0,
    sum_h |P'_j,h|<=6delta0,
    max_j sum_h |B'_j,h|<=12delta0.

These are derived from the SAME kernel path. Row masses stay fixed at1.
Use the path lemma to prove

    rowSumNorm(B(kernel(d),0)-B(Kbase,0))<=12delta0.            (P)

All derivatives are derived from rational finite sums, products, exponentials
and positive reciprocals. No implicit fixed point, spectral continuity or
parameter Lipschitz premise is supplied.

Compute the base table by Fin3 cases and exact rational arithmetic. Each
base row and column sum is s=33/2, and

    B(Kbase,0)=(36/121)*[[1,0],[1/2,0]],
    rowSumNorm(B(Kbase,0))=36/121.

This finite table calculation suffices; no spectral diagonalization is needed
in this package. In particular the zero projective mode is preserved.
Combining the triangle inequality, (S) and (P) gives

    rowSumNorm B(kernel(d),w)<=36/121+8||w||+12delta0.          (B)

## 5. Quantitative local derivative and center drift, without infinite series

Prove a>0 from T>1. Standard installed Mathlib inequalities give

    1/10001=1-T^-1 <=log T=a <=T-1=1/10000.

The named APIs read in the installed source are
`Real.one_sub_inv_le_log_of_pos` and `Real.log_le_sub_one_of_pos`.
For p=(x,y) in A, w=2x-y has norm<=3a. Hence (B) and the exact rational
inequality

    36/121+24/10000+12/32768<5/16

derive rowSumNorm B(kernel(d),2x-y)<5/16 uniformly on A. From the frozen
actual derivative, finite coefficient bounds and the anchor-zero input,
derive the Frechet operator bound for the TOP function p -> Td(2x-y):

    ||D_top Fd(p)|| <= 3*(5/16)=15/16.                        (L)

Apply the actual convex-set MVT on A to obtain its q-Lipschitz bound. The
functions are already globally C1 in the state for positive K,r,c; no
inference of Frechet differentiability from directional derivatives is needed.

At bare input1, kernel(d) has row sums s+d_i. Let

    Dj=sum_i kernel(d)_i,j/(s+d_i), z0=delta0/s=1/540672.

Positive denominator comparisons prove

    1/(1+z0)<=Dj<=1+z0,
    (1+z0)^-2<=S(1)_j/S(1)_2<=(1+z0)^2.

This yields ||Td(0)||<=2log(1+z0). A simpler formal replacement for the
canonical paper's binomial/geometric-series step is

    log(1+z0)<=z0,
    32z0=1/16896<1/10001<=a,
    2log(1+z0)<=2z0<a/16.                                   (D)

Only the two standard scalar log inequalities and rational arithmetic are
needed. The canonical local proof is unchanged; (D) proves the same strict
center-drift conclusion with the same constants.

For p in A, (L),(D) imply

    ||top Fd(p)|| <=||Td(0)||+q*||p||<a/16+(15/16)*a=a.

The bottom is exactly the OLD current x. Thus Fd maps the CLOSED A into A.
This derives invariance at the explicit center0. It does not assume that the
unknown nearby balanced point is the center.

## 6. Two-step contraction, local profile basin and original target totals

For p,p' in A the top-output difference is <=q*dist(p,p'); the bottom is
an old-current difference <=dist(p,p'). Thus Fd is1-Lipschitz on A.
Invariance permits a second application: its new top difference is <=q
 times the first pair distance, and its new bottom is the first top difference.
Both are <=q*dist(p,p'). Prove directly

    LipschitzOnWith (15/16) (Fd^[2]) A.

Use the frozen `FiniteIterateCertificate.converges_on_closed_invariant_set`
with M=2, q=15/16, the proved self-map, continuity, closedness and nonemptiness
of A. Its proof derives the one-step fixed point by commutation/uniqueness of
the second-iterate fixed point, and convergence of BOTH residues, hence the
ENTIRE history. No positive lower spectral bound is used.

For every anchored positive profile u, prove

    anchoredLog 2 u in closedBall0 a
      iff u_0 and u_1 belong to I, with u_2=1.

Use monotonicity and inverse identities of log/exp, `a=log T`, and T>0.
Both boundaries are retained. Apply the equivalence to current and previous
profiles. The local fixed pair is diagonal because the bottom is the old
current, and its positive profile is in the literal I^4.

Prove the elementary common-target scaling identity separately: for lambda>0,

    sinkhorn K (lambda*r) (lambda*c) z = sinkhorn K r c z

at every positive input. The column denominator scales by lambda and the
numerator by the SAME lambda; positive denominators justify cancellation.
Use `logMap_eq_log_sinkhorn` to identify the entire anchored log pair maps.
This derives equality of the ones-target map with the actual original
r=c=(C/3,C/3,C/3), for every C>0, without changing K or v.

Local convergence therefore applies to the actual original parameters whenever
its projective pair reaches I^4. `R1_original` or the frozen
`original_converges_of_all_pairs_attracted` supplies positive scaling factors
and both ORIGINAL margins after the global entry theorem below. Neither literal
auxiliary convergence nor a normalization of the original input is asserted.

## 7. Derive the SAME signed map, global two-step absorber and ordinary DG

For an anchored positive profile define

    chi(u)=(1/u_0, 1/u_1-(1/u_0+1)/2),
    inverseChi(x,e)=(1/x,1/((x+1)/2+e),1).

Prove inverse identities on x>0,s=(x+1)/2+e>0, and continuity there. On pairs
use current-first coordinates a=(x,e,y,f), t=(y+1)/2+f. The TRUE actual map is

    z=(y/x^2,t/s^2,1), wi=1/(kernel(d)z)_i,
    Dj=sum_i kernel(d)_i,j*wi,
    eta=(-d0/2,d1,-d2/2), N=sum_i eta_i*wi,
    Gd(a)=(D0/D2,N/D2,x,e).

Finite algebra proves the eta identity and exact conjugacy with the SAME Fd
profile map. Every denominator has its derived physical positivity guard.
For 0<=d_i<=delta<=delta0, the output ratio is a positive weighted average
of kernel_i,0/kernel_i,2, each in[1/10,10]. Also kernel_i,2>=1 and
|eta_i|<=delta. Derive the ACTUAL global output range

    Rdelta=[1/10,10] x [-delta,delta].

On Bdelta=Rdelta^2, s,t>=1/20 because delta<=1/2. Thus this full four-dimensional
signed rectangle is convex, compact, invariant and absorbs EVERY positive pair
after TWO actual updates. These are proved identities/bounds, not an interval
program's inferred state constraints.

Derive ordinary state DG for the centered state evaluator, with d held fixed:

    dz0=(-2y/x^3,0,1/x^2,0),
    dz1=(-t/s^3,-2t/s^3,1/(2s^2),1/s^2), dz2=0,
    dwi=-wi^2*sum_j kernel_i,j*dzj,
    dX=(dD0-X*dD2)/D2, dE=(dN-E*dD2)/D2.

Its bottom two rows are the literal OLD-current copy. These formulas are
ordinary derivatives in the signed chart, never the log B of Sections3--5.
They provide state-enclosure soundness; the entry theorem uses NO derivative
RETURN product. No expression is differentiated after an interval intersection.

## 8. Exact enclosure interface, including uncertain parameters and centers

Use exact rational source boxes for all seven coordinates, in the order

    d0,d1,d2,current_x,current_e,previous_x,previous_e.

A precision p has S=2^p. A signed integer pair (l,u), l<=u, represents
[(l:real)/S,(u:real)/S]. Prove soundness of signed floor/ceil outward conversion,
addition, negation, multiplication, positive reciprocal/division and intersection.
Reciprocal requires a STRICT positive lower endpoint; a failed guard returns
no derivation, never an inserted positive epsilon. Signed/zero numerators and
residuals require no positivity guard.

The source cell's exact parameter box P is contained in[0,delta]^3. Its dyadic
parameter enclosure may slightly extend past an exact endpoint. Soundness is
for EACH actual d in P, not a claim that all rounded d also obey d<=delta.
In particular the global Rdelta restriction uses the exact source constraint.
Every natural or centered stage retains the SAME entire uncertain P; there is
no midpoint-parameter evaluation.

For an OLD dyadic state rectangle Y, prove that its ENTIRE rectangle has
x,s,y,t>0. Natural rational evaluation encloses Gd(a) and ordinary DGd(a) for
every d in P and every a in Y. Global-range intersections are justified by the
actual source constraint and global positive-chart output theorem. The valid
output interval for X or E may also be used in the quotient derivative formula
as an enclosure of the true X or E; this is not differentiation of a cap.

Choose the exact p+1 state center c_h=(l_h+u_h)/(2S), which lies in OLD Y.
Evaluate its outward p-bit point enclosure using the WHOLE uncertain parameter
box, with its own full positive guards. This rounded point box may extend past
Y, so those guards cannot be omitted. Let Delta_h be the outward enclosure of
[(l_h-u_h)/(2S),(u_h-l_h)/(2S)]. For fixed d the exact segment c+t(a-c) stays
in OLD Y. The actual ordinary derivative proves

    top Gd(a) in C(P,c)+OLD_DG_top(P,Y)*Delta.

Intersect this top bound with the natural bound and an outward enclosure of
Rdelta. Copy OLD current x,e for the bottom, without a new mean-value call or
an unjustified bottom restriction. The proof of containment uses finite sums
and scalar segment FTC/MVT, so no common vector mean-value point is assumed.
The OLD derivative must bound the whole physical rectangle even though the
NEXT state enclosure has been tightened.

A useful semantic intermediate is a finite trace whose steps each carry these
proved containments. Such a trace is explicitly an intermediate proof interface:
it is not yet a theorem that the production Python evaluator constructs one.
The arithmetic/checker refinement obligation is in Section10.

## 9. Full closed cover, exact terminal test and actual all-history completion

Define a finite closed binary tree with its root equal to

    [0,delta]^3 x ([1/10,10] x [-delta,delta])^2.

A split stores an axis in Fin7 and the EXACT rational midpoint of that parent's
interval. Its two CLOSED child boxes are computed from the parent and must both
be present; they cover every parent point including the shared midpoint. Fixed
positive split scales and the maximal weighted-width tie rule authenticate the
production traversal, though cover soundness itself needs only both exact child
boxes and a complete finite tree.

Each accepted leaf stores j<=N and a sound state trace of length j+1, including
the source enclosure at time0. Test stages0,...,N, with N state advances if
necessary. At terminal time enclose ALL FOUR actual values

    x, s=(x+1)/2+e, y, t=(y+1)/2+f.

For EACH dyadic interval(l,u) require the literal INTEGER inequalities

    10001*l>=10000*S, 10000*u<=10001*S.

They prove inclusion in I ITSELF, not in an outward enlargement of I. Since
I is reciprocal-symmetric, the actual positive current/previous profiles are
in the precise local box I^4. Do not require e,f themselves to lie in I.
Different leaves may have different j, and j is a certified common UPPER bound
on entry for their points, not an assertion about individual first hitting times.

Tree induction proves that every exact source point lies in a leaf and enters
the SAME-parameter local basin by that leaf's recorded time. The local limit
for a fixed d is common to all entering points by local fixed-point uniqueness.
Thus every Gd history from Bdelta, and by the two-step absorber every positive
initial pair, converges. Complete finite tree coverage, all state-step guards,
unchanged uncertain parameters and a terminal proof for every leaf are required.
A diagnostic digest, leaf counts alone or a sampled successful path do not
supply this implication. Unresolved nodes cannot be accepted.

Transfer via the exact chart/log conjugacy to all actual log-pair histories for
the uniform original targets. Use the literal `original_has_recurrence` history,
whose seed is the SAME original `(kernel(d),v)`, and the positive exponential
of its limiting anchored log profile. The frozen SAME-original R1 bridge then
returns positive a,b and the actual limit a_i*kernel(d)_ij*b_j with BOTH
original margins C/3. A finite entry prefix changes no whole-history limit.
The safe global entry upper bound is N+2, or max_leaf(j)+2.

The certificate theorem's explicit finite-data premise concerns a COMPLETE
checked cover; it does not assume all-pairs convergence, a local derivative
bound or a forcing budget. The local theorem itself is unconditional apart
from the literal physical diagonal parameter cap and local starting box.

## 10. Production checker refinement: explicit remaining binding, no PASS axiom

The production source manifest is
[ENTRY_IMPLEMENTATION_SOURCE_MANIFEST.json](../../../results/general/finite_iterate_convergence_certificate/ENTRY_IMPLEMENTATION_SOURCE_MANIFEST.json),
SHA `438dc654bcb22975b05582163954852bde96c917b258b60837cc7b7809e0b8f7`.
It pins 26 files and three source reviews. The old signed implementation's
20 source pins remain unchanged. The code has independent exact controls and
review gates; there is no concrete complete entry cover at this route's creation.
These facts are provenance, not an imported Lean axiom about program output.

Read the literal entry code before selecting the export interface. It checks
stages0 through N, uses `centered_stage` only for state advances, discards any
return product, and traverses both exact midpoint children. Its output stores
recipe, counts and a diagnostic traversal digest; it does not currently export
all accepted leaf/state-derivation witnesses. Its `complete_physical_Lean_client`
field is correctly false. Do not claim the semantic trace theorem checks that
Python program until a refinement proof or self-contained proof trace exists.

There are two sound implementation choices for the later kernel bridge:

* Prove a pure Lean dyadic evaluator and deterministic finite-tree verifier
  sound against Sections7--9, then reconstruct and kernel-check the exact recipe
  and full finite traversal. All geometry/schema constants are reconstructed
  from literal definitions. A reported Python PASS or hash is not a proof field.
* Export an authenticated complete finite tree and each accepted interval trace,
  then verify every arithmetic node, full child coverage, stage index and exact
  terminal inequality in Lean. No leaf may contain an unproved assertion that
  it encloses the actual dynamics. Expression-node soundness supplies that fact.

For either choice, theorem shape is `verify(recipe,data)=true -> actual theorem`,
with verifier soundness PROVED and the concrete Boolean fact checked by the
kernel from self-contained data. No `sorry`, new axiom, trusted Python callback,
or unproved declaration about a runtime digest is permitted. If this arithmetic
refinement is not implemented in the first local-basin package, mark it and any
particular numerical global delta explicitly PENDING. A general semantic
finite-cover theorem may be complete while that production binding remains open.
No change to any old production source is authorized by this route.

## 11. Reuse, new modules and verification order

Use a new namespace such as BDRS.CalibrationTerminal and separate new modules.
Planned dependency order:

1. Literal constants/base/parameter positivity and common-target cancellation.
2. Finite L1 path and actual probability/posterior derivative sensitivity.
3. Actual anchored B sensitivity, rational reference table and local constants.
4. Explicit log-basin invariance/F² contraction/local fixed-point attraction.
5. SAME signed chart, eta update/global range/absorber and ordinary derivative.
6. Exact interval containment/centered-step semantic interface.
7. Closed finite-entry tree soundness and SAME-original convergence theorem.
8. Separately labeled arithmetic verifier/export binding when actually completed.

Reuse the frozen actual Frechet derivative and `FiniteIterateCertificate`
closed-invariant-set finite-power theorem, not a new abstract assumed-stability
top. Reuse the actual original recurrence/`R1_original` completion. The two
principal local and original-entry clients must discharge the physical map,
constant15/16, delta0, boxI and every local/absorbing premise themselves.

Installed APIs directly read before this route include
`Convex.image_sub_le_mul_sub_of_deriv_le`,
`norm_image_sub_le_of_norm_deriv_le_segment_01'`,
`Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le`, and the two named scalar
log inequalities. Their source hypotheses include the actual positive segment
and convex closed set. The frozen local tools use a fixed complete MAX-norm
space; no varying parameter-dependent norm or inverse-function theorem is needed.

After full before-code mathematical/API gates: one compiler at a time, all new
bodies fully read, exact dependency/source freeze, standard-axiom reports and
two independent canonical empty-project-cache rebuilds. Preserve every earlier
132 neighborhood and 20 signed-source pin, plus the new frozen 26 entry pins.
A successful arithmetic run alone cannot close a missing physical Lean gate.

## 12. Completeness and public scope

For existence of some finite entry certificate, first FIX the thick source
B_delta0. The completed rank-two all-pairs theorem at d=0 and the smaller
invariant local log cube give one uniform finite entry time by compactness.
Joint finite-step continuity transfers entry with a strict terminal margin to
some smaller independent positive parameter box. Only then restrict the source
to B_delta. All four signed state coordinates remain present. Exact interval
consistency and fair precision/mesh/N/delta refinement detect a finite complete
cover in principle. This completeness argument neither computes a successful
recipe nor bounds its runtime, and need not be formalized to prove an individual
checked certificate's soundness.

At this before-code stage, the explicit LOCAL-basin theorem and the finite-cover
soundness interface are implementation targets, not already machine-checked
facts. The broad qualitative physical-neighborhood theorem is already fully
formal, but it does not by itself certify the literal numerical delta0 as a
GLOBAL radius. No concrete entry cover, accepted global radius or universal
full-rank-three convergence result is supplied. Root retains ownership of all
production search/output handling and public report/README changes.
