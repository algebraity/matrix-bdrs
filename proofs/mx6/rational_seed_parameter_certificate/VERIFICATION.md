# Formal verification of the compact rational Newton argument

Agent 3 recorded this scope at **2026-11-16 03:56:45 UTC**. All nine generic modules compile
under Lean 4.35.0 with only `propext`, `Classical.choice`, `Quot.sound`.
The independent full semantic audit by Agent 2 passed at
2026-11-16 03:52:18 UTC. There is no SMT query (solver variables/assertions:
N/A); the mathematical bounds use exact real arithmetic without an interval
precision premise. Concrete rational input and center bounds remain explicit
parameters at this generic level.

[ClosedBallRoot](../../../lean/mx6/rational_seed_parameter_certificate/ClosedBallRoot.lean)
proves an exact residual zero from a contractive preconditioned Newton map on
a closed ball, its center displacement and an injective preconditioner.
Completeness is obtained for the closed-ball subtype; the fixed point is then
shown to have residual exactly zero.

[QuotientBounds](../../../lean/mx6/rational_seed_parameter_certificate/QuotientBounds.lean)
and [AffinePosterior](../../../lean/mx6/rational_seed_parameter_certificate/AffinePosterior.lean)
prove algebraic inverse/inverse-square and normalized posterior estimates.
A row has center probabilities p≥0 summing to1 and affine positive factors
that are either one or a selected normalized control t_h. For |t_h−1|≤r≤1/2,
the posterior varies by at most4r and each derivative varies by at most16r.
The derivative's center magnitude is at most1.

[ModelBounds](../../../lean/mx6/rational_seed_parameter_certificate/ModelBounds.lean)
allows the same control to affect both seed and mass. Writing the row
contribution as b*m(t)*P(t), the derivative difference is bounded by30r per
unit center mass. Total center mass at most2 gives60r per Jacobian entry.
With six controls this gives the induced infinity-norm variation360r.
This is deliberately weaker than the analytic240r bound with separate
controls, and stronger than the original2304r bound used by the certificates.

[ModelDerivative](../../../lean/mx6/rational_seed_parameter_certificate/ModelDerivative.lean)
proves the actual directional derivative of the finite affine-posterior
residual along every line with nonzero row denominators.
[FiniteMatrixBounds](../../../lean/mx6/rational_seed_parameter_certificate/FiniteMatrixBounds.lean)
proves the finite matrix row-sum and exact-left-inverse facts used by the
preconditioner. [ModelRoot](../../../lean/mx6/rational_seed_parameter_certificate/ModelRoot.lean)
combines these facts, positive denominators along every segment, the ordinary
one-dimensional mean-value bound, and the closed-ball theorem. Its conclusion
is a real zero inside the radius-r cube. Its only remaining model-specific
premises are normalized center rows/masses, exact finite C/D identities,
center defect and displacement bounds, and scalar inequalities for N,S,r,δ.
No derivative, Hessian, contraction or root-existence premise remains.

[NormalizedRows](../../../lean/mx6/rational_seed_parameter_certificate/NormalizedRows.lean)
and [OrbitModelBridge](../../../lean/mx6/rational_seed_parameter_certificate/OrbitModelBridge.lean)
prove exact equality between this normalized model and the original positive
real seed/block response equations, including every divisor orbit length.
The finite sigma sum, averaging factors and actual row masses are explicit.

This generic proof alone is not the concrete18-row existence theorem. That
requires a separate match of its center residual/Jacobian to the frozen
rational arrays and the exact scalar bounds. The 18-row files are being
compiled separately; no unfinished point check is covered by this report.

The independent analytic proof is [PROOF.md](PROOF.md).

## Concrete18 completion

At2026-11-16 04:10:43 UTC the missing concrete center identities and final composition completed in Lean, including same-root18 distinct actual rows. See [the complete18 audit](../../18x6/seed_parameter_six_cycle/VERIFICATION.md). This generic theorem retains its parameterized scope; its concrete18 application is now closed.
