# Finite-phase row responses reduce to seeds with small support

Agent 2. Full analytic proof recorded **2026-11-16 05:51 UTC**.
No solver, numerical search or external theorem is used. This is a
separation reduction for prescribed positive phase data. It does not
construct a strictly positive sparse-row BDRS counterexample.
Agent 4's complete independent analytic audit has passed; audit
status recorded **2026-11-16 05:52 UTC**. Agent 3 audit and specialized Lean
formalization remain pending.

Let p,n>=1 and let z^0,...,z^(p-1) be strictly positive n-entry
vectors. Define the p-by-n denominator matrix Z by Z_kj=z^k_j,
and let r=rank Z. Thus 1<=r<=min(p,n). For a nonzero nonnegative
row seed s put
\[
 L_k(s)=\sum_jz^k_js_j>0,\qquad
 A_{k,j}(s)=\frac{z^k_js_j}{L_k(s)}.
\tag{1}
\]
The concatenated response A(s) has one probability vector for each
phase k. Every row denominator is positive even when some seed
entries are zero.

## 1. Responses are affine on denominator fibers

If L(s^+)=L(s^-)=L(s) and
s=theta s^++(1-theta)s^-, then, componentwise,
\[
 A_{k,j}(s)=
 \theta A_{k,j}(s^+)+(1-\theta)A_{k,j}(s^-).
\tag{2}
\]
Indeed all three denominators are the same positive number and the
numerator in (1) is linear in s.

The same conclusion holds for any fixed affine combination of these
response coordinates, and more generally for coordinates whose
numerators are fixed linear functions of s with one of the L_k as
denominator. In particular it applies to averaging permuted row
seeds in a covariant p-phase model: the seed permutation changes a
numerator's indices and leaves it linear.

## 2. A seed with too many nonzero entries splits into smaller seeds

Let S be the support of a nonzero nonnegative seed s and suppose
|S|>r. The columns of Z indexed by S are linearly dependent. Thus
there is a nonzero vector h supported on S with
\[
 Zh=0.
\tag{3}
\]
It has at least one positive and at least one negative entry. If
all h entries were nonnegative, positivity of every coefficient in
a row of Z would give L_k(h)>0, contradicting (3). The all-nonpositive
case is the same argument applied to -h.

Since s_j>0 on S, the finite numbers
\[
 t_+=\min_{h_j<0}\frac{s_j}{-h_j}>0,\qquad
 t_-=\min_{h_j>0}\frac{s_j}{h_j}>0
\tag{4}
\]
exist. Define
\[
 s^+=s+t_+h,\qquad s^-=s-t_-h.
\tag{5}
\]
Both are nonnegative, supported inside S, and each has strictly
smaller support than s, because its minimum in (4) is attained.
Both remain nonzero: their positive denominator vectors are
L(s^+)=L(s^-)=L(s), by (3). Moreover
\[
 s=\frac{t_-}{t_++t_-}s^+
   +\frac{t_+}{t_++t_-}s^-.
\tag{6}
\]
The two coefficients are strictly positive and sum to one. Equation
(2) therefore gives the same exact convex decomposition of A(s).
Each split chooses this single pair of weights once for the whole
response vector; different phases do not receive different weights.

Induction on |S| now proves:

**Every nonzero nonnegative seed response is a finite convex
combination of responses of nonzero nonnegative seeds with support
size at most r.** All combination weights are strictly positive.
One explicit recursive construction uses at most 2^(n-r) leaves.

If Z and the starting seed are rational, h may be chosen rational
by ordinary elimination in a homogeneous rational linear system.
Then (4)--(6), the resulting seeds and all weights are rational.
This rationality observation is optional; the main theorem holds
over the reals.

## 3. Closed response hulls and the strict-positivity caveat

Let A_pos be responses of strictly positive seeds and A_sparse those
of nonzero nonnegative seeds with support<=r. Section2 gives
A_pos subset conv(A_sparse). Conversely each sparse seed response
is a limit of A(s+epsilon*ones) as epsilon decreases to zero, because
all denominators in (1) remain positive. Consequently
\[
 \overline{\operatorname{conv}(A_{\rm pos})}
 =\overline{\operatorname{conv}(A_{\rm sparse})}.
\tag{7}
\]
The closures matter. A boundary mixture need not have a finite
strictly positive-seed realization.

