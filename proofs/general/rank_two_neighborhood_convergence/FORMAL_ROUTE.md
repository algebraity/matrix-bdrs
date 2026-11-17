# Formal route for joint global convergence near the positive rank-two locus

Agent 3, 2026-11-17 UTC. This is a before-code plan for the complete
[analytic neighborhood theorem](PROOF.md), whose reviewed source hash is
`c851c8119524d4dd66123787112d303a3eccd65d92eb7cec3e772feba9972f30`.
The completed ordinary-rank-two theorem is an input. None of the new
perturbation statements below is attributed to that existing Lean closure.
No new Lean implementation, interval verifier, search or computed radius
has been produced for this route.

The implementation will use a fixed local ball and Banach's theorem in
place of the paper's moving fixed point/implicit-function argument. Section
8 incorporates the complete independently reviewed
[finite-iterate certificate proof](../finite_iterate_convergence_certificate/PROOF.md),
hash `5349e18ca2fb622294ed9c1135debd3c739311e0cbd583b8e9bba1f293ee8849`.
This route itself still requires the complete preimplementation peer gates.

## 1. Final statements, coordinates and immutable inputs

Fix finite nonempty row and column types `I,J`, and an actual anchor
`j0 : J`. Work on the fixed real vector space

    E = {x : EuclideanSpace R J : x j0 = 0}.

It is a closed linear subspace, hence finite-dimensional and complete.
The pair space is `E x E`, in CURRENT, PREVIOUS order. The parameter
domain consists of strictly positive matrices and strictly positive
probability targets. Its topology is the relative topology inherited from
the finite-dimensional matrix/target product. State derivatives are taken
on the fixed space E; no parameter derivative in the probability simplex
is required.

For theta=(K,r,c), define the actual positive column map

    S_theta(z)_j = c_j / sum_i K_ij r_i/(sum_h K_ih z_h),
    T_theta(x) = anchor(log(S_theta(exp x))),
    F_theta(x,y) = (T_theta(2x-y),x).

`anchor(w)_j = w_j-w_j0`. All these are literal physical maps. A separate
lemma relates this definition to the frozen
`BDRS.MarginalOverlap.normalizedLogMap`; no second dynamics is introduced.

The principal final theorem will state: if K0 is strictly positive and
`Matrix.rank K0 <= 2`, then for every positive probability r0,c0 there is
a relative open parameter neighborhood U containing (K0,r0,c0) such that
EVERY theta in U has convergence from EVERY initial pair in E x E to its
unique diagonal fixed pair. Its original-algorithm corollary must quantify
over every positive original auxiliary start v and return positive scaling
factors of the SAME K with BOTH prescribed original marginals. No supplied
factorization, basin, fixed point, scalar history, derivative bound or
global-convergence premise remains in this physical theorem.

The compact uniform corollary fixes shape, positive entry bounds and
positive target lower bounds, then derives one positive distance to rank
at most two sufficient for convergence. Its radius is existential. The
three-column/three-row singular-value and genuine-rank-three corollaries
are subsequent clients; they must not be silently included in the base
neighborhood top before their linear-algebra proofs are implemented.

The existing 100-file rank-two closure and earlier 85-file two-row closure
remain byte unchanged. In particular the input theorem is
`BDRS.RankTwoArc.original_rank_at_most_two_converges`, and the original
completion APIs are `original_has_recurrence`, `R3_orbit` and `R1_original`
from `BDRS.ProjectiveReduction`. The 11-file conditional tropical abstract
closure also remains unchanged. Its arbitrary supplied local hypotheses
are not a substitute for the physical obligations here.

If J is a singleton, E is zero-dimensional and every positive matrix has
rank at most one. This branch uses the existing original theorem directly.
No maximum over an empty list of projective eigenvalues is taken. The same
existing theorem can dispose of the one-row shape before the general local
calculation, although the general argument also permits it.

## 2. Derive the entire pair basin from the same original rank-two theorem

For positive arbitrary CURRENT u and PREVIOUS v, set

    K' = K0 diag(u),       original auxiliary w = u/v.

