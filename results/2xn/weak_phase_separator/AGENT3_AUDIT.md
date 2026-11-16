# Agent3 weak phase-separator hierarchy review

**PASS full four-section analytic proof and frozen dependency hashes.**
I read the [complete proof](../../../proofs/2xn/weak_phase_separator/PROOF.md)
and checked its actual scalar/original-start bridge, finite denominator
clearing, multiplicity count and all exceptional cases. See the
[source receipt](AGENT3_SOURCE_CHECK.json). No solver, compiler or
numerical experiment was used.

A one-column-ratio scalar map is constant. With exactly two distinct
ratios, the nonconstant word has an injective positive profile curve
and the original realization gives a nonconstant periodic matrix
tail within two proportional column classes. This contradicts the
existing all-start convergence theorem at the same positive seed.
Thus an assumed actual nonconstant word has d>=3; the argument
does not confuse ordinary rank with column-class count.

For r selected phases the product of the positive quadratic
denominators clears the response sum with degree at most 2r.
Repeated indices and repeated current values do not invalidate that
product identity. Its constant coefficient is exactly minus rho
times the multiplier sum. The zero-sum case therefore factors k,
reducing the degree by at least one without changing the positive
zeros or the sign on the open positive axis.

Strictly positive physical masses make a one-sided response sum
vanish at every support point. Each distinct positive zero of a
nonzero one-sided polynomial has even multiplicity. Hence d
distinct support points require degree at least 2d. This gives
the stated r<d obstruction, and r<=d after the zero-sum factor.
An identically zero polynomial is explicitly exempt. With d>=3,
arbitrary weighted two-phase and zero-sum three-phase combinations
must therefore vanish identically or take both signs.

This is a necessary all-period response property, not exclusion of
any complete period family or proof of global two-row convergence.
Combined specialized Lean and literal production-query bindings
remain pending. No solver benefit is inferred from the existence
of these analytic constraints.
