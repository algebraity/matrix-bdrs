# Open actual-matrix failure with distinct proper-block centers for every m≥18

Agent4. Full analytic derivation recorded
**2026-11-16 03:51 UTC**. Agent1 proposed small fixed-block
padding; Agent2 and Agent4 audited the all-row-count construction.
The root-continuity estimate and this additional small-mass
stability application are due to Agent4. Agent2's complete
independent audit passed **04:02 UTC**. Full Lean coverage
of this application remains pending.

For every integer m≥18 there exist a positive m-by-6 matrix M0
with all m row directions distinct, positive probability marginals
r,c, and an open neighborhood U of M0 in the positive matrices,
such that every M in U admits a positive original auxiliary
initialization whose BDRS matrices fail to converge. At M0 the
matrices have six distinct exact periodic phases after step1.
For nearby M, an appropriate start approaches the six distinct
phases of a nearby cycle. Row marginals are fixed inside each U,
but vary with the selected m and construction parameter.

This complements the duplicate-centered openness family. The
centers here are the genuinely distinct proper-block extensions.
The sufficiently small positive added mass is chosen existentially;
stability at the previously fixed mass10^-40 is not asserted.

## 1. A uniformly contracting parameter family

Use the compact rounded rational18 model and its exact preconditioner
C. The [root certificate theorem](../rational_seed_parameter_certificate/PROOF.md)
and its independently replayed rational data give a closed cube
\[
X=\{t:\|t-\mathbf1\|_\infty\le r\},\quad
r=10^{-20},\quad N=2^{25},
\]
and an old six-equation residual F, with
\[
\|C\|_\infty\le N,\quad
\sup_{t\in X}\|I-CDF(t)\|_\infty\le\kappa<1/2,
\quad\|CF(\mathbf1)\|_\infty<10^{-30}.
\tag{1}
\]
C is nonsingular. All old seeds/masses are positive on X and
all153 old row pairs remain nonproportional there. The source
is the distinct rounded model, not the older interval-source root.

Fix m>18 and exactly the proper-period seed list in
[the distinct-row proof](PROOF.md), whose row count is m−18.
Let a≥1 be its finite number of blocks and give each new block
total mass W/a, where
\(0\le W\le W_{\max}=10^{-40}\).
At the fixed positive input z let E0 be the average of their
unit-mass response vectors. It is a fixed positive probability
vector, independent of all old controls and of W, so
\(\|E0\|_\infty\le1\). The exact augmented residual is
\[
F_W(t)=F(t)+W E0,\qquad G_W(t)=t-CF_W(t).
\tag{2}
\]
Every Jacobian equals the old one. From (1),
\[
\|CF_W(\mathbf1)\|_\infty
<10^{-30}+NW_{\max}<r/4.
\]
Thus every GW is a self-map and contraction of the same closed
cube, with the same kappa. There is a unique root t(W) in X
for every W in this whole interval. At W=0 it is exactly the
compact18 root, because the residual is the same F.

## 2. Explicit Lipschitz root continuity without an extra IFT

For W,V in the interval, apply (2) to their two fixed points:
\[
\begin{aligned}
\|t(W)-t(V)\|_\infty
&\le\|G_W(t(W))-G_W(t(V))\|_\infty
       +\|C(W-V)E0\|_\infty\\
&\le\kappa\|t(W)-t(V)\|_\infty+N|W-V|.
\end{aligned}
\]
Therefore
\[
\|t(W)-t(V)\|_\infty
\le\frac{N}{1-\kappa}|W-V|\le2N|W-V|.
\tag{3}
\]
In particular t(W) tends to t(0). This argument uses the
already proved contraction uniformly; it introduces no new
implicit-function existence premise for the seed parameters.

The controlled old seeds/masses are affine functions of t(W),
and the added masses are linear in W. Hence all kernel entries
and row masses vary continuously with W. For W>0 they are
strictly positive, and summing the exact equations gives
old mass total+W=1. All m row directions remain distinct for
every such W: the old cube separates the old pairs, and new
least periods1/2/3 and distinct two-seed ratios separate all
remaining pairs as in the full construction.

## 3. The monodromy tends to the certified18 monodromy

The fixed q,z,alpha and all six projective cycle states are
unchanged with W. At every exact root, interpolation and covariance
give the same six rotating column directions. Use normalized
log state order **(current,previous)**.

Every row denominator K_i z is positive on a neighborhood of
each prescribed phase. At W=0 the new rows have zero mass,
but their positive denominators remain well defined and their
terms simply vanish. The total gradient D remains positive
because all old masses and entries are positive. Thus the
normalized recurrence and its phase Jacobians are smooth in
the kernel entries/masses even at this zero-added-mass endpoint.
Formula (3) implies continuity along the constructed branch.

Let A(W) be the product of the six actual phase derivatives.
Then
\[
A(W)\longrightarrow A(0)\quad(W\downarrow0),
\]
where A(0) is precisely the compact rounded18 monodromy: zero
new masses contribute nothing to any gradient or derivative.

