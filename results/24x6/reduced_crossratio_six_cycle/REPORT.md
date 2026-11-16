# Positive 24x6 six-cycle with largest cross-ratio 2^64

Status: exact rational SAT, original BDRS return, rational interval
Krawczyk checks and the separate full Lean cycle/cross-ratio theorem
all pass. The coordinator independently rebuilt its frozen source chain
successfully (session 60865). These different entries and weights have
their own formal binding; the original 24x6 witness remains separate.

This witness lowers the counterexample cross-ratio upper bound from
`2^68` to **`2^64 = 18446744073709551616`**, a factor of sixteen.
Its shape remains 24x6 and its period remains six. It is a further
optimization of the block-exchange reduction of Ma's construction,
with the same prescribed orbit directions and rotation mechanism.

* Integer-neighbor search start: **2026-11-16 01:03:46.689598 UTC**.
* This candidate found: **01:03:50.909287 UTC**; search stopped
  **01:04:03.002270 UTC** after 6000 exact-neighbor attempts.
* Independent reconstruction/certification:
  **01:36:20.722978–01:36:20.921421 UTC**.
* Z3 **5.4.1.0**, **QF_LRA**, **6 real variables, 18 assertions**,
  SAT at **01:36:20.851611–01:36:20.921046 UTC**.
* Arithmetic: unbounded exact rationals throughout. The interval box
  has rational endpoints of width `10^-18`; its exact Krawczyk image
  is the singleton center, strictly inside the positive box.
* Independent Agent 2 Fraction replay:
  **01:38:14.209423–01:38:14.269974 UTC**, confirming positivity,
  unit masses, interpolation, eight actual updates and six distinct phases.

[Exact parameters](parameters.json) specify the integer seed and q
exponents. [witness.json](witness.json) stores the reconstructed positive
masses and actual initialization; no guessed numerical masses are used.
[The interval certificate](interval_certificate.json) and
[check summary](exact_check.json) record the finite obligations.
[The proof application](../../../proofs/24x6/reduced_crossratio_six_cycle/PROOF.md)
links those identities to the infinite original-algorithm cycle.

The verifier also computes every relevant row contrast for every column
pair. The maximal exponent contrast is 64. It is attained by rows 11 and
13, columns 4 and 0 (zero-based): `33+33-1-1=64`.
Positive diagonal input factors cancel from all cross-ratios.

Reproduce all exact and interval checks without optimizer scratch:

```sh
python code/general/certify_cycle.py results/24x6/reduced_crossratio_six_cycle/parameters.json --rows 24 --crossratio --out .work/recheck-crossratio64
```

[Verifier source](../../../code/general/certify_cycle.py),
[optimizer source](../../../code/general/optimize_cycle.py),
[timestamped verification events](VERIFICATION_EVENTS.md).
The [Lean semantic report](../../../lean/24x6/reduced_crossratio_six_cycle/VERIFICATION.md)
and [formal audit](LEAN_AUDIT.md) cover the original all-time matrix
nonconvergence, every input cross-ratio bounded by `2^64`, and exact
attainment of that bound. The first fully conjoined theorem compiled
at **01:41:54 UTC**, with only `propext`, `Classical.choice` and `Quot.sound`.
Rebuild with `bash code/24x6/reduced_crossratio_six_cycle/check_lean.sh`.
The fixed-parameter mass system has a unique positive solution; its
initialization is explicitly valid for the original matrix algorithm.
No attracting-cycle claim is made. The robustness result for the first
24x6 witness remains pinned to that first witness's separate data.