Prove by componentwise field algebra the column-gauge identity

    S_(K',r,c)(z) = u^(-1) S_(K0,r,c)(u*z).

Let U be the exact original cumulative recurrence for (K',w), with
U0=1/w and U1=1, supplied by `original_has_recurrence`. Then Qn=u*Un
has initial data v,u and obeys the exact K0 recurrence. The rank bound
for K' follows from the rank of multiplication by a diagonal matrix;
rank equality is unnecessary. Apply the completed original rank-two
theorem to K' and w, not merely to K0's current-one slice.

For the same actual orbit, `R3_orbit` gives

    X_(n+1),ij = a_(n),i K0_ij Q_(n+2),j,       a_(n),i > 0.

The exact row factor, its positivity, the current/previous seed and every
index shift are part of this bridge. Fix any row i0. Cancelling that row
factor recovers every anchored profile ratio from actual matrix entries:

    Q_(n+2),j / Q_(n+2),j0
      = (X_(n+1),i0j / X_(n+1),i0j0) (K0_i0j0/K0_i0j).

The original theorem gives a strictly positive entrywise matrix limit.
Division and logarithm continuity yield convergence of every anchored log
coordinate. Remove the two-step prefix with `tendsto_add_atTop_iff_nat`.
The existing `normalized_log_recurrence` identifies these coordinates with
the iterates of the literal pair map F.

To make the limit independent of the pair, use an elementary positive
maximum-ratio lemma instead of importing a convex-optimization uniqueness
theorem. If b,d are positive exact fixed columns of the same S and b/d is
nonconstant, let M=max_j b_j/d_j. Strict positive row averaging gives

    (Kb)_i < M (Kd)_i for every i.

Taking positive reciprocals and then positive column sums gives

    S(b)_j < M S(d)_j for every j,

contradicting the attained maximal ratio at a column j. Thus b and d
are proportional. A projective fixed column S(b)=lambda*b is exact:
summing `c_j=lambda*b_j*(K^T(r/(Kb)))_j` gives
sum c=lambda*sum r, hence lambda=1 under equal totals. The limiting
positive scaling produced by the original theorem yields such an exact
fixed column after its original column gauge is restored. Normalize it at
j0. Therefore there is ONE y0=(s0,s0), independent of the arbitrary
initial pair, to which all base pair histories converge.

This proof does not infer uniqueness just by comparing two unequal
balanced scalings as if their matrices were already known equal.

## 3. Actual smoothness and a common compact convex absorber

First prove the actual parameter/state C1 statement by finite sums,
products, reciprocals, exp and log on the positive domain. All row and
column denominators are strictly positive there. The proof must establish
joint continuity of the state derivative, not only continuity of F.

For an arbitrary positive input z and actual j, the ratio of column
denominators is a positive weighted average of K_ij/K_i,j0. This gives
the global output ratio bounds in the analytic proof. An implementation
may avoid continuous min/max selectors: choose explicit positive rational
lower/upper bounds on each K_ij, c_j on a small parameter neighborhood,
then derive uniform lower/upper output ratios by cross multiplication.
Taking logs gives one fixed closed coordinate box D in E. Its anchor
coordinate is exactly zero, not an expanded interval around zero.

The set B=D x D is compact, convex and nonempty; it maps into itself
under F_theta for every parameter in the chosen neighborhood. EVERY
initial pair enters B after two iterations, because the first component
of each update is a globally bounded output. No bound on the initial
positive auxiliary vector is needed. The interval endpoints in log space
are finite, so all corresponding column profiles remain strictly positive.

This construction is shared by the openness and finite-power paths.
It must not be replaced by an orbit-dependent compact set at the final
physical theorem.

## 4. Prove the physical local quadratic contraction, including zero modes

Obtain an actual positive balanced scaling P0 of the base K0 from the
completed rank-two theorem. Its row/column sums are r0,c0. On the
c0-weighted-mean-zero column subspace, the derivative of the physical log
map is

    A = diag(c0)^(-1) P0^T diag(r0)^(-1) P0.

Derive this by differentiating the actual finite formula. The global
derivative before specialization has entries

    A_jh(z) = sum_i nu_ji(z) pi_ih(z),
    pi_ih(z) = K_ih z_h/(Kz)_i,
    nu_ji(z) = K_ij r_i/((Kz)_i * colDen_j(z)).

At the balanced point pi=P0/r0 and nu=P0/c0. Anchor subtraction and
the fixed positive scaling conjugacy are retained explicitly.

Conjugate by diag(sqrt(c0)) to a Euclidean self-adjoint operator on the
orthogonal complement of sqrt(c0). Its Gram representation gives positive
semidefiniteness. The exact variance identity

    <z,(I-A)z>_c0
      = (1/2) sum_(i,j,h) (P0_ij P0_ih/r0_i) (z_j-z_h)^2

is strictly positive on every nonzero projective vector. This is where
strict positivity, not matrix rank or invertibility, proves that every
projective eigenvalue lambda lies in [0,1). Use the finite self-adjoint
spectral theorem, select a common mu<1 with lambda<=mu, choose mu<rho<1
and 0<d<=(rho-mu)(1-mu). The modal quadratic

    E0(x,y) = ||x||^2-2<x,Ay>+<y,Ay>,
    E(x,y) = E0(x,y)+d||y||^2

satisfies, for the actual pair linearization L(x,y)=(2Ax-Ay,x),

    E0(Lz)<=mu E0(z),
    E0(x,y)>=(1-mu)||x||^2,
    E(Lz)<=rho E(z).

All three identities can be reduced to one real lambda-mode polynomial
and summed in an orthonormal eigenbasis. The zero eigenvalue is allowed.
There is no division by lambda, by a matrix determinant, or by a smallest
nonzero singular value.

For Lean, one need not install a new arbitrary quadratic-norm instance.
In each mode use the invertible Euclidean coordinate change

    (x,y) |-> (x-lambda*y, sqrt(lambda*(1-lambda)+d)*y).

Its squared norm is E; the second coefficient is positive because d>0.
Compose these modes with the fixed anchor/weighted-mean-zero isomorphism.
This gives a fixed continuous linear equivalence C on the pair space.
Conjugate the actual family by C. The norm of its base derivative is at
most sqrt(rho)<1. All compactness, convexity and convergence statements
transport along this fixed equivalence. The parameter-dependent dynamics
does not receive a parameter-dependent norm.

This local physical calculation is a NEW required component. The analytic
local proof is not being treated as an existing specialized Lean theorem.

## 5. Fixed-ball Banach openness without implicit-function machinery

In the fixed C coordinates let y0 be the base fixed pair. Select q with
sqrt(rho)<q<1. Joint derivative continuity gives a>0 and a parameter
neighborhood U1 on which the derivative norm is at most q for every
state in the closed ball A=closedBall(y0,a). Shrink the parameter
neighborhood so that

    ||F_theta(y0)-y0|| <= (1-q)*a/2.

The convex mean-value theorem yields Lipschitz constant q on A, and

    ||F_theta(y)-y0||
      <= q*a+(1-q)*a/2 < a                 (y in A).

Thus the SAME closed ball is a Banach self-map for every nearby theta.
It has a unique fixed point y_theta inside A; all points of A converge
to it. No moving fixed point, parameter IFT, or continuity of a chosen
fixed-point branch is required. The fixed pair is necessarily diagonal.
Equal marginal totals identify its positive column eigenvalue as one.

For every z in the common compact B, base global convergence supplies an
entry time n_z into ball(y0,a/4). Continuity of that finite base iterate
gives a relatively open neighborhood of z in B entering ball(y0,a/2)
at the same n_z. Take a finite subcover and let N be the maximum entry
time. At the BASE parameter the a/2 ball is invariant, since y0 is an
exact fixed point and the local Lipschitz factor is q. Therefore

    F_theta0^[N](B) subset closedBall(y0,a/2).

Joint continuity of the N-th iterate and compactness of B give one
further parameter neighborhood U2 on which its distance from the base
iterate is less than a/4 uniformly on B. Hence F_theta^[N](B) lies in
ball(y0,3a/4), inside the common fixed ball A. Every arbitrary initial
pair enters B in two steps, then A after N more, then converges to
y_theta. This is the complete all-pairs openness conclusion.

The maximum-time step uses invariance only at the base parameter; the
perturbed map is sent directly into its common invariant fixed ball.
There is no unproved uniform base-convergence premise.

## 6. Restore the same original matrix and common marginal total

For every nearby normalized theta and positive original v, use the exact
positive cumulative history Q from `original_has_recurrence`, with
Q0=1/v and Q1=1. `normalized_log_recurrence` identifies its anchored
log-pair with F. The all-pairs theorem therefore gives convergence of
`normalize j0 (Q n)` to exp(s_theta), strictly positive coordinatewise.

Apply the frozen `R1_original` to this SAME K,r,c,Q. It returns the exact
fixed column, convergence of the actual original matrix sequence and both
prescribed marginals. Define positive factors a_i=r_i/(Kb)_i and b_j
as in the existing rank-two completion. This avoids replacing the actual
original matrix history by an informal equivalent scaling recurrence.

For original equal total C>0 normalize r'=r/C,c'=c/C before locating
the parameter in U. The sinkhorn map is unchanged by this common target
scaling. Thus the very same positive Q recurrence has the needed profile
limit. Apply `R1_original` directly with the ORIGINAL r,c and K; it
restores the exact common total automatically. A separate convergence
premise for normalized matrix iterates is not necessary.

Final tops must cover every positive original v and every arbitrary
positive current/previous pair, not only the finite compact box. No
uniform numerical entry time or radius is claimed from this existence
proof.

## 7. Compact uniformity and the genuine-rank-three clients

Define the compact source set in the finite-dimensional ambient parameter
space by the paper's entry bounds [alpha/2,2 beta], probability equalities,
positive target lower bounds and ordinary rank<=2. Derive closedness of
the rank condition from vanishing of every 3-by-3 minor. If a shape has
fewer than three rows or columns it is automatic. Selection maps with
repeated indices do not require an injectivity premise: determinant zero
is still correct. Bounded closed coordinates give compactness.

Let G be the relative open all-pairs convergence set obtained in Section
5. Every source point belongs to G. A compact thickening/tube lemma gives
a single d0>0 inside G. Choose epsilon<min(d0,alpha/2). If an actual
K in [alpha,beta] is within Frobenius epsilon of a real rank<=2 matrix
Khat, every coordinate of Khat lies in [alpha/2,2 beta]. The SAME target
pair therefore belongs to the compact source with Khat. The actual
parameter differs only in its matrix coordinate and lies in G.

For an m-by-3 matrix, minimize ||Kv|| on the unit sphere in R^3. With
||v||=1, the rank-one correction Khat=K-(Kv)v^T annihilates v, has
rank at most two and Frobenius distance ||Kv||. For a 3-by-n matrix use
a unit vector u in R^3 minimizing ||K^T u|| and Khat=K-u(u^T K).
Do not minimize over the unit sphere in R^n for n>3, where a kernel can
make that different minimum identically zero. No explicit singular-value
threshold is produced.

The rank-exactly-three corollary requires BOTH dimensions at least three.
For a rank-exactly-two base choose a nonzero 2-minor and a distinct third
row/column. A positive one-entry perturbation at their intersection has
selected 3-determinant t times the old 2-minor and rank at most three,
hence exactly three. Continuity and the neighborhood theorem supply a
positive small t. Rank-one bases can first be approximated by rank-two
positive bases. These are qualitative full-rank-three existence results,
not convergence of arbitrary rank-three matrices.

## 8. Derived finite power and exact rational certificate

The complete finite-power proof is now pinned above. Its premise for a
generic dynamical lemma is all-pairs convergence to one fixed point plus
the proved quadratic local contraction. The physical rank-two client
DERIVES both premises from Sections 2 and 4. They are not retained as
assumptions in the final rank-two neighborhood theorem.

Use ANY fixed common compact convex invariant log box B, including a
rational-profile box chosen from a coarse positive parameter box. The
finite-entry argument gives N such that F_theta0^[N](B) lies in a smaller
invariant q-local contraction ball. In the SAME quadratic norm set

    L = max(1,max_(z in B) ||D F_theta0(z)||).

All first N derivative factors have norm at most L because B is invariant;
the next k factors have norm at most q because the local ball is invariant.
The exact iterate chain rule therefore proves

    ||D(F_theta0^[N+k])(z)|| <= q^k L^N       (z in B).

Choose k with this bound <=1/4 and M=N+k>=1. This DERIVES contraction
of one FINITE power on the ENTIRE B. Joint C1 continuity on the compact
B preserves a strict margin for nearby parameters. This alternate generic
layer can replace the final perturbation step in Section 5. It does not
postulate a bound on possible periods or use any period-exclusion theorem.

For the computational interface, allow arbitrary positive raw target
weights rbar,cbar. For a specified original common total C>0 define

    r=C*rbar/(sum rbar), c=C*cbar/(sum cbar).

The raw map Shat with weights rbar,cbar differs from the actual S by
the positive scalar (sum rbar)/(sum cbar), so their anchored pair maps
are identical. This permits ordinary positive parameter boxes without
requiring each ambient box point to satisfy a mass equation. Final
original reconstruction always uses the two normalized-to-C targets.

Fix exact rational positive parameter bounds. For every nonanchor j,
the same weighted-average argument gives rational output bounds

    L_j=(cbar_j^-/cbar_j0^+) min_i(K_i,j0^-/K_i,j^+),
    U_j=(cbar_j^+/cbar_j0^-) max_i(K_i,j0^+/K_i,j^-).

Choose a rational positive profile rectangle D with lower endpoints <=L
and upper endpoints >=U, and anchor exactly 1. The literal rational map

    H(u,v)=(normalize(Shat(u^2/v)),u)

preserves D x D and absorbs arbitrary positive directions after two steps.
Its log image B is the fixed compact convex set used in the proof.

No floating logarithm is needed for derivative evaluation. At z=u^2/v,
define the actual finite probabilities

    m_i=sum_j K_ij z_j,
    pi_ij=K_ij z_j/m_i,
    nu_j=sum_i rbar_i pi_ij,
    alpha_ij=rbar_i pi_ij/nu_j,
    P_jh=sum_i alpha_ij pi_ih.

The anchored ordinary derivative is B_jh=P_jh-P_j0,h for j,h!=j0.
The actual current-first logarithmic pair derivative and rational update
are exactly

    J=[[2B,-B],[I,0]],
    uplus_j=(cbar_j/cbar_j0)*z_j*nu_j0/nu_j, vplus=u.

Every denominator in these formulas is strictly positive. The logarithmic
map itself is not rational, but J and its ordered product along the
literal H iterates ARE rational functions of initial positive profiles and
parameters. In particular cbar changes subsequent states and must remain
in the finite-iterate product. Let

    J_M=J(H^[M-1](u,v)) ... J(u,v).

Prove this is D(F^[M]) by exponential conjugacy and the actual chain rule.
The product order must be checked, not inferred from a symmetric proxy.

The finite certificate consists of a positive rational parameter box P,
an invariant rational D, M>=1, a symmetric rational positive definite Q,
and a finite closed rational rectangular cover of P x D x D. On EVERY
cell exact rational interval recomputation must prove positivity of all
denominator intervals and of every leading principal minor of

    R=(3/4)Q-J_M^T Q J_M.

The checker also proves exact positive leading minors for Q, output
bounds, every box inclusion and complete closed-cell coverage. Literal
symmetric R has positive leading minors, hence is positive definite by
Sylvester/Schur elimination. This gives one uniform Q-norm derivative
bound sqrt(3/4)<1 on the WHOLE convex log B. Plain diagonal dominance
is not a complete substitute for the general positive-definite test.

Banach on B gives a unique F^[M] fixed point y*. Because F(B) is in B,
commutation shows F(y*) is another F^[M] fixed point, hence F(y*)=y*.
Each residue class modulo M tends to this SAME point by continuity of
the finitely many maps F^[s], s<M. A finite-residue limit lemma then gives
convergence of the entire history; two-step absorption covers every
initial pair. Section 6 supplies the exact SAME-original conclusion.

The interval-refinement completeness layer has the following explicit
proof obligations, all provided analytically by the pinned companion:

1. Choose a coarse positive rational parameter box containing the base
   real parameter in its interior, and keep its absorbing D fixed.
2. From the derived norm bound <=1/4 choose rational symmetric Q with
   (3/4)Qstar<=Q<=(5/4)Qstar. Then uniformly
   J_M^T Q J_M <=(5/48)Q, so a strict perturbation margin remains.
3. Joint C1 continuity on the compact state box gives a smaller positive
   rational parameter box P containing the base, with
   J_M^T Q J_M <=(1/2)Q. Thus R>=(1/4)Q on P x D x D.
4. Every leading minor has a strictly positive compact minimum. All
   intermediate rational expressions are bounded there and every quotient
   denominator is bounded away from zero. A finite-expression induction
   proves uniform convergence of natural interval widths to zero as the
   rational grid mesh tends to zero, including signed products and finite
   determinant expansions. Hence some FINITE exact grid certifies every
   minor. Repeated-variable dependency affects efficiency, not completeness.

Rational Q approximation uses the finite-dimensional openness of positive
definite forms; interval refinement uses actual positive-denominator guards.
Neither step assumes the base matrix or unknown fixed point is rational.
A fair enumeration over M,Q,smaller parameter boxes and grid depth is a
semidecision procedure for the deliberate all-pairs property on rational
input. Completeness for irrational bases means existence of a rational
certified box containing them; it does not provide an algorithm for an
unspecified real-number representation.

The physical soundness theorem for an ACCEPTED finite certificate is
independent of rank and covers all parameters in its box. Rank<=2 is used
only to DERIVE existence of such finite certificate data near that locus.
No concrete finite certificate has yet been supplied or checked. No bound
on M or grid size, new full-rank matrix instance, transpose/row-side
dimension reduction or general rank-three convergence is claimed.

## 9. Planned source layers, installed APIs and final gates

The implementation can proceed in separate new modules for:

1. fixed anchored log coordinates and actual C1 parameter family;
2. positive column gauge, maximum-ratio uniqueness and original-to-all-pairs
   transfer from the frozen ordinary-rank theorem;
3. common physical compact convex absorption;
4. actual balanced derivative/Gram/variance and the zero-safe modal norm;
5. generic fixed-ball Banach and compact finite-entry perturbation;
6. actual joint neighborhood and SAME-original completion;
7. compact uniform low-rank distance, then optional three-singular-value
   and rank-three perturbation clients;
8. the separately reviewed generic finite-power/rational-certificate layer.

Installed Mathlib source was inspected before writing this route. Useful
exact APIs are:

* `LinearMap.IsSymmetric.eigenvectorBasis`,
  `apply_eigenvectorBasis`, `eigenvectorBasis_apply_self_apply` in
  `Mathlib/Analysis/InnerProductSpace/Spectrum.lean`;
* `LinearMap.IsPositive.nonneg_eigenvalues` in
  `Mathlib/Analysis/InnerProductSpace/Positive.lean`;
* `Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le` and
  `Convex.lipschitzOnWith_of_nnnorm_fderiv_le` in
  `Mathlib/Analysis/Calculus/MeanValue.lean`;
* `ContractingWith.fixedPoint`, `fixedPoint_isFixedPt`,
  `fixedPoint_unique`, `tendsto_iterate_fixedPoint`, already used with
  complete closed-ball subtypes in the frozen abstract certificate;
* `IsCompact.elim_finite_subcover` and `generalized_tube_lemma` in
  `Mathlib/Topology/Compactness/Compact.lean`;
* `IsCompact.exists_cthickening_subset_open` in
  `Mathlib/Topology/MetricSpace/Thickening.lean`.

The physical local derivative/norm and compact all-pairs bridge are new
proof obligations, not existing library theorems asserted by name. The
rank-closedness and singular-value clients may need additional elementary
finite-dimensional linear algebra. No outside theorem is a new axiom.

Before Lean implementation, this complete route and any incorporated
finite-power companion require the coordinator/A2/A4 full mathematical
gates. Final implementation then needs the usual complete body semantic
review, frozen import/source closure, one owned cold build, one independent
coordinator cold build, standard-axiom checks, and an explicit explanation
of the final SAME-original quantifiers. Generic conditional layers may be
reported as such while incomplete; the new physical neighborhood theorem
cannot be marked complete until every physical premise above is derived.
