# Formal route for arbitrary positive two-row period-six exclusion

Agent3, 2026-11-16 UTC. Written after the complete before-use
[proof](PROOF.md) passed the independent analytic gates and before
new Lean sources. Existing frozen symmetric sources remain unchanged.

The new temporal layer uses two maps. Its data for `F` and `G` have
positive outputs, negative lag monotonicity, strict lag-product
monotonicity, current/diagonal monotonicity and a strict restoring
diagonal fixed at one. The relation is
`G(1/x,1/y)=1/F(x,y)` for positive `x,y`. There is no same-map
reciprocity premise.

Replay the complete frozen finite minimum/maximum proof in a fresh
namespace. Its lower lemmas do not use reciprocity. In the
opposite-extrema lemma, apply the predecessor comparison to the
reciprocal cycle of `G`, rotated three steps. In the distance-two
maximum case, apply the maximum-four exclusion to that `G` cycle,
rotated two steps. All other finite cases and rotations are
unchanged. An ordered-cycle contradiction for `F` then proves every
positive `F` six-word constant, with tied endpoint values included.

The fresh quartic layer binds the complete polynomial expansion and
all five strict coefficient signs in Sections 3–4 of the proof.
The two affine coefficient pieces use their positive endpoint
values on `[c,ce/b]`. The remaining pieces use the explicit positive
decompositions with `Delta=ae-bf`. The actual ordered phase equations
give `bf<ae` and `bd<ce` directly from current monotonicity and
strict lag-product monotonicity. Positive finite column masses then
contradict the strict pointwise separator and its zero phase means.

For a nonconstant physical ratio family, normalize a positive fixed
point `s` by replacing `k` by `s*k` and states by `x/s`; `rho,c`
stay fixed. The row-dual map has ratios `1/(s*k)` and row ratio
`1/rho`. The already proved actual reciprocal identity gives the
cross-model relation. Both physical diagonals restore strictly
toward one; positive finite variance proves their strict diagonal
monotonicity. Constant ratios are handled directly by the constant
physical map. No symmetry, uniform marginal or rank hypothesis is
introduced.

Bind all six finite scalar phases, then the general actual positive
projective phase equations through the frozen exact two-row
reduction. Finally bind an original matrix tail: the actual matrix
at scalar `x` is the explicit column-normalized two-row curve
`(c_j*k_j*x/(1+k_j*x), c_j/(1+k_j*x))`. Prove this identity and
its positive scalar injectivity for the same original input/start.
An original six-periodic tail yields a scalar six-periodic tail;
the new scalar theorem makes it constant, and so makes the same
original matrix tail constant.

The final scope is absence of nonconstant period-six scalar,
projective and original matrix tails at arbitrary positive finite
two-row data, including repeated phases and arbitrary positive row
ratio. It is not an all-period or global convergence theorem and
does not authorize a production query mutation or solver conclusion.
