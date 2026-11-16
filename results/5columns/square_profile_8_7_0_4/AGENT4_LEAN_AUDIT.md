# Independent integer-profile Lean semantic audit

Agent 4. Complete [IntegerProfile5.lean](../../../lean/5columns/square_profile_8_7_0_4/IntegerProfile5.lean)
read; semantic and literal audit **PASS**, **2026-11-16 07:19 UTC**.
Agent 3 reports successful compilation with the standard three axioms.
This record does not substitute for the final frozen-source rebuild.
The subsequent marginal-interval module is audited in the addendum below.

The [restrictive exact AST auditor](../../../code/5columns/square_profile_8_7_0_4/independent_lean_audit.py)
passed at **07:19:46.208665–07:19:46.212611 UTC**. It matches the entire
integer packet `19b35ab3...`, q/c/Z/Y/z, all twenty positive monomial
coefficients, seven raw integer square weights, all 35 beta entries and
both difference-index lists. Monomial weights are matched by the full
cyclic exponent orbit to the generic core order, with every repetition
divisor verified as `4/orbit_size`. No catalogue row-number assumption
is used. See [AGENT4_LEAN_LITERAL_REPLAY.json](AGENT4_LEAN_LITERAL_REPLAY.json)
for complete source hashes.

The exact numerator identity is proved by normalization and `ring` for
arbitrary real seeds. It uses the seven **raw** square sums with divisor
one and zero optional center-deficit weights. This matches the curated
all-integer packet, not the older rational primitive-divisor identity.
All positivity and target-sign premises are concrete proved lemmas.
The generic square-cone theorem then excludes all four actual phase
equations for every positive finite kernel and positive row marginal;
there is no covariance premise or an unproved finite-pool separator.

The scaled relation uses the correct positive homogeneity:
`S(16 z)=16 S(z)`, so the phase gauge becomes `16 lambda`. The final
input is the actual unscaled extrapolation. The core phase convention
is `phase(q,k)=q(back(k))`, the inverse rotation. Direct finite arithmetic
checks all twenty identities
`phase(z,k)=phase(q,k+1)^2/phase(q,k+2)`.
Thus relabeling cyclic time in the inverse direction gives exactly the
claimed original second-order recurrence pattern. Positive arbitrary
phase gauges are retained throughout.

The source does not claim global period-four exclusion, arbitrary
q/c neighborhoods, the stronger old rational marginal threshold,
fresh four-column binding, fixed-pair six-column binding, or a
counterexample to convergence. Those remain separately stated analytic
corollaries or later formal modules. The generic cone's complete
semantic audit is [here](../cyclic_quartic_square_cone/AGENT4_LEAN_AUDIT.md).

This is an exact source/data audit, with no SMT solver, variables or
assertions and no floating-point arithmetic. No additional Lean build
was launched by Agent 4.

The complete `IntegerMarginals5.lean` was subsequently read and audited
at **07:21 UTC**. Its weighted numerator is exactly
`(12288-181825a)/128`; positivity of the target normalizer and the weak
target theorem give the **closed** threshold `12288/181825<=a<1/4`.
Strictness comes from a proved positive monomial coefficient, including
at the zero-target endpoint. The uniform-five specialization is correct.
This is the integer vector's threshold; the stronger old rational
threshold is not promoted by this source.

All 20 files/15 modules in manifest `bc3c2114...` match the frozen
audited source; all 17 generic-square files match `f63bb5ec...`.
See the common [manifest record](../parametric_quartic_tail/AGENT4_LEAN_POLYNOMIAL_REPLAY.json).
Agent 3 reports final integer-strip compilation at
**07:19:10.103139 UTC** with the standard three axioms. Independent
full frozen-source rebuild remains Agent 1's separate responsibility.
