# Independent guarded twelve-to-six evaluator audit

Agent 4. Full source read and finite replay passed
**2026-11-16 07:02:54.490447–07:03:07.134718 UTC**. Numerical
guidance only; no endpoint or nonexistence claim. No corrector or
continuation worker was called. The audit uses 180-decimal-digit mpmath
comparison against exact Fraction raw-quotient forward derivatives,
with relative-plus-absolute tolerance `10^-130`.

The new preparer `b70c8d79...` requires exactly two positive six-row
source blocks and keeps exactly one. It initializes five retained seed
logs, one mass log and five q logs: eleven variables, six equations,
no extra sum-anchor equation. The other block has mass
`(1-parameter)` times its fixed source mass. At parameter one it
vanishes; the six exact endpoint balance equations would force the
remaining mass to one, if an endpoint were certified.

The shared driver `709f7856...` has AST-identical `log_coordinates`,
`profile` and `evaluate` functions to archived runtime `994b8ee8...`.
The change injects the two-block preparer and records its provenance.
The decoder is `q2=1+2^-20+exp(v)`, with q4 fixed to one and q5 an
ordinary positive exponential. Its entire q2 Jacobian column receives
the chain factor `(q2-floor)/q2`. This prevents a constant profile
without restricting q5 to be above one. Genuine least period six still
requires certification; it is not inferred from an approximate endpoint.

The [independent replay](../../../code/mx6/row_block_removal/audit_twelve_unanchored.py)
checks both keep choices at parameters zero, one third and one, using
source, perturbed, and near-guard-floor data with q5=7/10. All 108
residual entries and 1,188 Jacobian entries match the exact reference;
maximum comparison error is below `6·10^-180`. The reference uses
physical derivative `dq2/dv=q2-floor` directly, and differentiates every
raw row denominator and the moving normalized target independently.
Initial physical profile reconstruction and all dimensions also match.

Full source hashes and finite cases are pinned in
[AGENT4_TWELVE_UNANCHORED_REPLAY.json](AGENT4_TWELVE_UNANCHORED_REPLAY.json).
There is no SMT solver (zero solver variables/assertions). The
eleven numerical controls and six balance equations are model dimensions,
not certified solver assertions.
