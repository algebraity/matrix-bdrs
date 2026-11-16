# Separate18-row six-cycle with cross-ratio below2^66

A new positive **18 by 6** model has an exact positive six-cycle root,
all **18** input row directions distinct, and largest cross-ratio
strictly below **2^66** throughout its certified seed box.

* Period: six; positive probability marginals and a valid original start.
* Interval certification: **2026-11-16T04:17:18.358355+00:00–2026-11-16T04:17:18.463561+00:00**.
* Method: six real seed/mass controls, six rational equations, strict
  Krawczyk inclusion and contraction below1/2; no SMT solver.
* Precision: mpmath1.4.1, **250 decimal digits**, directed intervals.
* Root box: normalized radius **10^-30**, all seeds and masses positive.
* Row separation: all153 row pairs separated throughout the box.
* Conditioning: [exact Fraction envelopes](crossratio_certificate.json)
  prove the box-wide bound; positive original column factors cancel.
* Independent Agent2/4 root/model/contrast audits passed around
  **2026-11-16 04:29 UTC**, including direct four-entry enumeration.
* Formal status: interval-certified root and audited analytic original
  binding. This particular root is separate from the frozen complete
  compact18 Lean theorem; its full Lean root proof is pending.

[Root certificate](interval_certificate.json),
[independent root replay](exact_check.json),
[exact contrast checker](../../../code/mx6/seed_parameter_six_cycle/check_crossratio.py).
The generic arbitrary-positive-real-seed construction supplies
`M=K diag(R^-1 q)` and `v^-1=(R^-1 q)/(R^-2 q)` exactly.

Guidance reduced the kernel log contrast while varying q and three block
masses. The recorded branch reached a contrast parameter about0.963 and
stopped at a numerical step limit. That finite stop is not a fold proof,
minimum contrast, or exclusion of other branches. The final rational
box and exact root certificate establish existence independently of that
numerical history.

This improves conditioning within the18-row construction. The global
six-column bound **2^64** from a larger witness remains better. No
stability or actual-matrix openness certificate is transferred from the
other18 models.

```sh
python code/mx6/seed_parameter_six_cycle/check.py results/18x6/lower_crossratio_six_cycle/interval_certificate.json --dps 250
python code/mx6/seed_parameter_six_cycle/check_crossratio.py results/18x6/lower_crossratio_six_cycle/interval_certificate.json --upper-power 66
```
