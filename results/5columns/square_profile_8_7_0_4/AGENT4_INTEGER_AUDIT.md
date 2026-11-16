# Independent integer-packet audit

Agent 4. Complete new packet and checker source read; independent
all-integer direct625 replay passed **2026-11-16
07:14:59.642755–07:14:59.644718 UTC**. Exact arithmetic audit **PASS**.
No solver was used (zero solver variables/assertions), no floating-point
or interval premise. The frozen separate integer packet has SHA256
`19b35ab3ae89f672b3792cd577e4ab90efa79e7bec74f2153c74ae56e696300d`.
The original rational packet `658671...` remains unchanged.

The [independent auditor](../../../code/5columns/square_profile_8_7_0_4/independent_integer_audit.py)
imports no production, catalogue or numerical implementation. It
reconstructs the integer numerator from all 625 four-factor choices,
then directly expands the seven **raw** weighted square sums. The
new square weights equal the exact floors of the old rational weights
after dividing by their positive gcd divisors; the new identity uses
no divisors. Flooring is not presumed to preserve any coefficient
sign: all seventy equalities are checked afresh.

All twenty distinct monomial-orbit weights are positive and cover
every quartic monomial. The minimum raw residual coefficient is exactly
92,996. The separator is `(7,184767,5,-19,6)` and its exact canonical
target is `-108097/202753`. All source q, input and positive scale
data agree with the original point.

For this integer vector, the closed marginal threshold is exactly
`12288/181825`, strictly between `1/15` and `1/14`. The target is zero
there; positive monomial terms make every positive seed response
strict, so equality is excluded. This threshold is different from
the original rational vector's stronger threshold between `1/24`
and `1/23`. No scope is transferred from one vector to the other
without recomputing its target pairing.

The fresh uniform-four-column target is negative. The actual phase
average and two-fixed-column six-column merge are the same fully
audited analytic interfaces as for the original point. The twenty
strict residual coefficients and strict canonical negative target
also give a qualitative local profile/invariant-marginal neighborhood
with the seven integer square weights held fixed; no radius is asserted.

This new floored-square identity is separate from the ceiling argument
that retains the old rational square weights in Sections 1–4 of
[INTEGER_SEPARATOR.md](../../../proofs/5columns/square_profile_8_7_0_4/INTEGER_SEPARATOR.md).
Its exact replay is [AGENT4_INTEGER_REPLAY.json](AGENT4_INTEGER_REPLAY.json).
Specialized Lean literal binding remains pending at this audit time;
generic cone compilation does not discharge that obligation.

Agent 2 subsequently appended the separate Section 5 of
INTEGER_SEPARATOR.md. I read it in full: its fresh-identity justification,
seven raw weights, twenty positive residual orbits, exact new threshold,
fresh four-column target and local-openness scope all pass. It correctly
keeps the previous ceiling identity and the stronger rational threshold
separate.
