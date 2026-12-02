# Exact finite reductions for the three-label trace question

Two complete finite theorems clarify the proposed three-label entropy
comparison. They do not establish its sign or a general matrix-convergence
theorem. Both proofs have all three independent full mathematical reviews.

## The inverse-M domain has an exact normal form

Every strictly positive symmetric stochastic three-by-three P whose
inverse has nonpositive off-diagonal entries has a UNIQUE representation

    P=diag(1-a_i/k)+a*a^T/k,
    a_i>0, sum a_i=1, k>=max a_i.

At most one diagonal term is zero. The strict condition k>max a is
equivalent to strict negativity of every inverse off-diagonal entry.
The [complete163-line normal-form proof](../../../proofs/3x3/inverse_m_trace_reductions/NORMAL_FORM.md)
derives the coefficients from P's own off-diagonal entries, proves the
converse including a zero diagonal term, and constructs strict inverse
approximations of every weak-sign instance.

Thus a future proof of the static entropy inequality on the strict
unequal-clock class would cover this entire positive symmetric inverse-M
class by continuity. The inequality is not proved here. Positive
semidefiniteness alone does not give this normal form or global sign.

## Any strict failure has an interior stationary witness

For any FIXED strictly positive symmetric stochastic three-by-three P,
without an inverse or inverse-sign assumption, let z,p be positive
probabilities and retain

    A_z(p)=sum_i z_i*(Pp)_i^2/p_i,
    B_z(p)=(P^2z) dot p,
    rho=z*P(1/(Pz)), lambda(z)=min_p A_z(p)/B_z(p).

The minimum is unique and smooth. If m=min_ij Pij, every strict
comparison A/B<(product rho)^(1/4) satisfies

    z_i>m^11, p_i>m^13 for each i.

The [complete159-line stationary-obstruction proof](../../../proofs/3x3/inverse_m_trace_reductions/STATIONARY_OBSTRUCTION.md)
shows that any failure produces a negative interior minimum of
`log lambda-(1/4)sum log rho`. It derives the exact prior and input
stationary equations, keeping the same P,z,p and rho throughout.
Conversely a positive solution of that system with the strict negative
comparison gives a finite trace failure. The fixed-P bounds need not
be uniform as P approaches a zero-entry boundary.

No stationary-point exclusion or entropy sign follows from this
reduction. A finite comparison failure would still require its physical
produced-prior check and would not itself be a periodic BDRS orbit.

## Review, provenance and remaining work

The two proof bodies have six sections each and322 lines in total.
Agent2, Agent3 and Agent4 each independently reviewed every complete
proof, including the boundary, normalization, smoothness and scope
arguments. The exact receipts and the
[normal-form final gates](NORMAL_FORM_FINAL_GATES.json) and
[stationary final gates](STATIONARY_OBSTRUCTION_FINAL_GATES.json)
are preserved unchanged. The [verification note](VERIFICATION.md),
[source equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[source check](AUTHOR_SOURCE_CHECK.json) and
[frozen manifest](ANALYTIC_SOURCE_MANIFEST.json) record the final files.

These are analytic finite-comparison theorems. No specialized Lean,
solver, period search, coefficient program, numerical radius, interval
arithmetic or CAS run belongs to them. The source author records retain
the UTC derivation times; the manifest records publication time. Solver
variables/assertions, period and arithmetic precision are inapplicable.

The original unrestricted positive3x3/3xn/mx3 research goal remains
active. The shared-entropy sign and actual cumulative switch-work
payment remain separate open obligations. Earlier frozen sources and
README are unchanged.
