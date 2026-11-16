# Analytic checks for a four-cycle branch at six columns

Status: conditional construction and **exact passing necessary
data**; no positive kernel or BDRS failure has been found by
this check. Independent audit and full Lean binding pending.

Let P rotate the first four columns and fix the last two,
with q4=q5=1 and uniform column masses1/6. Positive row
blocks of lengths1/2/4 preserve P and reduce the cycle to
six interpolation equations. Time period4 does not change the
Euler normalization alpha=(sum_j z_j/q_j)/6.

* Exact verification:
  **2026-11-16 04:26:03.374429–04:26:03.377303 UTC**.
* Shape/period: arbitrary positive row count x6; period4
  under the specified partial rotation.
* Passing direction: log2q=(14,13,0,9,0,0), exact parameters
  in [certificate.json](certificate.json).
* Solver: none, zero solver variables/assertions.
* Arithmetic: Python3.14.8 unbounded rationals; symbolic positive
  log2 factor, no interval precision.
* Checks:12 ordered output/input/concavity supports,72 strict
  gradient-component conditions and20 multiplicative cycles pass.

[Full proof and search semantics](../../../proofs/6columns/four_rotating_two_fixed/PROOF.md),
[checker](../../../code/6columns/four_rotating_two_fixed/check.py),
[check summary](exact_check.json).

There is one genuine analytic exclusion: adding the opposite-pair
reflection symmetry rules out this branch for every q. General
C4 seed families are not excluded by these tests.

A successful six-column orbit in this branch also merges to
five columns with marginal(1/6,1/6,1/6,1/6,1/3), without
assuming the two old fixed columns proportional. The two
invariant singleton rows of template(4,4,4,4,1,1) merge into
one positive row, so a SAT result for it would imply a17-by-5
failure. These are conditional exact reductions, not a new
17-row or five-column witness. Actual numerical/LP search is
owned by Agent1 and is not performed by this verification script.

Update **2026-11-16 05:12 UTC**: the numerical campaign now has
[640 independently replayed exact finite-pool exclusions](FINITE_POOLS.md),
including broad reflection-asymmetric rational families. Their scope is
only the sampled rows. A separate
[five-column fixed-profile polynomial certificate](../../5columns/partial_rotation_polynomial_separator/REPORT.md)
excludes one profile for every positive row seed; it also applies here
by merging the two fixed columns. No four-/five-column failure has been
certified. Full semantic analytic audits of the construction and merge
have passed; new specialized Lean work is still pending.
