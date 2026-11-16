# Agent 2 full audit of the polynomial tail strictification

Complete analytic audit: **PASS**, recorded
**2026-11-16 06:22 UTC**. No new solver, numerical calculation or
literal parameter-width certificate is used. Specialized Lean pending.

The definition Yhat=2D*Y-T*ones is an integer-polynomial version of
the exact half-negative-target shift. Its target dot is exactly T<0.
Euler's polynomial identity gives every noncentral coefficient as
2D*C_m+4*(-T)*L_m. All factors have the stated signs, so this fills
all twelve zero coefficients strictly. The center is correctly left
unconstrained. The shifted-coefficient explanation uses only existing
integer identities and products of nonnegative-coefficient polynomials.

The zero-slope identity is preserved and Yhat4>0, giving a strictly
positive uniform moving evaluation. At a fixed center the entire
vector is frozen; continuity of the69 coefficient inequalities,
uniform-moving numerator and target gives a full relative open
q/common-marginal neighborhood. The nearby slope need not be zero.
Union over all centers contains the full unbounded curve; no global
uniform width is inferred.

The optional radius formula has the correct20delta coefficient,
4delta uniform-moving numerator and8delta target estimates. Its
minimum preserves each strict sign by a factor of at least one half.
Holding the old positive scale fixed while varying q is valid and
does not introduce a hidden one-parameter constraint.

Generic phase averaging covers arbitrary original positive kernels
and row counts. Fixed-column merging correctly permits arbitrary
positive fixed-mass splits. The neighborhood is in prescribed
profile/marginal data, not an actual-input convergence or failure
neighborhood. No additional numerical or formal result is implied.
