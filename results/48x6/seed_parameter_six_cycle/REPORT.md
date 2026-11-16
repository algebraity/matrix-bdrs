# Interval-certified 48-by-6 six-cycle with distinct row directions

The new 30-row parameter model plus distinct positive orbit blocks of total row cost 18. Each added block has fixed total mass 10^-180; six base parameters adjust to preserve the exact orbit equations.

This is a positive real parameter root in a specified rational box. All
48 rows are pairwise nonproportional throughout the certified box; this
is not a row-duplication lift. The larger examples extend the same
30-row mechanism and are not independent failure mechanisms.

* Shape: **48 by 6**; all entries and marginals strictly positive.
* Period: **six**; the prescribed q has six distinct projective rotations.
* Certification started: **2026-11-16T03:07:55.985168+00:00**.
* Certification stopped: **2026-11-16T03:07:56.222988+00:00**.
* Parameters: all rational seed and mass centers are in
  [interval_certificate.json](interval_certificate.json). Five base block
  weights and seed entry `(block 4, index 3)` vary by positive normalized
  multipliers in `[1-10^-30,1+10^-30]`. All other values are fixed rationals.
* System: six real unknowns and six rational rotating-response equations;
  no SMT solver or stored solver proof. The interval Krawczyk operator
  has strict interior inclusion and infinity-norm contraction below 1/2.
* Arithmetic: mpmath **1.4.1**, **200 decimal digits**, directed intervals;
  the preconditioner is an exactly nonsingular rational matrix. Guidance
  used 120 decimal digits and is not the existence certificate.
* Independent computation: the raw quotient-rule verifier passed at
  **2026-11-16T03:08:41.648900+00:00–2026-11-16T03:08:41.812945+00:00**, separating
  all **1128** row pairs. Agents 2 and 4
  also independently audited the equations, derivatives and start binding.
* Formal status: interval existence is computationally certified and the
  generic positive-matrix binding is analytically audited. A complete
  Lean theorem certifying this particular interval root is **pending**.

The root equation is `sum_l w_l B_l(seed_l,z)=p`. Summing its coordinates
forces `sum_l w_l=1`, so `r_(l,i)=w_l/d_l` is a positive probability row
marginal. Columns have marginal `c_j=1/6`. Write `R` for cyclic rotation,
`d=R^-1 q` and `e=R^-2 q`. The actual original input and start are
`M=K diag(d)` and `v^-1=d/e`, both positive. The exact rotation identities
propagate `S_K(z)=alpha*q` to a perpetual six-cycle of actual matrix phases;
positivity of K and nonproportional q rotations make all six phases distinct.

[Generic analytic proof](../../../proofs/mx6/seed_parameter_six_cycle/PROOF.md),
[standalone independent verifier](../../../code/mx6/seed_parameter_six_cycle/check.py),
[certificate generator](../../../code/general/certify_seed_parameter_cycle.py),
[replay metadata](exact_check.json),
[campaign index](../../mx6/targeted_shape_search/REPORT.md).

Replay without any ignored numerical search stream:

```sh
python code/mx6/seed_parameter_six_cycle/check.py results/48x6/seed_parameter_six_cycle/interval_certificate.json --dps 200
```

No uniform-row-marginal, attraction, or typical-start claim is made.
The separate [row-splitting lift](../row_split_from_24/REPORT.md) has a fully
formal all-time theorem but retains only 24 distinct row directions.
