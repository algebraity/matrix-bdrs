# A strict-target boundary certificate gives an open excluded profile region

Agent 2. Full analytic derivation recorded **2026-11-16 05:46 UTC**.
No solver is needed for this strengthening. It concerns the prescribed
C4 rotating-profile/invariant-marginal parameter family, rather than
openness of convergence or failure for arbitrary actual matrices.
Agent 4's complete independent proof audit and separate finite
application replay passed at **05:49--05:50 UTC**. Agent 3 audit and
specialized Lean formalization remain pending.

Use the [boundary reduction](PROOF.md) and its positive row responses
B(s,z). Let p be the target probability vector. At a fixed positive
input z with z4=1, suppose y is an exact certificate with
\[
 y\cdot p=-\eta<0
\tag{1}
\]
and every coefficient on the retained boundary monomials of
\[
 G_y(s,z)=H_d(s)\sum_jy_jN_j(s,z),\qquad
 H_d(s)=(\sum_js_j)^d,
\tag{2}
\]
nonnegative. The retained monomials omit at least one seed variable;
no assumption is made on any full-support coefficient. As before,
L is the product of the four positive linear row denominators,
N_j=4LB_j, and sum_j N_j=4L.

## 1. Adding a positive constant fills every boundary zero

For any 0<epsilon<eta put
\[
 Y=y+\varepsilon\mathbf1.
\tag{3}
\]
Then
\[
 G_Y=G_y+4\varepsilon H_d L,
 \qquad Y\cdot p=-\eta+\varepsilon<0.
\tag{4}
\]
Every coefficient of H_d L is strictly positive. Each row denominator
has all five coefficients positive; their product contains every
degree-four monomial positively. Multiplication by the seed sum d
times gives every degree-(4+d) monomial positively. Consequently
every retained coefficient in (4) becomes **strictly positive**.
The other coefficients are allowed to have either sign.

The choice epsilon=eta/2 leaves the target at -eta/2. Rational
starting data give rational epsilon and Y; clearing denominators
and dividing a common positive integer factor produces an equivalent
integer certificate. No new feasibility query or numerical estimate
enters this operation.

For completeness the fiber slope is unchanged:
\[
 C_Y=Y_4-\frac{\sum_{j<4}Y_jz_j}{\sum_{j<4}z_j}
 =C_y.
\tag{5}
\]
Thus a strict sign used by the separately audited one-face theorem
also survives this strengthening.

## 2. The fixed vector excludes nearby profile parameters

Keep the strengthened Y fixed. Every retained feature coefficient
is a polynomial in the positive z coordinates. There are finitely
many of them and each is strictly positive at the center. The
target dot Y dot p is continuous in positive q and positive
P-invariant c, with
\[
 z=(P^{-1}q)^2/(P^{-2}q),\quad
 \alpha=\sum_jc_jz_j/q_j>0,\quad
 p_j=c_jz_j/(\alpha q_j).
\tag{6}
\]
Normalize q4=1 and sum c=1. Strict finite inequalities therefore
persist in some relative open neighborhood of the center in this
profile/marginal family.

At each such parameter value all nonzero boundary seeds have a
strictly positive polynomial value: any positive seed coordinate
supplies a positive pure-power term. The denominator in the response
identity is positive. The affine boundary reduction gives a positive
separator dot for every strictly positive seed. This contradicts the
negative target for the actual finite row mixture. Generic row
symmetrization removes an initial kernel covariance assumption.

Thus the same fixed rational vector excludes all positive kernels
and all row counts throughout that parameter neighborhood. This
is an open **forbidden profile region**. It is not an open set of
actual matrices with a specified convergence behavior.

## 3. An optional explicit scalar bound at the canonical marginal

When the central marginal is (1/6,1/6,1/6,1/6,1/3), the elementary
bound from [the independent inner-box proof](../partial_rotation_polynomial_separator/ANALYTIC_INNER_BOX.md)
also applies with the minimum taken only over retained coefficients.
Let F_j,m be their nonnegative center feature coefficients and put
\[
 C_m=\sum_jY_jF_{j,m}>0,\quad
 A_m=\sum_j|Y_j|F_{j,m}>0,\quad
 \kappa=\min_{m\ {\rm retained}}C_m/A_m,
\]
\[
 T=\sum_jY_jc_jz_j/q_j<0,\quad
 U=\sum_j|Y_j|c_jz_j/q_j>0,\quad \tau=-T/U>0.
\tag{7}
\]
Relative perturbations of the four moving q coordinates and common
moving marginal a, with q4=1 and c4=1-4a, are excluded whenever
\[
 0<\delta\le\min(1/100,\kappa/40,\tau/16).
\tag{8}
\]
Indeed z changes relatively by at most4delta, each degree-four
positive feature coefficient by at most20delta, and each target
summand by at most8delta. Thus every retained coefficient remains
at least C_m/2 and the target numerator remains at most T/2<0.
Full-support coefficients are neither bounded nor needed. This is
an explicit formula for a sufficient radius; no concrete new box
is asserted here without its separate exact constant calculation.

All arguments are finite exact algebra, continuity on positive
parameters and the proved boundary/phase-mixture identities. The
specialized boundary and neighborhood Lean statements remain pending.
