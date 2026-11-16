# General 2x3 period-four baseline query: UNKNOWN

Search: **2026-11-16 01:09:13.616074–01:09:43.712668 UTC**.
Z3 **5.4.1.0**, **QF_NRA**, **13 variables**, **37 assertions**,
30-second timeout. Answer: **UNKNOWN (timeout)**. No orbit or convergence
conclusion follows. The theorem for two columns does not transpose into
a theorem for two rows.

The first row and column of the normalized matrix are one; the other two
entries lie in `[2^-12,2^12]`. Both marginals are arbitrary positive
probability vectors with components at least `1/100`. The four normalized
column directions have final coordinate one and other coordinates in
`[2^-12,2^12]`. The orbit is required to be nonconstant. The polynomial
equations are derived directly from the projective recurrence by clearing
positive denominators, independently of an assumed two-row theorem.

Reproduce with

```sh
python code/general/polynomial_orbit.py --rows 2 --columns 3 --period 4 --free-marginals --output .work/orbits/2x3-p4-free.json
```

[Query implementation](../../../code/general/polynomial_orbit.py),
[formally checked recurrence reduction](../../../lean/general/projective_reduction/ProjectiveReduction.lean),
[analytic two-row scalar reduction](../../../proofs/2xn/row_ratio_reduction/PROOF.md).
All coefficients are exact rationals. No SMT proof or numerical orbit is
being claimed as a certificate.