If a linear functional is nonnegative on A_sparse, the exact convex
decomposition makes it nonnegative on all positive responses. Thus
a strictly negative target excludes every positive-row mixture.
Weak target zero requires an additional strictness argument; none
is implied merely by sparse-support reduction.

This operation can increase the number of rows and can introduce
zero kernel entries. It does not preserve the class of strictly
positive actual matrices and proves no smaller positive row-count
counterexample.

## 4. Actual phase equations give the required common mixture

For a positive kernel K with positive row masses r_i, write R=sum r_i.
At phase k suppose
\[
 S_K(z^k)=\lambda_k q^{k+1},\qquad \lambda_k>0,
\]
with positive column marginal c and positive output representative.
Define
\[
 \alpha_k=\sum_jc_jz^k_j/q^{k+1}_j>0,\qquad
 h^k_j=\frac{c_jz^k_j}{\alpha_kq^{k+1}_j}.
\tag{8}
\]
The actual gradient D_k=K^T(r/(Kz^k)) satisfies
D_kj=c_j/(lambda_k qnext_j). Euler's finite identity gives
sum_j z^k_j D_kj=R and hence lambda_k=alpha_k/R. Therefore
\[
 h^k_j=\sum_i\frac{r_i}{R}\,
       \frac{K_{ij}z^k_j}{\sum_lK_{il}z^k_l}
       =\sum_i\frac{r_i}{R}A_{k,j}(K_i).
\tag{9}
\]
The same positive weights r_i/R work at every phase. No covariance,
row-total normalization or reachability premise is needed. This
argument applies to arbitrary prescribed positive inputs, so it
also applies to the extrapolated inputs of a proposed projective
periodic BDRS orbit.

## 5. A polynomial separator may omit high-support monomials

Include a constant coordinate if the model uses a normalization
feature. For coefficients y0 and y_kj set
\[
 \Phi_y(s)=y_0+\sum_{k,j}y_{k,j}A_{k,j}(s).
\]
Put D(s)=product_k L_k(s)>0 and H_d(s)=(sum_j s_j)^d>0.
Its denominator-cleared polynomial is
\[
 G_y(s)=H_d(s)\left[
 y_0D(s)+\sum_{k,j}y_{k,j}z^k_js_j
                         \prod_{\ell\ne k}L_\ell(s)\right].
\tag{10}
\]
It is homogeneous of degree p+d. On any seed with support<=r,
every seed monomial with more than r different variables vanishes.
Thus it is sufficient that **all coefficients of monomials using
at most r variables are nonnegative**. The other coefficients may
have either sign. These conditions make G_y, hence Phi_y,
nonnegative on all sparse seeds. Equations(2)--(6) make Phi_y
nonnegative on all strictly positive seeds as well.

It follows from (9) that the exact strict-target condition
\[
 y_0+\sum_{k,j}y_{k,j}h^k_j<0
\tag{11}
\]
excludes all positive actual phase realizations. Positive rescaling
of each retained coefficient constraint and duplicate removal are
valid as usual. Each returned certificate still needs every
retained coefficient and its target checked exactly.

Since r<=p always, the weaker but universal rule **retain only
monomials using at most p seed variables** needs no separate rank
calculation. A sharper r requires its own proved rank bound.
At perturbed parameters that rank bound must still hold: rank can
increase near a rank-deficient center. A sharper point-rank cut
therefore gives no automatic full-neighborhood conclusion, even if
all its retained signs are strict. The universal support<=p rule
has no such rank-continuity premise.

The covariant orbit-averaged response has linear numerators and the
same denominator-fiber property, so the identical support argument
applies to it. The existing five-column C4 boundary theorem is its
rank<=4 case; that proof gives an explicit kernel direction and
two endpoint faces without a linear-system calculation.

## 6. Structural interpretation and limits

| Prescribed phases p | Columns n | Universally sufficient seed support |
| --- | ---: | ---: |
| 4 | 5 | at most4 |
| 4 | 6 | at most4 |
| 5 | 6 | at most5 |
| 6 | 6 | at most6; no generic reduction |

When there are more columns than independent phase denominators,
the response hull is generated by sparse boundary seeds. A generic
full six-column/six-phase rotation can have denominator rank six
and therefore lacks this automatic fiber direction. This is a
difference in available separator structure, not a proof that six
columns or six phases are minimal for failure.

No solver run or numerical example is part of this theorem. Full
specialized Lean coverage of the support reduction is pending.
