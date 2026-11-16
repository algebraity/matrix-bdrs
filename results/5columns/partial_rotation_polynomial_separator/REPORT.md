# A fixed five-column rotating four-cycle is impossible

Recorded **2026-11-16 05:01 UTC**, strengthened **05:24 UTC**. This is an exact polynomial exclusion
for one prescribed direction orbit and a nearby explicit box, with any positive row count and
positive probability row marginals. It is not a general four-cycle
exclusion or a convergence theorem. The fixed-profile Lean proof and
independent full rebuild are complete. The nearby parameter-box theorem
remains analytically audited, pending its specialized Lean binding.

The next-output direction is
`Q=(16384,8192,1,1024,1)`, its phases rotate the first four coordinates,
and the column marginals are `(1/6,1/6,1/6,1/6,1/3)`.
In the covariant notation, `P=(0123)(4)` and
`z=(P^-1 Q)^2/(P^-2 Q)=(67108864,1/1024,64,32768,1)`.
The target posterior vector has denominator `35181821953` and
numerators `(34359738368,1,536870912,268435456,16777216)`.
The [witness](witness.json) stores all exact data and the integer separator.

For an arbitrary strictly positive five-entry row seed, average its four
rotations and clear the four positive row denominators. Multiplying by
the positive seed sum gives a quintic polynomial whose **126 coefficients
are all nonnegative: 120 positive and six zero**. Its value is therefore
strictly positive on every positive seed. The separator's dot product
with the required target is exactly zero. A positive mixture of row
responses cannot equal that target.

The [full fixed-profile proof](../../../proofs/5columns/partial_rotation_polynomial_separator/PROOF.md)
uses the [general symmetrization proof](../../../proofs/5columns/partial_rotation_separator_model/PROOF.md):
any positive kernel realizing all four proposed phases can be averaged
over the column permutation without changing its prescribed phase
gradient. The kernel need not have rotation symmetry initially.
Merging the last two coordinates also excludes the six-column direction
`(16384,8192,1,1024,1,1)` with uniform column marginals. No assertion is
made for other direction profiles.

This profile passed the earlier finite input/output support,
cross-concavity and strict gradient-order filters. The polynomial
certificate is a stronger test at this particular profile.

The search used **Z3 5.4.1.0 QF_LRA**, exact rational arithmetic,
five separator variables, 129 assertions after fixing scale and gauge,
and multiplier degree one. The compact query ran
**04:57:36.095278–04:57:36.120429 UTC**. Its rational model was scaled
to an integer vector and every coefficient and target identity was
rechecked. No solver proof object was stored.

The independent [direct-expansion checker](../../../code/5columns/partial_rotation_polynomial_separator/check.py)
imports neither the search generator nor a solver. It verifies the
70-term quartic Euler polynomial identity, all 126 quintic coefficients
and the zero target dot product. It passed
**04:58:33.192919–04:58:33.201054 UTC**, using Python 3.14.8 and
unbounded rational/integer arithmetic; solver variables/assertions are
0/0 for this replay. Its [exact metadata](exact_check.json) pins the
witness SHA256 `60189d9905e2b12c5252d3b14c51a209137fda790a544e578ea5a6d8dba002b9`
and checker SHA256 `d09b0bc6c1daa416c1d5d6c514d8c9529f7a9777f0cae85aaedda555676ad5d8`.
Agent 2 independently replayed this checker and separately expanded the
625 denominator-column choices at **05:00:05 UTC**. Full semantic
The complete fixed-profile Lean certificate and independent rebuild are
now available below; no external theorem is used.

```sh
python code/5columns/partial_rotation_polynomial_separator/check.py
```

Search code: [permutation coefficient generator](../../../code/general/permutation_polynomial_separator.py).
Other batch queries returned coefficient-family UNSAT or timed out
UNKNOWN; neither outcome excludes the corresponding algorithm orbit.
Their exact query counts and trace hashes are in the
[batch summary](search_batch_summary.json).

The [strict strengthening](../../../proofs/5columns/partial_rotation_polynomial_separator/STRICT.md)
now uses a separate [integer vector](strict_witness.json) whose
target dot product is strictly negative and all **210 degree-six
coefficients are strictly positive**. Its
[independent arithmetic replay](../../../code/5columns/partial_rotation_polynomial_separator/check_strict.py)
recomputes the exact allowed perturbation and chooses half its maximum.
The original weak witness and checker hashes are unchanged.
[Strict metadata](strict_exact_check.json) pins this separate packet;
root and Agents 2/4 independently replayed it.

The [explicit box theorem](../../../proofs/5columns/partial_rotation_polynomial_separator/EXPLICIT_BOX.md)
allows simultaneous relative changes of **2^-35** in each of the
first four q coordinates and the common first-four column mass a
around 1/6; q4 stays one and c4=1-4a. For every such profile and any
positive row count, the four-cycle is impossible. The same conclusion
applies to six columns by merging the two fixed coordinates.
This is an explicit neighborhood in the prescribed direction/marginal
family; it is not general matrix-convergence openness.

The [box certificate](box_certificate.json) encloses all 210 coefficients
strictly above zero and the target numerator strictly below zero.
It was generated at **05:22:03.187881–05:22:05.107775 UTC** using
Python 3.14.8 unbounded rational interval arithmetic, with no rounding,
solver or interval precision limit; variables/assertions 0/0.
[Metadata](box_exact_check.json) pins certificate SHA256
`5dc0aa3f500f1395c26b45503e56d0ff601d03697d72c5fcce1ffe2d5a0e9e65`
and checker SHA256
`077846aa550e6d1bff9c8d5b49169c470cd82d07500ef89dfbb1e15f252a2cc2`.
Agent 4's separate interval implementation reproduced every parameter,
coefficient and target endpoint exactly at
**05:23:20.069711–05:23:20.105941 UTC**. Full new Lean binding remains
pending. Reproduce the frozen box with

```sh
python code/5columns/partial_rotation_polynomial_separator/check_box.py
```

The [complete formal verification](../../../proofs/5columns/partial_rotation_polynomial_separator/VERIFICATION.md)
covers arbitrary positive kernels, row counts, row masses and phase
gauges at the stated fixed profile. It includes both literal polynomial
certificates and the uniform-column six-column fixed-pair corollary,
without initial kernel symmetry or equal-total normalization premises.
Root independently rebuilt all 14 local Lean modules in an empty
isolated artifact cache, checking every one of the 19 frozen file hashes.
The strict top completed **2026-11-16 05:47:10.888815 UTC**; the complete
driver exited zero. [Rebuild metadata](ROOT_REBUILD.json) pins the
manifest and log. Final axioms are propext, Classical.choice and Quot.sound.
The box and newer boundary-profile theorem are separate analytic results.
