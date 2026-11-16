# Three-column prescribed-orbit interpolation pools

These are exact exclusions of finite row-seed pools at prescribed
directions. They do not exclude all three-column matrices and do not
prove convergence. Full Lean verification of the pool checker is pending.

| Period | Search start (UTC, 2026-11-16) | Stop | Queries | Exact rational dual checks |
| --- | --- | --- | --- | --- |
| 4 | 01:13:01.630495 | 01:13:12.935707 | 80 | 80 pass |
| 6 | 01:13:01.632257 | 01:13:25.726606 | 80 | 80 pass |

Each query fixes positive power-of-two directions and a finite pool of
positive three-entry power-of-two matrix rows. Row masses are the unknowns.
There are `p*(3-1)+1` equality constraints: normalization and two column
response constraints per phase. Each weight is nonnegative; positive
active weights would define the retained matrix rows. There are nine
equalities for period four and thirteen for period six, with at most
229 row-mass variables before duplicate-seed removal. The exact per-query
variable count is reproducible from the deterministic seed generators.

The target column response at phase k is proportional to
`z^k / q^(k+1)`, with `z^k=(q^k)^2/q^(k-1)`; the column marginal is
uniform. The phase-six campaign projects alternate coordinates of a
rotating six-vector with exponents `(8,13,15,11,0,2)` and nearby integer
perturbations. The period-four campaign mixes rectangular log-direction
patterns and random nonconstant integer log states. All exact parameters,
random seeds and outer bounds are in
[the implementation](../../../code/general/orbit_interpolation.py).

The guide solver is a Phase-I simplex using **mpmath 1.4.1 at 80 decimal
digits**. Every reported answer is then independently reconstructed with
unbounded `Fraction` arithmetic. For an exclusion the reconstructed dual
vector y satisfies `y·B_i>=0` for every seed response and `y·target<0`
exactly. Thus floating-point optimization does not support a conclusion.
No solver proof object is saved. The returned rational dual model is
checked in RAM by [the verifier](../../../code/general/high_precision_lp.py).
There were no SAT candidates in these campaigns.

Reproduce with

```sh
python code/general/orbit_interpolation.py --columns 3 --period 4 --trials 80 --rng-seed 341 --output .work/orbits/mx3-p4-interpolation341.jsonl
python code/general/orbit_interpolation.py --columns 3 --period 6 --trials 80 --rng-seed 361 --output .work/orbits/mx3-p6-interpolation361.jsonl
```

Actual period-four and general three-column convergence remain open.
These unsuccessful finite pools guide subsequent analytic constraints;
they are not a substitute for a shape-wide proof.
