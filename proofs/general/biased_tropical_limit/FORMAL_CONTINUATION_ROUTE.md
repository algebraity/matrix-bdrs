# Formal route for a checked physical tropical continuation certificate

Agent3, 2026-11-16 UTC. Full route before new Lean implementation.
The mathematical sources are the fully reviewed [biased physical
limit](PROOF.md), [strict C1 transfer](C1_STRICT_BRANCHES.md),
[effective threshold](EFFECTIVE_THRESHOLD.md), and the precise
[constructive three-by-three witness specification](../../3x3/biased_tropical_six_witness/PROOF.md).
No feasible tropical word has been supplied by these papers. This route
does not assert a finite positive-matrix cycle, a solver answer, or an
unrestricted rank-three convergence result.

## 1. The certificate and its exact final conditional scope

The reusable first layer is an abstract finite-return certificate for
a differentiable map f on a complete real normed space. A finite list
of actual phase centers, compatible affine comparison maps, explicit
local value/derivative bounds and a ZERO affine return product must
prove a return-ball self-map, contraction, a unique return fixed point
and attraction from the specified ball center. Contraction and invariant
ball statements are conclusions, not fields assumed at this layer.

The physical client must derive those local bounds from the SAME
positive column map using the finite nested branch inequalities. Its
inputs are an exact strict limiting witness a,rho,gamma,q and its
literal branch/rank/separation data, not an arbitrary switching word.
For the first concrete client the shape is three-by-three and the
period is six, with the two flat stages required by the frozen query.
The abstract return theorem remains independent of shape and period.

For a supplied exact witness, the final physical theorem should give:

* an explicit sufficiently large finite u=exp L under the reviewed
  power inequalities, with strictly positive K_L,r_L,c_L;
* a genuine return fixed point of the actual smooth projective pair
  map and attraction from the stated original center seed;
* retained nonconstant directions, least period six under the supplied
  phase separation, and ordinary rank three under determinant dominance;
* nonconvergence of the SAME original matrix history with the explicit
  center matrix and auxiliary start, not only an off-slice recurrence.

With rational witness data an additional exact denominator-clearing
client constructs rational physical K_L,r_L,c_L and original center
matrix/start. It makes no rationality claim about the unknown continued
periodic point. Every conclusion remains CONDITIONAL on the checked
witness. No feasibility or solver-verdict premise is trusted as an
axiom; actual finite rational equations/inequalities must be replayed
in Lean or a separately verified certificate bridge.

## 2. One anchor, one actual map and current-first phase indices

For finite nonempty I,J and a fixed actual j0, use the closed linear
subspace E={z:J->Real | z_j0=0} with its inherited finite-coordinate
maximum norm. Its inclusion in the full coordinate space has norm one.
The anchor operator pi(z)=z-z_j0*1 has norm at most two. E is complete;
the product norm on E times E is the maximum of the two component
norms. This avoids changing norms or gauges between phase points.

For L>0 define the literal positive physical data

    K_L,ij=exp(L*a_ij),
    r_L,i=exp(L*rho_i)/sum_h exp(L*rho_h),
    c_L,j=exp(L*gamma_j)/sum_h exp(L*gamma_h).

Both targets have total one. Let S_L be the frozen ordinary positive
column map `ProjectiveReduction.sinkhorn` for these SAME data. Define

    d_L(z)=pi(log S_L(exp(L*z))/L),
    f_L(x,y)=(d_L(2*x-y),x).

The exact limiting full output is

    A_i(z)=max_h(a_ih+z_h),
    Dinf_j(z)=gamma_j+min_i[A_i(z)-a_ij-rho_i],
    dinf=pi Dinf, finf(x,y)=(dinf(2*x-y),x).

For current q_t and previous q_(t-1), put Z_t=(q_t,q_(t-1)).
The required exact recurrence is f_infty(Z_t)=Z_(t+1), including the
unrestricted removed scalar Dinf_j0 at each stage. The six-word base is
Z_0=(q_0,q_5), and the two physical flat stages occur at t=0,1.
The gauges a_i,j0=0 and q_1=0 are optional certificate normalizations,
with their exact row/column conjugacy proofs retained.

## 3. Derive uniform local errors from actual finite probabilities

A stage certificate supplies actual inner winners h_i and outer
winners i_j. At its center all physical nested gaps are at least
eta>0. The global maximum is 1-Lipschitz, so each nested gap is
2-Lipschitz in the full extrapolated input, and hence 6-Lipschitz in
the pair maximum norm. On the closed pair ball of radius eta/12 around
Z_t, every gap is therefore at least delta=eta/2. This verifies the
domain on which the following independent finite-sum estimates hold.

With epsilon=exp(-L*delta), the exact softmax expressions satisfy

    1<=s_i<=1+(n-1)*epsilon,
    1/[1+(n-1)*epsilon]<=t_j<=1+(m-1)*epsilon.

