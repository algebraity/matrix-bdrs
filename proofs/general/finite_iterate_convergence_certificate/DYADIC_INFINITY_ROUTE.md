# Exact dyadic intervals and a fixed-norm finite-iterate certificate

Agent2, 2026-11-17 UTC. Complete proof and implementation route BEFORE
specialized code. The physical map, positive output box and original
reconstruction are those of the frozen
[finite rational certificate proof](PROOF.md), SHA5349e18c.
That proof's general rational-Q/Sylvester certificate is unchanged.
The first implementation described here instead uses the fixed
coordinate maximum norm and exact integer outward rounding. No actual
certificate, numerical radius, execution or new matrix instance is
supplied by this paper.

## 1. Physical coordinates and the fixed-norm acceptance condition

Retain strictly positive raw parameters theta=(K,rbar,cbar), one actual
column anchor j0, positive normalized current/previous profiles u,v
with u_j0=v_j0=1, and the literal rational map H from the linked proof.
Its exponential conjugate is the CURRENT-first log-pair map F. The
actual physical targets of common original total C>0 are

    r=C*rbar/sum rbar, c=C*cbar/sum cbar.

Their Sinkhorn map differs from the raw-weight map by a common positive
scalar only. Neither input target vector is silently replaced.

Let d=2(n-1), n>=2. Use the SAME anchored coordinate ordering for R^d
at every stage and the ordinary maximum norm. For an integer M>=1,
the ordered log-Jacobian product is

    J_M=J(H^(M-1)(u,v))*...*J(u,v),
    J=[[2B,-B],[I,0]], B_jh=P_jh-P_j0,h.               (1)

The probabilities P and the rational update H are literally formulas
(4)--(7) of the linked proof. This is the Jacobian of F^M in LOG
coordinates, not the ordinary Jacobian of H in positive coordinates.
Column targets remain in every intermediate H state.

The new certificate requires, on EVERY point of a common positive
parameter/profile box,

    max_i sum_j |(J_M)_ij|<=1/2.                      (2)

This is exactly the induced coordinate-maximum operator norm. It uses
no chosen quadratic form, eigenvalue approximation or Sylvester test.
At a fixed M it can be stronger than a weighted-norm criterion; the
completeness statement below permits M to increase.

## 2. Why a fixed coordinate norm loses no completeness

Suppose the deliberate all-pairs convergence premise holds at theta0.
The frozen proof derives, on the entire compact invariant log box B,
a local contraction norm ||.||_*, q<1, a uniform entry time N and a
finite L>=1 such that

    sup_(z in B)||D F^(N+k)(z)||_*<=q^k*L^N.           (3)

There are fixed finite constants a,b>0 with

    ||w||_infty<=a||w||_*, ||w||_*<=b||w||_infty.

For every linear operator A this gives ||A||_infty<=ab||A||_*.
Consequently the left-hand side of (3), measured in the coordinate
maximum norm, tends to zero. Choose one M=N+k>=1 for which it is at
most 1/4. Joint derivative continuity on compact B supplies a parameter
neighborhood where

    sup_(z in B)||D F_theta^M(z)||_infty<=1/3.          (4)

Choose a closed positive rational parameter box P inside it. Keep the
coarse rational positive absorbing profile box D used to define B;
it remains invariant because P stays in that coarse parameter domain.
This step uses neither a rational fixed point nor rationality of a,b.
They prove existence of a finite M, not a numerical choice of it.

Thus there is strict room between the actual bound 1/3 and the exact
acceptance threshold 1/2. Dyadic interval refinement will eventually
detect that room. No rational-Q enumeration is needed in this variant.

## 3. Exact integer outward rounding at one fixed precision

Fix a nonnegative integer precision p and let S=2^p. A dyadic interval
is a pair of signed integers (l,u), l<=u, representing [l/S,u/S].
All evaluations on one candidate use this SAME p. Unbounded exact
integers, or explicitly checked nonoverflow arithmetic, are required.

For integer a and positive integer b define floorDiv(a,b) by

    b*floorDiv(a,b)<=a<b*(floorDiv(a,b)+1),
    ceilDiv(a,b)=-floorDiv(-a,b).

This is floor division also for NEGATIVE a, not truncation toward zero.
An exact rational a/b, b>0, is enclosed by

    (floorDiv(S*a,b),ceilDiv(S*a,b)).                  (5)

Each rounded endpoint differs outward from the exact endpoint by less
than 1/S, except that exact dyadics have zero error. The following
integer operations implement interval arithmetic with outward rounding
after EVERY arithmetic node:

    (l,u)+(a,b) = (l+a,u+b),
    -(l,u) = (-u,-l),
    (l,u)-(a,b) = (l-b,u-a).

For multiplication put

    tmin=min(l*a,l*b,u*a,u*b),
    tmax=max(l*a,l*b,u*a,u*b),
    Mul((l,u),(a,b))=(floorDiv(tmin,S),ceilDiv(tmax,S)). (6)

If l>0, positive reciprocal is

    Inv(l,u)=(floorDiv(S^2,u),ceilDiv(S^2,l)).           (7)

