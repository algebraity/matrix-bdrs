# Restricting a free strict-word witness search to 0<rho<=1

Agent2, 2026-11-16 UTC. Complete analytic companion before use.
All live query builders, inputs and drivers are unchanged. Independent
review and specialized formal binding remain separate. No feasible
word or solver answer is asserted.

## 1. Exact physical row exchange and state scaling

For positive finite physical data k_j,c_j,rho write F for the
actual two-row scalar map. For every lambda,x,y>0,

\[
F_{\,1/(\lambda k),\,c,\,1/\rho}
       (\lambda/x,\lambda/y)
=\lambda/F_{k,c,\rho}(x,y).
\tag{1}
\]

To verify this, first exchange the physical rows: the new ratios
are 1/k_j and the row ratio is 1/rho. Substitution in the positive
moment sums and cancellation gives
F_(1/k,c,1/rho)(1/x,1/y)=1/F_(k,c,rho)(x,y).
Then multiplying all states by lambda divides all column ratios
by lambda and multiplies F by lambda, again directly from its
positive numerator and denominator. This proves (1) without any
assumption on a periodic orbit.

The column masses are unchanged, and row masses of a fixed common
total are simply exchanged. The operation is a row-label symmetry
of the free physical two-row class, not a change permitted while
holding an arbitrary labeled kernel and word fixed.

## 2. The strict ordered word is preserved

Let a normalized actual six-word be

    W=(1,b,c,d,e,f),  1<f<b<e<c<d.

Apply (1), rotate by three phases and choose lambda=d. The new
word is

\[
W^\vee=(1,d/e,d/f,d,d/b,d/c).
\tag{2}
\]

Its state order is the SAME strict order: 1<d/c<d/e<d/b<d/f<d.
All cyclic transitions are actual transitions for k_j^vee=1/(d*k_j),
the same c_j and rho^vee=1/rho. Applying (2) twice returns W.
Therefore a free strict ordered physical witness with rho>1 has
one in the same word class with rho^vee<1. A witness with rho<=1
is already in the desired half-space. The boundary rho=1 must
remain included; no claim permits replacing <=1 by <1.

## 3. Strict Hermite feasibility is preserved as well

The [strict positive-pencil theorem](../strict_hermite_stieltjes_realization/PROOF.md)
constructs, from ANY feasible point of the current strict witness
query, an actual positive finite measure at at most seven distinct
reciprocal column poles, with mass one and the prescribed six
distinct Hermite knots. Its augmented matrix B is the actual Gram
matrix of

    1, 1/(s+x_1), ..., 1/(s+x_6).

Since B is a positive-definite 7-by-7 matrix, that measure has at
least seven distinct support values: a Gram matrix of d support
features has rank at most d. The upper bound from the construction
therefore forces EXACTLY seven distinct positive poles, all with
positive grouped masses. This is a support-count statement, not
ordinary rank of the two-row input.

The row exchange and scaling in (1) preserve the number of distinct
positive physical ratios, hence exactly seven distinct reciprocal
poles. The transformed six knots are distinct by (2). For seven
distinct positive poles, the constant-plus-six-Cauchy functions are
linearly independent on the support: clearing their six distinct
negative denominators leaves a numerator of degree at most six,
which cannot vanish at seven distinct positive support points
unless it is zero. Residues at the distinct negative poles then
make every coefficient zero. Thus the transformed mass Gram B
is positive definite. The six-Cauchy positive-pole-weighted Gram
G1 is positive definite by the same degree argument (degree at
most five suffices for six distinct support points).

Consequently the transformed ACTUAL measure supplies new q_i,d_i
with the correct total mass, positive-definite B and G1, and all
six exact phase equations. Positive Cholesky factors exist for
these matrices. Hence it is a feasible point of the SAME strict
ordered witness model, with rho replaced by its reciprocal.

This proves that adding 0<rho<=1 to a future free strict-word
query preserves its witness-existence coverage. It does not make
that strict model complete for singular measures or repeated extrema.

## 4. Certificate and scope distinctions

For fixed NUMERIC words, row exchange generally gives a DIFFERENT
word. One may not discard rho>1 for just one fixed word unless its
mirror is also included. The all-rho fixed-word exclusion proof
uses both word orientations explicitly. Likewise a query with a
fixed labeled physical matrix/marginal pair needs the corresponding
data row exchange rather than an unsupported same-data assertion.

The existing [rational-core certificate lemma](RATIONAL_WITNESS.md)
continues to apply. At rho<1 use its open neighborhood inside that
half-space. At rho=1 keep rho fixed at the rational value one and
approximate the remaining core coordinates; all other strict
conditions remain open. No rational Cholesky or rational physical
kernel is asserted.

No production constraint was added, no search worker was launched
and no new SAT/UNSAT conclusion follows. The
[standalone exact checker](../../../code/2xn/strict_hermite_periodic_search/check_rho_normalization.py)
checks the full physical transformation and noncyclic strict Gram
fixtures; it does not construct a periodic witness.