The identity

    log S_L(exp(L*z))/L
      =Dinf(z)+(log R_L-log C_L-log t(z))/L

must be proved from the literal normalized r_L,c_L, retaining both
normalizers. They cancel only after the SAME anchor is applied.
The resulting local anchored value error is at most

    A*epsilon/L, A=m+n-2.

Differentiate the actual finite map. Its full derivative is

    (D D_L)_jh=sum_i alpha_ij*pi_ih,
    pi_ih=K_L,ih*exp(L*z_h)/(K_L exp(L*z))_i,
    alpha_ij=r_L,i*pi_ij/sum_k r_L,k*pi_kj.

Both pi_i and alpha_.j are positive probabilities. The strict gaps
give the actual rowwise derivative error 2*(m*n-1)*epsilon; the SAME
anchor gives 4*(m*n-1)*epsilon. Thus a stage pair derivative differs
from its literal affine comparison derivative by at most

    B*epsilon, B=12*(m*n-1).

Both exact and comparison pair derivatives have operator norm at most
six: the full physical column derivative is stochastic, the anchor
costs at most two, and extrapolation costs at most three. No bound on
a finite-L posterior denominator is dropped, even for exponentially
small target probabilities. No derivative of max/min at a tie is used.

For three-by-three these constants are A=4 and B=96. The old global
C0 bound remains useful but is not needed to assume itinerary
persistence in the certificate below: finite local estimates and a
direct inductive bootstrap already establish its entire domain.

## 4. Abstract affine-itinerary bootstrap with explicit constants

Let p>=1 and let g_t be the actual affine comparison map at phase t,
written globally as

    g_t(Z)=Z_(t+1)+A_t*(Z-Z_t), with norm(A_t)<=6.

Assume its centers close cyclically and its literal ordered product
A_(p-1)...A_0 is ZERO. Then the composed affine return is IDENTICALLY
Z_0. This algebraic fact needs no chosen eigenvectors or spectral
approximation. In the six-word physical client the two consecutive
flat stages have A_0=A_1=N, N^2=0, so they prove the product equality
inside the certificate rather than assuming a free zero return.

Choose a fixed closed starting ball of radius

    0<r<=eta/(24*6^p), S_t=sum_(k=0)^(t-1)6^k.

Let e0 bound norm(f-g_t) on each known phase ball of radius eta/12.
Require e0*S_p<=r/2. For every starting Z in the ball, induction
proves the actual prefix bounds

    norm(f^[t](Z)-Z_t)<=6^t*r+e0*S_t
                       <=eta/24+r/2<=eta/16<eta/12,
                                                   0<=t<=p.

At stage t the current actual prefix has already been proved to lie
in its known ball before the stage error is applied. This closes the
induction without presuming a physical itinerary. Simultaneously
compare the actual prefix with the affine composition from the SAME
starting Z; their distance is at most e0*S_t. Since the affine p-return
is constant Z_0, the actual return satisfies

    norm(f^[p](Z)-Z_0)<=e0*S_p<=r/2.

The strict finite-L value estimate permits e0=2*A*epsilon because
L=log u>=log 2>1/2 for u>=2. Consequently the first reviewed threshold
exp(L*delta)>=4*A*S_p/r proves the required value budget exactly.

## 5. Derivative products, the return-ball contraction and its basin

Use the just-proved actual prefixes to compose the actual derivatives.
Every factor differs from the corresponding CONSTANT A_t by at most
e1=B*epsilon, and both factor norms are at most six. A finite
telescoping product identity yields

    norm(D f^[p](Z)-A_(p-1)...A_0)<=p*6^(p-1)*e1.

No additional evaluation-point error appears because A_t is constant
on the independently verified branch ball. Require this upper bound
to be at most one half. The second reviewed threshold
exp(L*delta)>=2*B*p*6^(p-1) proves it.

The initial ball is convex, and the actual f is differentiable at
every point. The local Mathlib API
`Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le` (or its
`fderiv` form) turns the return derivative bound into Lipschitz factor
at most one half on the whole ball. On the closed-ball subtype the
actual p-return is a self-map by Section 4. Its space is complete and
nonempty, so `ContractingWith.fixedPoint` and
`ContractingWith.tendsto_iterate_fixedPoint` give a unique fixed point
Z_L in that ball and attraction from EVERY point of the ball,
including its exact center Z_0. The fixed point is actually within
r/2 of Z_0, by the half-radius self-map bound.

These APIs are already present in the installed Mathlib source; no
external convergence theorem or new axiom is introduced. The generic
certificate must derive these properties from finite local bounds,
not merely repackage assumed return contraction as a final physical
claim. A nonzero nilpotent return could be handled by a later
iterate, but the initial physical client uses the supplied two-flat
ZERO-return witness only.

