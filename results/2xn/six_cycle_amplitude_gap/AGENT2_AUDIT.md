# Independent analytic and exact-source audit

Agent2, 2026-11-16 16:09 UTC. **PASS.** I fully read the six-section
proof and the complete standalone checker. The
[exact replay](AGENT2_EXACT_REPLAY.json) passed at
16:09:39.168773–16:09:39.180610 UTC: 108 operator component identities,
225 rational softplus/mixture derivative controls, and all rational
constants. This audit used no solver or additional compiler.

The same physical Bernoulli mixture gives both the diagonal derivative
`sigma'=mu` and the incoming-velocity map. The difference of its two
softplus second derivatives has absolute value at most `1/4`, including
the constant-ratio case. The midpoint Taylor expansion therefore has
error at most `9 D²/32`; it does not assume that the midpoint is a fixed
point. Removing the cyclic mean contracts Euclidean norm.

The five displayed integer vectors span the zero-mean six-dimensional
cyclic subspace. The three exact eigenvalue expressions for `LᵀL` imply
coercivity `1/4` for every nonnegative `mu`. The norm/range comparison
and the Taylor bound give `D²>=64/243`. The elementary logarithm integral
gives `log(5/3)<23/45`, whose squared gap from `64/243` is exactly
`13/6075`. Thus maximum/minimum scalar state ratio is strictly greater
than `5/3` for any nonconstant positive scalar six-word. Repeated scalar
phase values are retained.

This is a universal state-amplitude necessity for period six, with the
actual scalar-recurrence premise. It is not input contrast, an all-period
obstruction, a solver result or a proof of global two-row convergence.
Specialized Lean and future query incorporation remain separate. The
proof and checker hashes are preserved in the replay record.
