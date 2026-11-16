# Fixed two-row scalar cycles excluded for every positive column choice

These are **800 exact certificate queries covering 796 distinct scalar-cycle parameter sets**,
not a theorem of universal two-row convergence. The polynomial sign checks
pass over unbounded exact rationals. The original-algorithm reduction
and generic polynomial-certificate bridge are now formalized. The
800 individual rational models were checked by exact Python arithmetic;
they have not each been instantiated as separate Lean theorems.

For period p, fix positive scalar row-ratio states x_t and positive
row-marginal ratio rho. For any positive column ratio k, define

```text
E_t(k) = (1+k*x_(t-1))*(k*x_(t+1)-rho)/(1+k*x_t)^2.
```

The [exact two-row reduction](../../../proofs/2xn/row_ratio_reduction/PROOF.md)
requires `sum_j c_j E_t(k_j)=0` for every phase. A separator y gives

```text
P(k) = y_0 product_t (1+k*x_t)^2
       + sum_t y_(t+1) (1+k*x_(t-1)) (k*x_(t+1)-rho)
                    product_(h!=t) (1+k*x_h)^2.
```

Every returned model has `y_0<=0`, every coefficient of P nonnegative,
and at least one coefficient strictly positive. Therefore P(k)>0 for
all k>0. Its denominator is positive; averaging with any strictly positive
column masses contradicts the required orbit equations and `y_0<=0`.
Thus each certificate excludes **all positive column ratios, all positive
column masses, and every finite number of columns**, at the specified
fixed scalar states and row ratio.

There were **200 successful certificates for each of periods 4, 5, 6 and 7**.
The period-four sweep contains four repeated parameter sets (196 distinct);
the period-five, period-six and period-seven sweeps each contain 200 distinct sets.
All times are UTC on **2026-11-16**:

| Period | Sweep started | Sweep stopped |
| --- | --- | --- |
| 4 | 02:09:54.269330 | 02:09:59.362606 |
| 5 | 02:09:54.277863 | 02:10:03.887185 |
| 6 | 02:09:54.278204 | 02:10:11.885503 |
| 7 | 02:44:04.785379 | 02:44:30.184078 |

Z3 **5.4.1.0**, logic **QF_LRA**, used p+1 real variables and 2p+3
assertions (11, 13, 15 and 17 respectively). All returned rational coefficients
and signs were checked independently with Python `Fraction` arithmetic;
Sympy **1.14.0** constructs only exact rational polynomials. No numerical
floating-point or interval approximation supports these exclusions. Solver
proof objects were not stored; the rational model is checked in RAM.

The prescribed states are powers of two with exponents in [0,24], generated
from distinct ordered levels. Period four uses order `(0,1,3,2)`; periods
five through seven use rank patterns compatible with increasing-current and
decreasing-previous scalar updates. Row ratios alternate between one and
powers of two in `[1/256,256]`. These finite samples do not quantify over
all possible scalar cycles.

The exact parameter sets, queries and certificate models are reproducible:

```sh
python code/general/two_row_certificate_sweep.py --period 4 --trials 200 --rng-seed 2241 --output .work/orbits/2xn-p4-coefficient-sweep.jsonl
python code/general/two_row_certificate_sweep.py --period 5 --trials 200 --rng-seed 2242 --output .work/orbits/2xn-p5-coefficient-sweep.jsonl
python code/general/two_row_certificate_sweep.py --period 6 --trials 200 --rng-seed 2243 --output .work/orbits/2xn-p6-coefficient-sweep.jsonl
python code/general/two_row_certificate_sweep.py --period 7 --trials 200 --rng-seed 2244 --output .work/orbits/2xn-p7-coefficient-sweep.jsonl
```

[Sweep source](../../../code/general/two_row_certificate_sweep.py),
[exact LRA/sign checker](../../../code/general/two_row_polynomial_separator.py),
[generic certificate proof](../../../proofs/2xn/coefficient_cycle_exclusions/PROOF.md),
[chronological record](../../general/provenance/RESEARCH_LOG.md).
The authoritative start/stop timestamps are embedded in every regenerated
query and in the original `.work` streams; this report was assembled after
the completed sweep. The numerical seed/Sturm-oracle campaigns are separate
guidance and are not being promoted to universal exclusions.

A separate concrete period-six example, `x=(1,2,8,32,16,4)` and
`rho=1`, has a complete Lean coefficient proof bound to the actual
positive-matrix scalar equations. See
[the small exact certificate](period_six_example.json) and
[its Lean theorem](../../../lean/2xn/coefficient_cycle_exclusions/PeriodSixSeparator.lean).
This formal example excludes those fixed scalar data for every positive
finite column choice; it is not a universal period-six theorem.