## 6. Retained phase separation, determinant and rational thresholds

Continuity of each fixed finite f-prefix gives the p phase limits of
the actual center orbit. The same bootstrap bounds compare them with
the supplied q_t. For a supplied least-period separation d_sep>0,
choose also

    r<=d_sep/[4*(6^p+1)].

Then every phase error is below d_sep/4, and each proper divisor has
a retained distinct pair. For the literal six-word query all fifteen
current direction pairs are separated by at least one; use its
stronger direct six-phase separation. Repeated-current general
least-period witnesses are outside that particular sufficient family,
not excluded by a claimed completeness statement.

For the SAME actual a entries, a dominant determinant permutation
with gap eta_rank>0 gives

    abs(det K_L)>=exp(L*s)*(1-5*exp(-L*eta_rank)).

The condition exp(L*eta_rank)>=10 makes it nonzero and proves ordinary
rank three. Positive row or column gauges multiply every determinant
term by one common positive factor. This rank conclusion must be
attached only when that actual certificate is supplied.

For the normalized three-by-three six-word client use exactly

    eta=eta_rank=1, delta=1/2, p=6,
    r=1/(24*6^6), A=4, B=96, S_p=9331.

The two power bounds become the frozen witness paper's inequalities
(20). For rational data, a finite common denominator N is constructed
from all exponents (including phase coordinates and delta). Take
L=N*M*log 2 with an integer M large enough for the explicit thresholds.
Then all physical and center entries are integer powers of two or
their reciprocals, with normalized positive rational targets. Exact
integer/rational comparisons check any supplied finite choice. A
common-denominator existence lemma can be proved using a finite
product or lcm; no rationality of Z_L is inferred.

## 7. Bind the physical return center to the SAME original iteration

The initial physical column pair is PREVIOUS Qprev=exp(L*q_(p-1))
and CURRENT Qcur=exp(L*q_0), with their common anchor equal to one.
Set the literal positive original input and auxiliary start to

    M_original=K_L diag(Qcur), v_original=Qcur/Qprev.

The frozen `original_has_recurrence` gives its actual cumulative
columns starting at 1/v_original and 1. Multiplication by Qcur turns
these into the K_L-based previous/current Qprev,Qcur. The exact
positive column-gauge identity and `R3_orbit` identify the ensuing
projective pair with `f_L^[n](Z_0)`. This derives a valid original
initialization at the stated center; no unknown cycle point is used
as the prescribed input. With rational witnesses and the dyadic L
choice, M_original and v_original are positive rational as well.

The center's p-returns approach Z_L. Along each residue class the
normalized cumulative directions and extrapolated directions therefore
approach the corresponding positive cycle profiles. The literal matrix
component is the continuous scale-invariant expression

    diag(r_L/(K_L*w))*K_L*diag(S_L(w)).

Its outgoing column factor has the next actual profile direction.
Equality of two such positive scalings of the SAME positive K_L forces
those column factors proportional, by cancelling any fixed row.
Thus retained distinct direction phases give distinct original matrix
subsequential limits and actual original nonconvergence. The center
orbit is asymptotically cyclic, not asserted literally periodic from
step zero. Literal cumulative scales obey

    s_next=lambda_t*s_current^2/s_previous>0;

no product-one or periodicity constraint is imposed on these scalars.
The optional unchanged-K start from the witness note requires its
separate five-step entry check and is not part of this effective
center-seed client.

## 8. Source gates, planned files and limits of an initial certificate

New proof objects belong under `lean/general/biased_tropical_limit`,
with a separate concrete witness client under
`lean/3x3/biased_tropical_six_witness` if needed. Suggested layers are
anchor/positive physical definitions; finite softmax and posterior
derivatives; strict-branch value/C1 bounds; affine prefix bootstrap;
operator product/return-ball certificate; phase/rank preservation; and
the SAME-original center/phase-limit client. Existing positive
projective identities are imported unchanged. Exact source/import
manifests, full semantic peer reads, canonical isolated compilation
and axiom lists are required for each promoted closure.

An abstract return-ball theorem is a useful initial formal layer and
must be labeled as such until the physical finite sums and original
center client are closed. It does not certify a proposed rational
witness merely because a solver printed SAT, nor may an unverified
UNSAT be turned into a convergence statement. The physical final
conditional theorem needs all actual branch, derivative, threshold,
separation, rank and initialization obligations discharged.

All one hundred frozen mixed-rank-two files and the earlier eighty-five
two-row files remain unchanged. Root owns the sole guidance query,
public reports, runtime actions and README. This route authorizes no
new solver or period-exclusion work. Until an exact witness is supplied
and checked, it produces a reusable conditional proof and no new
positive-matrix counterexample or rank-three convergence result.
