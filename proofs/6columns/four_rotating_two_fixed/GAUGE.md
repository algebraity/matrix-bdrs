# Permutation-invariant column gauges preserve the actual input and start

Agent4. Exact algebraic observation recorded **2026-11-16 05:25 UTC**.
No outside theorem or solver is used; complete new Lean binding is pending.
This justifies the partial-rotation search's direction normalization.

For any positive kernel K and positive vector g, set K_g=K diag(g).
The same positive marginals satisfy the exact identity

\[
S_{K_g}(u/g)=S_K(u)/g,
\tag{1}
\]

because K_g(u/g)=Ku and the transposed gradient denominator is
multiplied coordinatewise by g. Now suppose Pg=g. For a rotating
profile q define

\[
q_g=q/g,\quad z=(P^{-1}q)^2/(P^{-2}q),\quad
z_g=(P^{-1}q_g)^2/(P^{-2}q_g)=z/g.
\]

Every phase P^kq transforms to P^kq_g=(P^kq)/g, and (1) preserves
every proposed transition and its positive scalar. The weighted Euler
normalizer is unchanged, since z_g/q_g=z/q coordinatewise.
If the old kernel has a mass-preserving row permutation implementing
P, so does K_g, since diag(g) commutes with P.

This transformation is stronger than just an existence correspondence.
The original-algorithm realization is literally unchanged:

\[
K_g\operatorname{diag}(P^{-1}q_g)
=K\operatorname{diag}(P^{-1}q),\qquad
\frac{P^{-1}q_g}{P^{-2}q_g}
=\frac{P^{-1}q}{P^{-2}q}.
\tag{2}
\]

Thus the actual input M, marginals and auxiliary start are identical.
Their whole original BDRS trajectory is identical. This is a gauge of
the kernel/profile description; it changes no physical algorithm data.

For P cycling the first four coordinates and fixing the last two,
take g0=g1=g2=g3=min_{j<4}q_j, g4=q4 and g5=q5. Then the transformed
profile has q4=q5=1 and min_{j<4}q_j=1 simultaneously. Consequently
the production search's subtraction of the minimum moving exponent,
together with two fixed direction values one, loses no existence
information when the kernel is free. The analogous five-column model
has the same normalization with only one fixed coordinate.

In particular every excluded normalized direction profile or box
remains excluded after an arbitrary common positive scaling of its
four moving q coordinates and arbitrary positive fixed q coordinates:
the inverse gauge would otherwise give an excluded realization.
This enlarges the parameter description, not the set of actual inputs.
The effective moving direction shape has three positive ratios; the
uniform moving scale is redundant. Neither this normalization nor its
exclusion transfer proves all C4 profiles infeasible.

The normalization does not justify restricting the remaining three
ratios to powers of two or any finite exponent range. Those choices
remain finite sampling restrictions in the production guidance. An
unsuccessful pool search, however normalized, is not a universal
existence or convergence result.
