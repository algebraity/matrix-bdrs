# Complete physical quadratic contraction: formal route

Agent3, 2026-11-16 UTC. This route is written after the complete eight-section
[before-use proof](PROOF.md) and independent full analytic reviews, before
new specialized Lean sources. Existing frozen clients remain unchanged.

Use the rational constants `g=26/5`, `chi=21/31`, `U=23/25`, `V=23/50`,
`theta=99/100`. Prove the finite functional theorem with positive ratios
and masses, arbitrary positive row ratio, and
`k_i <= (676/25)*k_j` for every two columns. The final original-matrix
hypothesis can be the equivalent cleared inequalities
`K_0i*K_1j <= (676/25)*K_1i*K_0j`; there is no need to add a new maximum
or square-root definition merely to express the contrast condition.

## Finite probabilities and the same physical derivative

Reuse the frozen `BDRS.SharpStochastic.probability_difference_bound` rather
than reprove its sharp positive-mass estimate. At any physical current and
previous state let `W_j=c_j*(1+k_j*y)/(1+k_j*x)^2`, normalize it to `q1`,
and let `q0` be its `k` tilt. Both are positive probabilities and their
cross inequalities have factor `g^2` by direct cancellation of their
positive finite denominators.

Choose a positive attained minimum ratio `k0`. The logistic values at
positive `z` lie between `k0*z/(1+k0*z)` and
`g^2*k0*z/(1+g^2*k0*z)`. Their interval width is at most `chi`; the exact
remainder is `chi*(1-g*k0*z)^2` divided by its positive denominator.
The frozen probability bound therefore gives upper difference `chi^2`.
The finite two-copy covariance identity proves the lower bound zero.
Constant and repeated ratios are included without dividing by variance.

Differentiate the literal same physical log map
`C(t,u)=log(scalarMap k c rho (exp t) (exp u))`.
Its two partial derivatives are exactly `2*(E_q0 P(exp t)-E_q1 P(exp t))`
and `-(E_q0 P(exp u)-E_q1 P(exp u))`. Prove these identities from finite
sum differentiation and the positive numerator/denominator, with no
probability normalization assumption on the original column masses.
The preceding finite bound gives the global independent rectangle
`0<=alpha<=U`, `0<=beta<=V`. This is not an assumption that both
coefficients are the same or use a common intermediate point.

## Quadratic and finite-difference layer

For `E(a,b)=5*a^2-2*a*b+2*b^2`, prove its lower and upper Euclidean
square bounds by the displayed sums of squares. Prove all four rational
corner quadratic forms positive from their positive leading coefficient
and determinant. Bilinear interpolation of the corners has the exact
additional diagonal remainder
`(5*alpha*(U-alpha), 5*beta*(V-beta))`; hence
`E(alpha*a-beta*b,a)<=theta*E(a,b)` throughout the closed rectangle.
This needs only real polynomial identities and nonnegative factors.

Apply the one-variable mean-value theorem separately in the two
coordinates of `C`. If a coordinate difference is zero, choose its
coefficient zero. If its endpoints are reversed, apply the same theorem
to their increasing interval and reverse the resulting identity. The
independent rectangle permits both coefficients regardless of their
different intermediate points. The resulting full pair difference has
exactly the matrix form in the quadratic estimate, on the whole plane.

## Scalar and original completion

Use the already checked positive physical diagonal fixed point. Its log
pair is fixed under the literal log pair map. Induction gives
`E(error_n)<=theta^n*E(error_0)` for every positive scalar history;
`theta^n -> 0` and the lower square bound give convergence of both log
coordinates and then of the positive scalar states.

Finally apply this proved single-history theorem to the deterministic
`originalScalar K r c v` with `originalQ0=1/v`, `originalQ1=1`.
The frozen `original_scalar_spec` and
`original_converges_of_actual_scalar_limit` bind the same original input
and auxiliary start. Under positive equal-total marginals the conclusion
includes a positive row/column scaling limit and both prescribed
marginals. No unresolved universal-convergence premise is left in the
specialized contrast-class theorem.

The finite probability, physical derivative, quadratic, scalar and actual
original layers must all close before complete machine-checked promotion.
Explicit rate statements, if exported, must match the energy bound; no
unrestricted two-row, three-row/column or solver conclusion follows.
