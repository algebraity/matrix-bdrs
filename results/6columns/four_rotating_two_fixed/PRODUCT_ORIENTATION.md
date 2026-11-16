# Fixed columns can contribute cubic orientation in a C4 orbit product

Recorded **2026-11-16 04:46 UTC**. For one four-row positive orbit with
four moving columns and two fixed columns, the product of its four row
denominators has a generally nonzero reflection-odd term of moving
degree three. The fixed-column contribution does not disappear from
orientation asymmetry.

The [complete derivation](../../../proofs/6columns/four_rotating_two_fixed/PRODUCT_ORIENTATION.md)
gives the cubic odd basis XYT, two quartic odd basis elements SXYT and
XY(X²−Y²), and the exact coefficients. For seed Fourier coordinates
A,B,C,D and a fixed contribution f, the odd part is

\[
\tfrac f2 BCD\,XYT+
\tfrac18ABCD\,SXYT+
\tfrac18CD(D^2-C^2)XY(X^2-Y^2).
\]

Strictly positive seeds can make either quartic coefficient vanish
while the other remains nonzero, so positivity does not give a uniform
bound of either coefficient by the other. The common positive-row
representation may impose further constraints; none is proved here.
This is an exact algebraic finding, with **no cycle-existence or
exclusion claim** and no new priority claim.

The [exact checker](../../../code/6columns/four_rotating_two_fixed/check_product_orientation.py)
passed **2026-11-16 04:45:14.841442–04:45:14.847353 UTC**. Scope:
six columns, four moving coordinates, four-row orbit, period target4;
parameter values are arbitrary formal a0,...,a3,x0,...,x3,f.
Nine formal polynomial variables, solver **none**, solver
variables/assertions **0/0**, exact integer coefficients, Python3.14.8,
interval precision **not used**. Full Lean formalization is pending.
The existing branch result remains a set of necessary constraints and
symmetry reductions, with no positive kernel witness in this branch.

Reproduce with

```sh
python code/6columns/four_rotating_two_fixed/check_product_orientation.py
```
