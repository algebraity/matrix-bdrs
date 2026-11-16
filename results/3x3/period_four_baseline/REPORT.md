# General 3x3 period-four baseline query: UNKNOWN

Search: **2026-11-16 01:09:13.626110–01:09:43.714412 UTC**.
Z3 **5.4.1.0**, **QF_NRA**, **16 variables**, **43 assertions**,
30-second timeout. Answer: **UNKNOWN (timeout)**. This establishes
neither a periodic orbit nor a convergence or period-exclusion theorem.

The matrix is normalized by positive diagonal factors so its first row
and column are one; its other four entries range in `[2^-12,2^12]`.
All row and column masses are positive probability vectors with each
component at least `1/100`. Four column directions are normalized to final
coordinate one, with other coordinates in `[2^-12,2^12]`; a disjunction
requires a nonconstant orbit. Exact polynomial equations are obtained
from the projective BDRS recurrence by clearing positive row and previous
column denominators. No floating-point approximation is used.

Reproduce with

```sh
python code/general/polynomial_orbit.py --rows 3 --columns 3 --period 4 --free-marginals --output .work/orbits/3x3-p4-free.json
```

[Query implementation](../../../code/general/polynomial_orbit.py),
[formally checked recurrence reduction](../../../lean/general/projective_reduction/ProjectiveReduction.lean).
Solver proofs were not saved; there is no UNSAT claim to certify.
