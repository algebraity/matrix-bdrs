# A second fixed five-column rotating profile is excluded by boundary seeds

Recorded **2026-11-16 05:43 UTC**. Exact arithmetic plus the independently
audited [boundary reduction](../partial_rotation_boundary_reduction/PROOF.md)
proves the exclusion below. The specialized Lean binding is pending.
This is separate from the fully formal profile `(14,13,0,10,0)`.

Let P rotate the first four coordinates and fix the fifth, and set

\[
q=(8192,4096,1,512,1),\qquad c=(1/6,1/6,1/6,1/6,1/3).
\tag{1}
\]

For any positive row count and positive probability row marginal,
no positive kernel realizes the four projective BDRS phases generated
by P from (1). The kernel need not have permutation symmetry. The
same fixed profile with two final coordinates equal to one is excluded
at six columns with uniform column marginals, by merging the two fixed
columns. This is a prescribed-profile exclusion, not a general
period-four or five-column convergence theorem.

## 1. Exact target and the literal separator

The next-output phase input is

\[
z=(P^{-1}q)^2/(P^{-2}q)=(2^{24},2^{-9},2^5,2^{14},1).
\]

Put `alpha=sum_j c_j z_j/q_j` and `p_j=c_j z_j/(alpha q_j)`.
The [exact packet](../../../results/5columns/boundary_profile_13_12_0_9/witness.json)
contains an integer vector Y and binds its target dot product to

\[
Y\cdot p=
-\frac{399411359649577583727390292109543823935617249418788536140963211235578017393986743828480}{4433379329}<0.
\tag{2}
\]

The packet SHA256 is
`3daea3f845d7553ba490036675da484d2479b3561161d42d801f2e6699ce1b0c`.
Its literal vector is checked directly, independently of the search.

## 2. Exact boundary coefficient certificate

For a nonzero nonnegative seed s, set
`ell_i(s)=sum_j(512z_j)(P^is)_j`. Every coefficient of each ell_i is
positive. Let

\[
N_j(s)=\sum_{i=0}^3(512z_j)(P^is)_j\prod_{h\ne i}\ell_h(s),
\qquad G(s)=\left(\sum_js_j\right)\sum_jY_jN_j(s).
\tag{3}
\]

The orbit response B satisfies
`B_j=N_j/(4 product_i ell_i)`. Thus G and Y dot B have the same
sign at every nonzero nonnegative seed.

The [independent checker](../../../code/5columns/partial_rotation_boundary_reduction/check.py)
expands the 625 choices in the four integer linear factors directly.
It verifies the exact Euler coefficient identity, then all 126
degree-five coefficients. Of the **125 monomials omitting at least one
variable, 112 have positive coefficients and 13 have coefficient zero**.
The remaining fully supported monomial `(1,1,1,1,1)` has a negative
coefficient. It is deliberately not required by this boundary theorem.
This packet therefore does not assert coefficientwise nonnegativity
of the full polynomial.

Restricting (3) to f=0, or to any moving-zero face, removes the one
fully supported monomial. All remaining terms are nonnegative.
The positive denominator gives `Y dot B>=0` on every such face.

## 3. The affine identity supplies the interior

For an arbitrary positive seed `(a,f)`, put S=sum of the four moving z
coordinates and `b_j=a_j+f/S`. Along
`a_j(t)=b_j-t/S`, `f(t)=t`, all four row denominators are constant.
The response is affine in t. The original positive seed lies strictly
between the f=0 endpoint and the endpoint
`t=S min_j b_j`, at which a moving entry vanishes and the fixed entry
is positive. Hence its response is a convex combination of the two
boundary responses, both having nonnegative Y dot. It follows that

\[
Y\cdot B(s)\ge0\quad\text{for every strictly positive seed }s.
\tag{4}
\]

The [generic analytically audited phase-averaging argument](../partial_rotation_separator_model/PROOF.md)
expresses the required p as a positive probability mixture of these
responses for every positive kernel realizing all four actual phase
equations. Equations (2) and (4) contradict that mixture. No kernel
covariance or initialization reachability assumption is needed.

The [fixed-column merge](../../mx6/fixed_column_four_cycle_reduction/PROOF.md)
proves the six-column application: the two fixed inputs coincide,
so adding their kernel columns preserves every row denominator and
sums their gradients, with reduced marginal 1/3. No proportionality
of those columns is assumed.

## 4. Verification and limits

Search: Z3 5.4.1.0 QF_LRA, five separator variables and 34 assertions,
**2026-11-16 05:36:52.358148–05:36:52.420027 UTC**. The model was
rescaled to an integer vector, retaining its exact negative target.
No solver proof object was stored.

Standalone replay: **05:41:17.228402–05:41:17.231931 UTC**, Python
3.14.8, unbounded integer/Fraction arithmetic, no solver or interval
precision. It checks the literal packet, target, all retained
coefficients and the negative interior coefficient. It also directly
checks the raw quotient affine identity at two positive rational
seeds as a finite convention check; the full algebraic boundary proof
above, rather than these samples, supplies (4).
[Exact metadata](../../../results/5columns/boundary_profile_13_12_0_9/exact_check.json)
pins the data and checker hashes. The boundary theorem has independent
full analytic audits by Agents 2, 3 and 4. Full specialized Lean
formalization remains pending. No external theorem is used.
