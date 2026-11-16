# Formal route for the all-column physical conditional-moment sign

Agent3, 2026-11-16 UTC. Written after the complete before-use
[direct determinant proof](DETERMINANT_DERIVATIVE.md), the
[all-class proof](ALL_CLASS_MONOTONICITY.md), and their independent full
analytic gates. All older frozen sources and runtime inputs remain
unchanged. This is a route for actual conditional-moment structure toward
the unrestricted convergence question; no period-by-period series is
planned.

## Universal polynomial layer

Define the two adjacent two-by-two minors and the three-by-three Hankel
determinant as explicit real polynomials in moments. Prove the three
displayed minor identities, both moment substitutions, both product
derivative substitutions, and the quotient-numerator identity by `ring`.
The coefficient `p` can be an arbitrary real parameter in this algebraic
layer. No finite sample is used to establish a universal identity.

## Positive finite Gram layer

For arbitrary finite weights `w_j>0` and real ratios `k_j`, the matrix
`G_rs=sum_j w_j*k_j^(r+s)` is the weighted Gram matrix of `1,k,k^2`.
Prove its positive semidefiniteness and hence determinant nonnegativity.
With three distinct physical ratio values, prove positive definiteness:
a quadratic vanishing at all supports vanishes at three distinct
values, forcing every coefficient zero by elementary factor cancellation.
The analogous two-coordinate argument makes the first minor strictly
positive at two distinct values. Repeated ratio values require no
grouping in these statements; the witnesses count distinct values.

Use the inspected finite `Matrix.PosSemidef`/`Matrix.PosDef` determinant
APIs and exact Gram identities, rather than postulating a spectral
monotonicity theorem. The determinant polynomials are linked to those
matrix determinants explicitly. The one-support zero denominator is
never divided by; the derivative theorem carries the positive-minor guard.

## Differentiation of the same finite power weights

For positive `a_j,k_j,t` and integer `p>=1`, define

`m_j(t)=sum_i a_i*k_i^j/(1+k_i*t)^p`.

Differentiate the finite sums directly and bind the same higher-denominator
moments `n_j` to `m_j=n_j+t*n_(j+1)` and
`m_j'=-p*n_(j+1)`. The successor exponent interface is equivalent to
`p>=1` and includes `p=1,2` exactly. Compose these derivatives with the
universal polynomial layer and positive-minor quotient rule to prove

`L_p'(t)=-p*(sum_i a_i*k_i/(1+k_i*t)^(p-1))*H/D0^2`.

All factors except the displayed sign are nonnegative; with three
distinct ratios they are strictly positive. This supplies weak
monotonicity at two or more distinct values and strict monotonicity at
three or more, without requiring distinct indices to be all supports.

## Actual physical products and the lag sign

At actual current `x` and lag `y`, use exactly
`w_i=c_i/((1+k_i*x)^2*(1+k_i*y))`.
The same two actual reciprocal products are those already connected to
the literal physical output defect in the frozen `OutputScalarGap`
interface. Prove the factorization through the finite moments of `w`,
rather than introducing an independently selected reference map.

One short algebraic route avoids ordered pair enumeration. With exactly
the weights `w_i` displayed above, the lag ordinary sum `sum_i c_i/(1+k_i*y)`
is `m0+2x*m1+x^2*m2`; the extrapolated sum
`sum_i c_i*(1+k_i*y)/(1+k_i*x)^2` is `m0+2y*m1+y^2*m2`; and the
current normalizer `sum_i c_i/(1+k_i*x)` is
`m0+(x+y)*m1+x*y*m2`. Shifting all moment indices gives the same three
identities for masses `c*k`.
Their two-by-two determinant identity gives
`kappa1-1=(x-y)^2*D0/W1^2` and
`kappa0-1=(x-y)^2*D1/W0^2` exactly. Hence

`kappa1-kappa0=(x-y)^2*D0/W0^2 * ((W0/W1)^2-D1/D0)`.

For fixed current `x`, the direct `p=1` derivative proves that this
reduced sign strictly increases in the positive lag when at least
three distinct physical ratios occur. The actual log defect has the
same sign away from `x=y`; at `x=y` both actual products equal one.
The forced square and all zero-denominator/support guards remain explicit.

The `p=2` current specialization can also export its exact derivative.
Combining it with the ordinary ratio derivative leaves a difference of
positive quantities. No current-direction sign is asserted.

## Completion boundary

The target includes the generic power-weight derivative, positive finite
moment hypotheses, and the SAME physical conditional-product/sign client.
An algebra-only or assumed-Hankel-positivity theorem is not the complete
physical target. Full source/hash review and independent rebuild must
follow the complete chain. This still supplies no inter-current work
budget, velocity or forcing decay, aperiodic classification, new period
exclusion, unrestricted convergence theorem, solver verdict or production
query change.
