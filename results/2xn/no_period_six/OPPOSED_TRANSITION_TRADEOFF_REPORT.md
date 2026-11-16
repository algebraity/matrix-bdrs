# Opposed-transition speed tradeoff

Recorded 2026-11-16 18:39:54 UTC. Complete analytic corollary written;
independent peer review and specialized Lean binding are separate.

The [full proof](../../../proofs/2xn/no_period_six/OPPOSED_TRANSITION_TRADEOFF.md)
has SHA256 `2b4cc4be93fca9fac74eac549cbac4f35e33111b064e379ddf08d457d7ee431f`.
For arbitrary positive finite two-row data, two SAME-model transitions
F(b,a)=c and F(e,d)=f with 0<a<=f<b<e<c<=d must satisfy
ae<bf or ce<bd. Equivalently, at least one incoming log speed exceeds
the opposite transition's outgoing log speed. The original quartic
identities remain unchanged: both outer coefficients may vanish on
the product boundaries, while all three middle coefficients remain
strictly positive.

No periodicity is assumed, and no independent numerical calibration,
solver, search variables/assertions, parameter box, search period,
floating-point precision, or SAT/UNSAT verdict is involved. This
does not compare a crossing with its own previous speed, remove
the required interlacing order, prove an excursion-energy inequality,
or establish higher-period exclusion or global convergence. No old
proof, running input, or production source was changed.
