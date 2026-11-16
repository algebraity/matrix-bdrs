# Agent2 image-energy reduction review

Full four-section analytic PASS for
[REDUCTION.md](../../../proofs/2xn/output_energy_image_descent/REDUCTION.md),
SHA256 `4a1d48bb54f565e927e2cd1b5ebc4f22a21d9e8d505133543972867b6a6d4d7f`.
Recorded 2026-11-16 UTC. No solver, compiler, numerical integral or
finite guidance process was launched by this review.

I checked the exact physical output interval, two-step pair-square
absorption and three-step compact-image absorption. D1=G(I^2) is
compact and forward invariant; its lag-antitone interval description
has the correct orientation and retains the closed boundaries.
The stated drift is for the SAME physical diagonal and does not
require the fixed scalar to be approximated. Its stable variance
formula is exactly X*(C H-B Q)/(H Q), with the correct positive
pair expansion and unnormalized column-mass scaling.

The strict-descent implication is complete: a nonnegative decreasing
energy has vanishing successive drops; continuity on D1 sends every
subsequential limit to the zero-drop set; the hypothesized strictness
leaves only the fixed pair; compactness then proves convergence of
the whole history. The existing SAME-original scalar limit transfer
has the required positive equal-total marginals. The constant-ratio
case is correctly handled separately before using energy coercivity.

The strict energy inequality on D1 is an explicit UNPROVED premise.
The all-pair output-energy obstruction is outside D1 and does not
refute it. Conversely, a finite countercheck intended to refute this
specific target must verify D1 membership: generating x=F(y,w)
requires both y,w in I. An arbitrary positive predecessor alone
proves membership only in the larger positive image strip.

This conditional reduction covers aperiodic histories and uses no
maximum-period assumption. It is not a new convergence theorem,
finite cover, interval certificate or production query assertion.
