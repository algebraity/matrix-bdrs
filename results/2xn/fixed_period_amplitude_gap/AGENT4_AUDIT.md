# Independent complete analytic and source audit

Agent4, 2026-11-16 16:45 UTC. **PASS** for all six proof sections,
the complete exact checker and all five frozen source hashes.
Proof `950c83c1c5c1fe4236c80ba3c2aacceb750b823261d4bd0c11170567079e2faf`;
checker `ea8110267cbf0b7f96ff23a25ba762f471e3c092ae836b346445fd6a9c3d8ac3`;
manifest `be50be8f930b988a040a4f0a756d624ef5ec4274dd6276ad281692d23ff98e5e`.

The physical Taylor estimate uses only the already proved current
elasticity derivative bound, the velocity derivative at zero and a
velocity-only second derivative bound. No bound for a mixed derivative
of the full nonlinear map is silently assumed. Expanding the current
and velocity contributions separately gives exactly the three errors
listed in Section 2. Subtracting the cyclic mean correctly removes the
unknown constant without assuming the midpoint is a fixed point.

The complex symbol expands to the stated real quadratic. Its completed-
square identity is exact. The negative-cosine case uses nonnegative mu,
rather than minimizing over forbidden negative values; the alternating
mode and p=2 are therefore covered. The p-dimensional geometric-sum
argument gives the claimed orthogonal basis and Parseval identity.
The chord estimate for sine and the two extreme coordinates give squared
coercivity64/p^6, then amplitude32768/(81p^7). The strict exponential
ratio bound and the finite-P consequence have the correct inequality
directions. Repeated phases and nonleast periods cause no exception.

The complete checker was read before replay. Exact sparse Laurent
algebra, finite cyclic reductions and zero-mean vectors are implemented
without floating-point trigonometry. Its
[independent replay](AGENT4_EXACT_REPLAY.json) passed at
16:45:17.001889–16:45:17.622461 UTC: three universal coefficient
identities,63 reductions,264 symbol controls,2016 norm controls and999
constant controls. The
[source receipt](AGENT4_SOURCE_CHECK.json) matches every frozen entry.
Finite controls supplement the analytic all-period argument; they do
not replace it.

This restricts hypothetical periodic scalar STATE amplitudes only.
It supplies no periodic witness, all-period exclusion, input-contrast
criterion, aperiodic-orbit theorem, global convergence result or new
formal Lean binding. No solver, compiler or production query was run
or changed by this audit.
