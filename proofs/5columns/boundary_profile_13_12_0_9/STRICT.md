# Strict boundary coefficients for the second excluded profile

Agent 2. Exact construction/check recorded **2026-11-16 05:47 UTC**.
The original witness and checker remain frozen. No new solver query
or matrix search is used. Agent 4's complete independent proof audit,
checker replay at **05:49:12.588603--05:49:12.595682 UTC**, and separate
625-term expansion at **05:50:20.474285--05:50:20.497933 UTC** passed.
Agent 3 audit and specialized Lean coverage remain pending.

Use q,c,p and the integer vector y of [the original proof](PROOF.md).
Its target dot is strictly negative. Set
\[
 \varepsilon=-\frac{y\cdot p}{2}
 =\frac{199705679824788791863695146054771911967808624709394268070481605617789008696993371914240}{4433379329}>0,
\]
\[
 Y=4433379329\,(y+\varepsilon\mathbf1).
\tag{1}
\]
This Y is the primitive integer vector stored in
[strict_witness.json](../../../results/5columns/boundary_profile_13_12_0_9/strict_witness.json),
SHA-256 `ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6`.
Its target is the exact negative integer
\[
 Y\cdot p=
 -199705679824788791863695146054771911967808624709394268070481605617789008696993371914240.
\tag{2}
\]

Write ell_i for the original integer-scaled denominator linear
forms, L=product_i ell_i, N_j=4LB_j and H=sum_j s_j. The exact
Euler identity sum_j N_j=4L gives
\[
 H\sum_jY_jN_j
 =4433379329\left(H\sum_jy_jN_j+4\varepsilon HL\right).
\tag{3}
\]
Every coefficient of HL is positive. Therefore the original125
nonnegative boundary coefficients become **125 strictly positive
boundary coefficients**. The unique fully supported monomial still
has a negative coefficient. Neither the construction nor its
conclusion asserts whole-polynomial coefficientwise positivity.

At any nonzero boundary seed, a positive seed coordinate supplies a
positive pure fifth-power term in (3), so the separator dot is
strictly positive there. Every positive-seed response is a convex
combination of two such boundary responses by the audited affine
identity. Thus its separator dot is positive as well, contradicting
the negative target of any required actual row mixture.

The [independent strict checker](../../../code/5columns/partial_rotation_boundary_reduction/check_strict.py)
convolves the four positive linear forms and five feature numerators
without importing a search generator or the original625-choice
checker. It verifies all126 coefficients, the exact Euler identity,
the additive relation(3), primitive integer normalization and target.
All125 retained coefficients are positive and the one interior
coefficient remains negative. The fiber slope is strictly negative
and unchanged before positive scaling, providing an additional
one-face strictness check.

The exact replay passed **2026-11-16 05:47:14.993055--05:47:14.999887 UTC**,
Python3.14.8 with unbounded integer/Fraction arithmetic, no solver,
variables/assertions0/0 and no interval approximation. The
[check metadata](../../../results/5columns/boundary_profile_13_12_0_9/strict_exact_check.json)
pins every artifact.

The [generic robustness corollary](../partial_rotation_boundary_reduction/ROBUSTNESS.md)
now gives a relative open neighborhood of the normalized q and
invariant-c center excluded by the same Y for every positive kernel
and row count. Strict finite boundary coefficients and target sign
persist continuously. No explicit radius is asserted by this point
packet; any quantitative box requires its own exact bounds. The
six-column fixed-pair application follows by the same analytic merge.
This is a prescribed-profile exclusion, not universal C4 convergence
or actual-matrix convergence openness.