Division is Mul with this Inv, including both rounding operations.
Inv is NOT evaluated when the lower endpoint is zero or negative.
That candidate cell is then inconclusive; no positive epsilon is
substituted for an unproved denominator bound.

To prove enclosure, addition/negation use exact interval endpoints.
The unrounded product endpoints are tmin/S^2,tmax/S^2; applying (5)
at precision p is exactly (6). For a positive interval [l/S,u/S],
the reciprocal endpoints are S/u,S/l; rounding them gives (7).
Induction on the finite expression graph therefore encloses every
literal rational expression whenever all its division guards pass.
No floating arithmetic, logarithm, exponential or numerical tolerance
occurs in these operations.

## 4. Evaluate the actual physical graph with proved guards

The expression graph consists of the actual normalized rational
profile updates, the finite posterior sums and positive divisions,
the signed anchored blocks in (1), and their ORDERED matrix product.
Start with the identity product and update W_next=J_current*W.
The return product has order J_(M-1)...J_0.

The source parameter bounds and profile box D have exact rational
endpoints. Their initial cell intervals are rounded outward by (5).
The actual anchor coordinates are identically one and are kept as
the exact interval (S,S). They are not widened into free variables.

Before evaluating cells, validate the global output bounds exactly.
For every nonanchor j and row i, a sufficient rational check for
profile endpoints l_j,h_j is

    l_j*(cbar_j0^+)*(K_ij^+) <= cbar_j^-*K_i,j0^-,
    h_j*(cbar_j0^-)*(K_ij^-) >= cbar_j^+*K_i,j0^+.      (8)

All these factors are positive; these are exact positive-rational
comparisons by integer cross multiplication.
They are precisely l_j<=L_j and h_j>=U_j from the frozen proof,
simultaneously for all rows. They establish invariance of D x D and
two-step absorption for every actual parameter in P.

Two optional enclosure tightenings have independent exact reasons:

* After every profile update, intersect its enclosures with the outward
  dyadic enclosure of D. Actual prefix membership in D follows from
  (8), BEFORE this intersection is used.
* Literal pi_i, alpha_.j and P_j. are probability vectors. Their
  individual entries may be intersected with [0,1]. This is a proved
  finite identity, not a claim that signed B or J entries are positive.

An intersection takes max of lower and min of upper integer endpoints.
It must be nonempty. An empty intersection cannot be used to skip a
cell or pass a vacuous test. These tightenings preserve enclosure
and cannot increase distance from an actual enclosed value.

Every physical reciprocal must still have strictly positive interval
lower endpoint at its point of use. Low precision or a coarse cell
may prevent that proof even though the true denominator is positive.
The only permitted response is refinement or an inconclusive/rejected
candidate. Algebraic cancellations and extra range intersections must
have their own exact identities if later implemented.

Keeping one dyadic denominator avoids the repeated rational-denominator
growth of unrounded Fraction compositions. It is not a general runtime
or grid-size bound. State/probability intersections can keep stage
ranges controlled; signed return products may still grow geometrically
before sufficient contraction is detected. No efficiency theorem is
claimed.

## 5. Uniform consistency requires BOTH mesh and precision refinement

Fix the finite M and a compact positive domain P x D x D. Every actual
intermediate node of the prescribed finite graph is continuous there.
Every denominator node is strictly positive, hence has a positive
minimum. Actual H prefixes stay in D, as independently proved in (8).

Let eta be the maximum width of any free input coordinate cell, and
put omega=eta+2^(-p). For sufficiently small omega, the following
strong consistency statement holds at EVERY graph node E: for every
actual point x in a cell and every y in the computed interval I_E,

    |y-E(x)|<=C_E*omega,                               (9)

with a finite C_E independent of the cell. Its proof is a finite
expression induction, shrinking a common positive omega0 if needed.
An input coordinate has this bound with C_E=1, since it is rounded
outward from its cell; an exact rational constant has the same bound.
Addition adds constants, and negation preserves them.

For multiplication, let |E_A|<=K_A and |E_B|<=K_B on the domain.
For omega<=1 the interval operands are bounded by K_A+C_A and K_B+C_B.
The product difference bound and one rounding error give, for example,

    C_AB=(K_A+C_A)*C_B+(K_B+C_B)*C_A+1.

For a reciprocal node with E_A>=a>0, choose omega so C_A*omega<=a/2.
Its input interval then has lower endpoint at least a/2>0, so its
guard passes. The identity |1/y-1/E_A|=|y-E_A|/(y*E_A) and rounding
give C_Inv=2*C_A/a^2+1. Division follows by composition. There are only
finitely many nodes, so one omega0 works for all denominators and all
these constants. Signed matrix products and finite determinants are
covered by the same arithmetic induction. Valid intersections only
tighten the result.

This proves enclosure consistency uniformly as eta->0 AND p->infinity.
It does NOT prove completeness at one fixed precision: even a point
cell can retain outward-rounding error at finite p. Nor is increasing
p alone sufficient to remove natural interval dependency on a fixed
wide cell. Both refinements must be available.