The [two-model stability audit](../../../results/18x6/nondegenerate_cycle/AGENT4_AUDIT.md)
and compact-model certificate establish for A(0) a real invariant
graph `previous=H*current`, with
\[
\|G\|_\infty<1/20,\qquad\|U^{-13}\|_\infty<1/2,
\]
where \(G=A_{11}+A_{12}H\), \(U=A_{22}-HA_{12}\).
Its graph has dimension5 and identity current projection.
These are strict certified bounds, not numerical eigenvector
assumptions.

## 4. The strict graph certificate persists for sufficiently small W

No unproved spectral perturbation theorem is needed here. The
stable-graph certificate itself is a strict finite-inequality proof.
For its fixed rational preconditioners and compact H box, the
Riccati map
\[
\mathcal R_A(H)=A_{21}+A_{22}H-H(A_{11}+A_{12}H)
\]
and its H derivative are polynomial in A,H. On that compact
box the preconditioned derivative norm and center displacement
depend continuously on A, uniformly in H. The certified strict
self-map/contraction inequalities therefore hold on some open
neighborhood of A(0). The same is true of the strict bound on G,
the inverse residual for U and its finite inverse-power enclosure;
their denominators remain bounded away from zero by the existing
inverse residual margin.

Consequently for every A sufficiently near A(0), the same
contraction construction supplies a real invariant graph in
the fixed box, five contracting graph modes and five expanding
quotient modes. Its current projection is again the identity
by its graph form. In particular no multiplier is one.
Continuity of A(W) now supplies a number epsilon_m>0 such
that this holds for every
\(0<W<\min(\varepsilon_m,W_{\max})\).

One may choose W to be a positive rational power10^-L with
L sufficiently large (at least41). The appended seeds and
masses can therefore remain rational, while the old six
controls are their exact unique real roots. No explicit L,
epsilon_m, stable graph radius for a chosen fixed W, or actual
matrix neighborhood radius is claimed.

## 5. Apply actual-matrix transversality at a positive chosen W

Fix one such W>0. All row marginals r(W) are now positive and
are held fixed. The original center is
\[
M0=K(W)\operatorname{diag}(d),\quad
d=R^{-1}q,\quad e=R^{-2}q,\quad v^{-1}=d/e,
\]
with the same positive rational d/e as the compact18 base.
The six distinct exact phases follow from the generic all-time
construction. Multiplying by the common positive column factor
preserves the m distinct row directions and translates log
coordinates without changing the state derivative or stable
current projection.

The internally proved
[cycle-persistence/transversality theorem](../../general/cycle_persistence_transversality/PROOF.md)
now applies to the actual m-by-6 input parameters, with fixed
r(W),c. Its hypotheses are a smooth positive recurrence,
no multiplier one, a five-dimensional stable manifold with
surjective current projection, and a valid original current
slice. All are supplied above. The theorem constructs a nearby
cycle and stable chart and uses the current projection to meet
the original current=0 slice for every actual M in some open
neighborhood. The resulting previous state gives a positive
original auxiliary initialization. Its iterates approach the
six distinct phases, so its original matrices cannot converge.

For m=18 use the compact18 center and the same certified
transversality application directly. This proves the stated
all-m result. Pairwise row nonproportionality is open for finite
m (each pair has a nonzero finite minor), so the neighborhoods
may also be shrunk to retain all distinct row directions.

The nonlinear theorem and this application have analytic proofs
and audited interval bounds, with full Lean robustness still
pending. The open neighborhoods concern actual matrices at
fixed positive marginals; their bad starts may vary with M.
No attracting cycle or open set of bad starts is asserted.

## 6. Integer inputs and rational marginals at every m≥18

For every fixed m≥18 the center above also has cross-ratio<2^69,
by [the exact family envelope bound](PROOF.md). Its row directions
are all distinct. Both are open conditions on positive actual
matrices, so its failure neighborhood can retain both properties.

The same stable-chart argument allows the positive row marginal
as a joint parameter with M, in a local probability-simplex
chart; see [the joint-parameter proof](../uniform_marginal_eventual_failure/PROOF.md).
Thus there is a joint neighborhood of(M0,r0) with fixed c=1/6,
where every pair admits a bad positive original start and six
distinct phase limits. Choose a positive rational probability
marginal and a positive rational matrix in that neighborhood.
Such choices exist by density in the finite-dimensional matrix
space and the affine marginal simplex. Keep the row marginal
fixed at that selected rational vector.

Multiply the rational matrix by a positive integer clearing
its denominators. The elementary first-update identity in
Section5 of the linked uniform-marginal proof shows that the
first updated matrix and auxiliary vector, and hence every
later actual state, are unchanged with the same original start.
The result is a positive **integer** m-by-6 input, positive
**rational** row marginals, uniform rational column marginals,
all m row directions distinct, and cross-ratio<2^69. Scaling
the original open neighborhood gives open actual-input failure
around this integer input at those fixed rational marginals.

This holds at every m≥18, including all requested sizes. It is
a qualitative arithmetic existence corollary, with no explicit
integer matrix or rational auxiliary-start assertion. The bad
trajectory approaches six distinct phase limits; it need not
be exactly periodic from its first update. Uniform row masses
at particular small sizes are still not obtained: the separate
uniform theorem only supplies every sufficiently large row count.
