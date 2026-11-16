# A five-feature polynomial model for the four-moving/one-fixed branch

Agent 2. Full analytic model audit recorded **2026-11-16 04:57 UTC**.
Agent 1 requested the symmetry reduction for exact separator queries.
It uses positive algebra and finite averaging. No separator or positive
matrix is asserted merely by constructing this model. Agent 4's full
independent audit passed at **05:03 UTC**. The specialized Lean
interface remains pending.

Let P right-rotate coordinates 0,1,2,3 and fix coordinate4. Fix positive
Q with Q4=1 and full P-period four, and column marginal
\(c=(1/6,1/6,1/6,1/6,1/3)\). Use the next-output convention
\[
z=(P^{-1}Q)^2/(P^{-2}Q),\quad
\alpha=\sum_jc_jz_j/Q_j,\quad p_j=c_jz_j/(\alpha Q_j).
\tag{1}
\]
Then p is a positive probability vector. The value alpha is the
weighted sum in (1); it is neither an unweighted division by five nor
a normalization by the time period four.

## 1. Symmetrizing rows loses no existence information

Suppose an arbitrary positive kernel K, with positive probability row
mass r, realizes all four phase transitions with these rotating inputs
and outputs. Euler's identity forces the same alpha at every phase,
because c is P-invariant. Its gradient therefore satisfies
\[
D_K(P^kz)=P^kD_K(z),\qquad
D_K(z)_j=c_j/(\alpha Q_j).
\tag{2}
\]
These are equations at the four specified inputs; global covariance of
the old kernel is not assumed.

Replace each old row s=K_i by the four rows P^a s, a=0,1,2,3, each
of mass r_i/4. All rows and masses are positive. At the base input z,
the new gradient is
\[
\begin{aligned}
D_{\rm sym}(z)
&=\frac14\sum_{a=0}^3P^aD_K(P^{-a}z)\\
&=\frac14\sum_{a=0}^3P^aP^{-a}D_K(z)=D_K(z).
\end{aligned}
\tag{3}
\]
The first equality follows from
\((P^a s)\cdot z=s\cdot P^{-a}z\). The new row collection and its
masses are globally P-covariant, so (3) propagates to every phase.
Hence every arbitrary kernel realizing the full orbit has a positive
row-orbit realization, possibly with more rows. Conversely, a row-orbit
realization is itself a positive kernel. The existence questions are
equivalent when the row count is unrestricted.

A seed of proper period one or two is allowed: four rotations then
repeat each actual orbit row equally often, giving the same unit-mass
response as its shorter orbit. No full-period seed condition is imposed.

## 2. Five probability features clear four positive denominators

For a positive five-entry row seed s define
\[
L_a(s)=\sum_jz_j(P^as)_j>0,\qquad
B_j(s)=\frac14\sum_{a=0}^3\frac{z_j(P^as)_j}{L_a(s)}.
\tag{4}
\]
Each B(s) is a positive probability vector. Equation (3), multiplied
coordinatewise by z, shows that an actual orbit necessarily gives
\[
p=\sum_i r_i B(K_i).
\tag{5}
\]
Conversely a finite positive mixture in (5) gives a globally covariant
kernel by adjoining the four rotations of each seed, with masses r_i/4.
Its gradient is p/z, so S_K(z)=alpha Q and covariance gives the full
four-phase orbit. The usual original-input realization then supplies a
valid positive original auxiliary start. Thus (5) is an exact existence
model over all finite positive row mixtures, rather than a relaxation
caused by an assumed covariance premise.

Set
\[
L(s)=\prod_{a=0}^3L_a(s),\qquad
N_j(s)=\sum_{a=0}^3z_j(P^as)_j\prod_{b\ne a}L_b(s).
\tag{6}
\]
Then B_j=N_j/(4L), and
\[
\sum_jN_j=4L.
\tag{7}
\]
Every N_j is a homogeneous quartic in five positive seed variables,
with nonnegative rational coefficients for rational z. There are exactly
\(\binom{8}{4}=70\) quartic monomials. Each L_a has all five coefficients
positive, so L contains every quartic monomial with a positive coefficient.
By (7), every monomial's five-component coefficient row in N has positive
sum. Individual components can be zero: the fixed-seed monomial s4^4
has no moving-coordinate contribution, and monomials without s4 have no
fixed-coordinate contribution. A coefficient generator must allow these
zeros and may normalize each row by its positive sum.

## 3. Exact strong and weak separator certificates