## 6. An exact integer acceptance test covers all histories

Suppose the computed return-entry intervals on a cell are
(l_ij,u_ij)/S. Define exact nonnegative integers

    R_i=sum_j max(|l_ij|,|u_ij|).

Accept the cell only if

    2*R_i<=S for EVERY row i.                          (10)

Every actual return Jacobian then satisfies (2) on that cell. A
complete finite closed cover of P x D x D gives this bound everywhere.
For instance, use a uniform depth-h subdivision of every free rational
interval into 2^h equal closed parts. The exact endpoints are
a+(b-a)*k/2^h. They may subsequently be rounded outward for evaluation;
rounding cannot leave uncovered points. Anchor coordinates stay fixed.
The checker reconstructs this grid and checks EVERY cell, including
boundary points, rather than trusting a supplied coverage assertion.

The log image B of D x D is convex, compact and invariant. The mean
value integral gives Lipschitz factor 1/2 for F_theta^M on B. Banach
therefore gives its unique fixed point y*. F_theta(B) is in B, and
commutation shows F_theta(y*) is another M-return fixed point. It is
the same y*, so it is a one-step fixed point. Each residue class
modulo M converges to y*; their finite union gives convergence of the
ENTIRE history. Two-step absorption covers every initial pair.

The fixed column and matrix reconstruction in the frozen proof then
give the SAME original matrix limit and BOTH actual prescribed
marginals, for every positive original auxiliary start. No period
bound, auxiliary-scalar limit or logarithmic numerical evaluation is
needed. The integer M is a contraction-iterate length, not a proposed
orbit period.

## 7. Completeness and a fair precision enumeration

Under the all-pairs convergence premise, Section2 supplies M and a
positive rational parameter box P with the true uniform row norm
bounded by 1/3. The positive domain and finite graph give (9). Let C
bound its finitely many return-entry constants. Choose cell width eta
and precision p so that C*(eta+2^(-p))<1/(6d), and small enough for
every positive denominator guard. At any point of a cell, (9) gives

    R_i/S <= sum_j |(J_M)_ij|+d*C*(eta+2^(-p))<1/2.

Thus every cell satisfies (10). A finite uniform grid suffices.
The dyadic fixed-norm certificate is therefore COMPLETE under the
same all-pairs premise as the general quadratic-form certificate.
It proves an entire parameter box, without computing its fixed point.

For a specified positive rational input, fix a coarse positive rational
parameter box around it and its rational absorbing D. Fairly enumerate
M>=1, smaller positive rational parameter boxes P containing the input
in their interior, grid depth h and dyadic precision p. Each finite
candidate check uses only exact integer/rational input comparisons and
the fixed-p integer operations above. The bounds on M, rational heights,
h and p must ALL increase fairly; no infinite precision or subdivision
loop may block other candidates. Resource-limited checks give no
negative verdict and must be revisited with increasing budgets if
enumeration completeness is claimed.

If all-pairs convergence holds, some candidate eventually passes.
If it fails, soundness prevents a false certificate, while the search
may run forever. For arbitrary real parameters, completeness means
existence of an accepted rational box with the point in its interior;
an exact input interface is still needed to test membership. Interiors
of accepted boxes form the effectively open cover. No algorithm for
an unspecified arbitrary real representation is asserted.

## 8. Schema, control requirements and the unchanged general variant

A first certificate schema should fix the method as
dyadic_log_jacobian_infinity and include, exactly:

* schema version, shape, actual anchor and free-coordinate order;
* exact rational positive lower/upper raw K,rbar,cbar bounds;
* exact rational positive D endpoints with anchor interval {1};
* integer M>=1, uniform grid depth h>=0 and precision p>=0;
* fixed contraction threshold 1/2 and the prescribed expression-graph
  version, including any proved state/probability intersections.

Every numeric source endpoint must be an exact rational representation;
Booleans, floats, NaN and approximate decimal coefficients cannot stand
in for it. Endpoint order, dimensions, positivity, (8), total expected
cell count, exact coverage, every reciprocal guard, return multiplication
order and all row inequalities (10) must be checked. Reports must pin
the input and checker sources and distinguish PASS from an invalid,
inconclusive, interrupted or resource-limited candidate. No cell may
be omitted. Witness intervals or summaries supplied by a producer are
not trusted without reconstruction. No specialized code has started.

The same dyadic primitives can alternatively enclose
(3/4)Q-J_M^T Q J_M and all its leading determinants for a supplied exact
symmetric rational Q. Strict lower integer endpoints prove the frozen
Sylvester certificate; Q's own positive leading minors can be checked
the same way. Uniform consistency proves completeness when there is
a strict positive margin and both mesh/precision refine. Exact Q
symmetry and the literal symmetric matrix expression remain obligations.
That general variant is not silently accepted by the simpler infinity-
method schema and need not be the first implementation.

All conclusions are conditional certificate theorems. No concrete
positive full-rank matrix box, numerical radius, interval run or
unrestricted rank-three convergence theorem has been supplied here.
The previously frozen mathematical/Lean sources are unchanged. Full
independent paper gates must close before any interval implementation.
