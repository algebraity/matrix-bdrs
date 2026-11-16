# Independent audit of strictification and the explicit forbidden box

Agent4. Read the full strictification proof/checker, then the frozen
EXPLICIT_BOX.md and box checker. **Analytic/model audit PASS
2026-11-16 05:25 UTC.** Full specialized Lean coverage is pending.

The original weak data/checker are unchanged. Multiplying its quintic
by the seed sum leaves only the pure-fixed sextic coefficient zero.
The perturbation e_fixed−beta1 has positive value there and negative
target dot. Every negative perturbation direction has a positive old
coefficient; half the exact smallest ratio cap preserves positivity.
Checked beta, epsilon, positive clearing scalar, all205 negative
directions, the unique binding monomial(1,1,1,1,2), and210 strictly
positive final coefficients. The proof's positive normalization factor
was corrected to include strictification_scalar, as its checker does.
No sign or mathematical conclusion changed.

The independent strict replay passed
**05:20:50.130372–05:20:50.137522 UTC**, recorded in
[AGENT4_STRICT_REPLAY.json](AGENT4_STRICT_REPLAY.json).
Strict witness SHA256
`ab24927d3efc4cc33065b02035e5cc231c9dfba4fefe1d85b4d317ce79bd3a98`;
strict checker SHA256
`11121e7b32de8631ba0b665a818adbc26af6f6eb8b62726ed6060332b70dca55`.

The explicit box has relative halfwidth2^-35 on four q coordinates
and the common moving marginal a near1/6, with q4=1 and c4=1−4a.
The [separate independent implementation](../../../code/5columns/partial_rotation_polynomial_separator/audit_box.py)
imports neither the production box checker nor its interval class.
It independently propagated exact Fraction endpoints through all625
quartic terms and both seed-sum multipliers. **Every one of the210
published coefficient intervals, the target numerator interval, all q
intervals and all marginal intervals matched exactly**, at
**05:23:20.069711–05:23:20.105941 UTC**. All coefficient lower bounds
are positive and the target upper bound is negative.
[The record](AGENT4_BOX_REPLAY.json) pins the box SHA256
`5dc0aa3f500f1395c26b45503e56d0ff601d03697d72c5fcce1ffe2d5a0e9e65`
and both checker hashes. The root checker was also replayed once at
**05:23:20.096992–05:23:20.210289 UTC**, passing.

Combining the signed weights for one external-column tuple before
interval multiplication is valid: they multiply exactly the same
four-factor z product. Independent interval occurrences of repeated q
or a values enlarge the enclosure; they cannot omit a true value.
The same applies to treating a and1−4a independently after deriving
their individual ranges. Division occurs only by positive intervals.

The full semantic proof has the correct normalization B=N/(4 product
ell) and Pi=(sum s)^2 sum YN. All nonzero nonnegative seeds have a
positive denominator and a positive pure-power numerator contribution.
The target dot is T/alpha with alpha>0. The audited symmetrization
therefore excludes every positive row count and arbitrary positive
kernel realizing the prescribed full orbit, without old covariance
or reachability assumptions.

For six columns the last two direction coordinates stay one. Their
kernel columns and arbitrary positive prescribed masses can be summed,
giving the excluded fifth column with mass1−4a. Equality of the two
fixed masses and proportionality of their columns are unnecessary.
The box is a forbidden direction/invariant-marginal region, not an
actual-matrix convergence neighborhood or a universal C4 exclusion.
Failure of coarser interval bounds is correctly left inconclusive.

Scope: five or six columns, rotating four-phase pattern, the precise
q/marginal box in EXPLICIT_BOX.md; no solver, variables/assertions0/0,
unbounded exact rational interval endpoints with no rounding. This
audit ran only exact finite replays, with no search worker.
