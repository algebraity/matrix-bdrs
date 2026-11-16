# Independent audit of all-individual-row-mass merging

Agent4 full source/mathematical review, **2026-11-16 08:16 UTC**:
**PASS** for
[merge_six_columns_individual_weights.py](../../../code/general/merge_six_columns_individual_weights.py),
SHA256 `6aa6e2c628c0e50dd3cae57d99d121898a40605c86edec778dd5a027f9154415`.
It uses the already audited normalized raw-weight evaluator,
[periodic_row_weight_model.py](../../../code/general/periodic_row_weight_model.py),
SHA256 `435733b2e90a9d4afd720e2fe79816cba82bf1f713ef7b5e478e8abb2d783120`,
and the previously audited fixed log-state map/endpoint corrector.
This is a guidance audit, not a five-column endpoint result.

## Probability coordinates and resume binding

The twelve-row kernel consists of the same two full six-row rotation
blocks from the rational source centers, with each kernel row normalized
by its sum. Source block masses are normalized to probabilities. These
centers define a nearby fixed rational model, not the unknown exact
interval root; the initial fixed-parameter correction is retained.

The last raw row weight is fixed to one; the other eleven raw weights
are exp(theta_i). Their normalization is a one-to-one parametrization
of the entire positive twelve-row probability simplex, with ratios
r_i/r_last=exp(theta_i). There is no common-scale gauge. The ten
previous/current state coordinates and eleven ratios give **21
variables and 10 six-period residual equations**. The already audited
posterior forcing and its sixfold propagation apply directly.

Resume data are checked against the exact source hash, merge pair and
uniform-endpoint flag. A ten-state fixed-mass trace keeps the source
ratios. An old eleven-vector has theta=log(w0/w1), so the mapping sets
all six first-block log ratios to theta and the five nonbaseline
second-block ratios to zero. Normalization then gives w0/6 and w1/6
exactly. A twenty-one-vector preserves all eleven ratios. The saved
continuation parameter and ten state coordinates are reused, and a
new correction is performed before continuing. The fallback for old
`log_state` records and newer `log_variables` records is consistent.

The six actual initial trace headers were independently checked at
**08:17:49.765371 UTC** in
[AGENT4_INDIVIDUAL_RUNTIME_CHECK.json](AGENT4_INDIVIDUAL_RUNTIME_CHECK.json).
All pin this 6aa6e2c6 runtime and 435733b2 helper, 21 variables/10
equations and 150 digits. Each resume file hash, source hash, merge pair
and marginal-path flag matches; all six source traces were complete and
their selected checkpoints have eleven variables. Active progress and
endpoints were not inspected by that provenance check.

## Physical columns and endpoint

Only column 5 varies geometrically toward column h, h in 0,...,4. The
other five columns are unchanged. The fixed-marginal path retains six
masses 1/6. The uniform-five endpoint option uses masses 1/6+t/30 on
the four unmerged columns and 1/6-t/15 on the pair: they are positive
throughout, sum to one, and merge at t=1 to five masses 1/5. Each
correction holds t fixed, so the existing state/row-weight derivatives
need no column-path derivative.

At t=1 the two kernel columns and their column masses agree. Every
exact periodic image therefore has equal h/5 coordinates; the same
holds for the previous state along the closed orbit. The reduced kernel
contains the other four old columns and twice column h, and its merged
mass is the sum of the pair. Subtracting the current h log coordinate
and the previous h log coordinate gives the correct separate gauges
for the reduced eight-state problem. All eleven mass coordinates occur
after these ten state coordinates and are not mixed into the gauge.

The twelve positive row probabilities are rounded to rational numbers
and renormalized exactly. The final eight-state correction holds those
rational masses, the rational reduced kernel and the chosen exact
five-column marginal vector fixed. Its phase guard is retained before
emitting an approximate candidate. A certified future root would still
need six exact distinct phases and the original realization input
K5 diag(current), start current/previous; the emitted K5 is a kernel.
The actual profiles are unrestricted, so permutation-profile column
necessity is not an automatic obstruction to this branch.

## Independent numerical check and limits

Parent separately differentiated the raw quotient/log recurrence at
150 digits: all **630 Jacobian entries**, t=0,1/3,1, passed at
**08:16:01.936271–08:16:02.728968 UTC**, maximum discrepancy 4.07e-149,
in `ROOT_INDIVIDUAL_JACOBIAN_REPLAY.json`. I did not duplicate that run.
No solver/assertions, interval enclosure, new worker or full Lean claim
is produced by this audit. Numerical phase separation is a guide and
does not certify exact period. No endpoint, column lower bound, uniform
row-marginal result or convergence conclusion is asserted.