For y in R^5 write P_y=\(\sum_jy_jN_j\). If every monomial coefficient
of P_y is nonnegative, then y dot B(s)≥0 for every positive seed.
Consequently (5) is impossible whenever y dot p<0. This is the strong
certificate tested by a rational constraint such as y dot p≤−1.

There is a useful weak version. Require every polynomial coefficient
to be nonnegative and their sum to be positive, normalized for example
to at least one. A nonzero polynomial with nonnegative coefficients
is strictly positive at every strictly positive seed. Thus y dot B(s)>0,
and (5) is impossible already when y dot p≤0. Merely requiring y≠0
does not suffice: a nonzero feature vector could represent the zero
polynomial. The polynomial itself must have a positive coefficient.

Multiplying every feature by \((\sum_js_j)^d>0\) before checking its
coefficients preserves both implications and enlarges the certificate
family. Failure to find one at any fixed multiplier degree is not a
positive-matrix existence proof. A timeout is an undecided query.

An equivalent four-free-variable version of the weak model uses
\[
\sum_jy_j\big(N_j-4p_jL\big)
=4L\,y\cdot(B-p).
\tag{8}
\]
Require this polynomial's coefficients to be nonnegative and nonzero.
Adding a constant to all y_j leaves (8) unchanged by (7), so one may
fix y4=0. Conversely, replacing y by y−(y dot p)1 converts (8) to
a five-feature separator with target dot exactly zero. Starting from
any valid weak five-feature certificate with target dot≤0, subtracting
that constant adds a nonnegative multiple of 4L and preserves the
nonnegative/nonzero coefficient property. Hence these weak formulations
are equivalent.

In the centered formulation (8), individual feature coefficients and
their row sums can have either sign. If normalizing its coefficient
constraints, use a positive bound such as the sum of absolute values;
the positive row-sum normalization of Section2 applies to the original
five nonnegative features rather than these centered ones.

## 4. Relation to the existing 17-feature model

The [general row-polynomial model](../../general/orbit_polynomial_separator/PROOF.md)
retains four posterior coordinates at each of four phases plus one
normalizing feature, giving 17 features. Its positive denominator product
also has degree four in five seed variables and 70 monomials. Its target
at phase k is
\[
h^k_j=\frac{c_jz^k_j/Q^{k+1}_j}
{\sum_lc_lz^k_l/Q^{k+1}_l}.
\]
The actual implementation constructs precisely these targets. The
five-feature model above averages each row over its column rotations
and needs only the single-phase target p. Its exclusion still covers
arbitrary initial kernels by Section1. Either model's exact coefficient
certificate is independently checkable; neither converts solver UNSAT
for its coefficient constraints into feasibility of an actual orbit.

By [fixed-coordinate merging](../../mx6/fixed_column_four_cycle_reduction/PROOF.md),
exclusion for these five-column profiles also excludes the corresponding
six-column uniform-c orbit with two fixed directions. This reduction is
specific to the full prescribed four-phase pattern, not arbitrary
six-column trajectories.

## 5. A small exact batch passing the current necessary filters

Use moving base-two exponents from the following table and append fixed
exponent zero:

| Profile | Moving exponents |
| --- | --- |
| 0 | (14,13,0,9) |
| 1 | (14,13,0,8) |
| 2 | (14,13,0,10) |
| 3 | (14,12,0,9) |
| 4 | (15,13,0,9) |
| 5 | (13,12,0,9) |
| 6 | (15,14,0,9) |

An unbounded Fraction/integer calculation passed during
**2026-11-16 04:53:01.280603–04:53:01.283968 UTC**. Every profile has full
P-period four. At every distinct phase pair, its inferred output-log and
input-log supports are strictly negative, optimized concavity ratio is
strictly greater than one, and each output-log difference lies strictly
between the minimum and maximum input-log differences. Rotation covers
all ordered pairs; the resulting common potential value zero is consistent
with every mixed support and multiplicative cycle.

The exact margins are in [profiles.json](../../../results/5columns/partial_rotation_separator_model/profiles.json).
These profiles pass necessary finite filters only. Their actual positive
row-mixture feasibility remains open until a separately certified result.
The scratch inputs use the existing general tool's current-state phase
convention, with four rows of exponents Q,PQ,P²Q,P³Q and the same c.
The next-output convention in (1) is the identical cyclic orbit with its
phase labels shifted by one.

Subsequently, profile2, (14,13,0,10,0), received an
[exact weak polynomial exclusion](../partial_rotation_polynomial_separator/PROOF.md).
It is therefore an example where all the stated finite filters pass
but the positive-row polynomial representation is impossible.
