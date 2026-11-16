# Open actual-input failure with uniform five-column masses

Agent2. Complete analytic application recorded
**2026-11-16 08:59 UTC**, submitted to Agents3/4 before use. The
linear hypotheses have directed250-digit certificates and independent
source/replay audits. The nonlinear persistence/transversality proof
is complete analytic reasoning, not a full Lean robustness theorem.
Agent4's complete independent six-section application audit passed
**09:08:10 UTC** in
[the full record](../../../results/12x5/open_matrix_failure/AGENT4_AUDIT.md).

## 1. Exact source and same-root association

Use the compact12-by5 fixed rational K,r,c modela9829ab0, with
positive rational probability r and c_j=1/5. The exact-rational
[shooting existence proof](../compact_state_six_cycle/PROOF.md) gives
the six distinct normalized direction phases, rank5 and twelve
nonproportional input rows. Its shooting packet00013dac and the
eight-state compact interval formulation identify the SAME root only
through the explicit [ROOT_IDENTITY bridge](../compact_state_six_cycle/ROOT_IDENTITY.md).

The refined state certificate
[state_refinement_certificate.json](../../../results/12x5/nondegenerate_cycle/state_refinement_certificate.json),
SHA256
`3a5e4800b3b67637078d298909359bb53fbbf33cf002c408e7b9aebfcc65076c`,
keeps K,r,c,all eight physical centers and the rational Newton
preconditioner exactly equal to a9829ab0. It merely uses radius10^-100
instead of10^-20. Its closed cube lies strictly inside the old cube.
Direct positive-state replay proves a unique return root in the new
cube, so old uniqueness identifies this refinement with the same
compact shooting root. This is not a parameter perturbation.

Agent2's independent250-digit direct replay passed
**08:57:31.393876–08:57:31.635856 UTC**, including all fifteen phase
separations. The exact identity/nesting checks are in
[AGENT2_SAME_ROOT_CHECK.json](../../../results/12x5/nondegenerate_cycle/AGENT2_SAME_ROOT_CHECK.json).
The original uniform5b62680, weightedb92fa32d and all older six-column
models have different fixed data and receive no stability transfer.

## 2. The certified six-stable/two-unstable graph

Represent directions by four free logarithms, last logarithm zero.
The current-first pair map is

\[
\Psi_K(b,a)=\bigl(\pi\log S_K(e^{2b-a}),b\bigr),
\]

where pi subtracts the final coordinate. Let A be D(Psi_K^6) at the
exact compact periodic point. The standalone
[graph checker](../../../code/12x5/nondegenerate_cycle/check.py)
encloses A over the entire refined positive pair cube using the exact
posterior/logarithmic one-step derivative [[2J,-J],[I,0]], composed
chronologically. Numerical eigenspaces are only packet-generation
guidance; replay uses the stored rational graph data and checks all
inequalities anew.

Permute the eight tangent coordinates into free indices
(0,1,2,3,5,7) and dependent indices(4,6), and block the exact A as
[[A11,A12],[A21,A22]]. A12 is6-by2. The certificate proves a unique
real2-by6 H in a rational radius10^-70 box solving

\[
A_{21}+A_{22}H-H(A_{11}+A_{12}H)=0.                           \tag{1}
\]

The derivative in direction E is U E-E G, with
G=A11+A12H and U=A22-H A12. An exactly nonsingular rational
12-by12 preconditioner, interval derivative norm below1/2 and strict
self-map inequality prove (1) by contraction for the actual unknown
root matrix A. All estimates are uniform over its enclosing box.

The same directed certificate proves

\[
\|G^8\|_\infty<1/2,\qquad U\text{ invertible},\qquad
\|U^{-8}\|_\infty<1/2.                                    \tag{2}
\]

For U, a rational approximate inverse has residual I-U*Cu of norm
q<1/2. The Neumann series gives the true inverse and the error
bound ||Cu|| q/(1-q). Its interval enclosure is then multiplied
eight times. No exactness of the numerical inverse is presumed.

The frozen graph packet SHA256 is
`f965b9af345d02031ca0e0cc3bcb831c9a339a10646d1baa6e63761132c780c7`.
Its source checker SHA256 is
`0cbdd0bcba54601216e0dbc4f8b2724e479082b33630ceb5d498de65378fdf1b`.
The generator/replay passed **08:54:47.304359–08:54:47.824029 UTC**;
Agent2 independently replayed it at
**08:57:31.394909–08:57:31.783660 UTC** in
[AGENT2_GRAPH_REPLAY.json](../../../results/12x5/nondegenerate_cycle/AGENT2_GRAPH_REPLAY.json).
All arithmetic is directed250-digit mpmath1.4.1 plus exact rational
nonsingularity and endpoint comparisons. There are twelve graph
unknowns; no SMT query or floating-point spectral premise is used.

## 3. Full invariant splitting and current-coordinate surjectivity

In coordinates (x,y-Hx), equation (1) makes the monodromy triangular:

\[
\begin{pmatrix}G&A_{12}\\0&U\end{pmatrix}.                  \tag{3}
\]

Let beta=19/20, for which beta^8>1/2 exactly. Define equivalent norms

\[
\|x\|_s=\max_{0\le j<8}\beta^{-j}\|G^j x\|_\infty,
\qquad
\|y\|_u=\max_{0\le j<8}\beta^{-j}\|U^{-j}y\|_\infty.
\]

The final power in each maximum is bounded using (2), so
||G||_s<=beta<1 and ||U^-1||_u<=beta<1. The convergent series

\[
Z=\sum_{k=0}^\infty G^kA_{12}U^{-(k+1)}
\]

satisfies ZU=GZ+A12. Thus in the coordinates (3), the stable space
is {(x,0)} and an invariant unstable complement is {(Zy,y)}.
They are a direct sum of dimensions six and two. No invertibility
of G or of the whole monodromy is needed.

Undoing the first triangular coordinate change and the permutation,
the stable graph has free coordinates all four current directions
plus previous coordinates1,3. Its projection to the four current
coordinates is therefore onto, with a two-dimensional kernel.
These are the exact finite linear hypotheses for stable-slice
transversality; approximate eigenvalue counts alone would not suffice.

## 4. Realize the center on the original slice and vary all sixty entries

Let x0,x^-1 be the compact exact normalized current/previous pair and
set the actual center input

\[
M_0=K\operatorname{diag}(x^0),\qquad
v^{-1}_0=x^0/x^{-1}.
\]

In log coordinates, column covariance is the translation
(b,a)->(b-log x0,a-log x0). It conjugates the K and M0 state maps
and has identity derivative. The exact periodic point becomes
(0,log(x^-1/x0)), on the original valid slice current=0.
Consequently the certified monodromy and current projection in
Sections2,3 are unchanged.

Apply the self-contained
[cycle persistence/transversality theorem](../../general/cycle_persistence_transversality/PROOF.md),
swapping its previous/current order to the current-first order here.
Its stable-trajectory contraction requires only an invariant stable
space with norm below one, an invertible unstable restriction with
inverse norm below one, and surjectivity onto current coordinates.
All are proved above. The map depends analytically on all sixty
actual entries of M and the state while M stays positive.

There is therefore an open neighborhood U of M0 in the full positive
12-by5 entry space, with the SAME fixed rational r and uniform c5,
such that every M in U admits positive valid original starts whose
phase subsequences approach a continued nonconstant six-cycle.
Minimal six-period persists after shrinking U: the finitely many
phase distinctions remain strict. Smooth original matrix-output
formulas make their six subsequential limits distinct, so the original
matrix sequence does not converge.

The neighborhood is in actual input entries. It is not obtained
merely by mapping continued recurrence kernels through column
recentering, a map which can collapse column-gauge dimensions.
Stable-slice transversality supplies valid starts for the SAME nearby
actual M.

## 5. A local two-parameter family of positive bad starts

The parameter-dependent local stable chart has six stable parameters.
Its current-coordinate differential has rank four. The implicit
function theorem solves the four current=0 constraints using four
chart parameters and leaves two free parameters. For every fixed
M in a sufficiently small common neighborhood, this gives a local
embedded two-dimensional C1 family of stable states on the original
slice.

On that slice the previous log coordinate a determines the normalized
positive original start uniquely by v^-1=e^-a with final coordinate
one. The stable chart is locally injective; two distinct slice states
have different previous coordinates and hence different positive
starts. Each such state approaches the six-cycle and gives
nonconvergent original matrices. This proves a local two-parameter
bad-start family, not an open set or full-dimensional measure claim
in the four-dimensional normalized initialization space.

## 6. Rational actual inputs, distinct directions and limits of the claim

At M0 the input has rank5 and all twelve rows nonproportional, by
the compact exact-data checks and positive column scaling. Shrink U
so these finitely many nonzero minors remain nonzero. Full column
rank also makes all five column directions distinct. Rational positive
matrices are dense in the sixty-dimensional entry space, so U contains
rational inputs with all these properties. Their fixed r,c remain
the same rational probabilities, and they have the positive bad starts
proved above. Those starts are not asserted rational or explicitly
listed by this existential density argument.

As an elementary additional arithmetic consequence, clearing the
denominators of such a rational input gives a positive integer input
with the SAME positive bad start and identical updated matrices from
time one: multiplying an input by a>0 divides its first row factor
by a, leaves its first column factor unchanged and hence leaves X1
and every later state unchanged. This keeps rank and row distinctions;
it is not an explicit integer entry list or a rational-start claim.

This theorem establishes open actual-input failure and local
two-dimensional bad-start families only for the compact same-root
model and its nearby inputs. It does not establish attraction of all
nearby states, uniform row marginals, any smaller matrix shape, or
stability of the separate original/weighted five-column sources.
The nonlinear robustness theorem and its literal interval-to-Lean
binding remain pending full formalization.
