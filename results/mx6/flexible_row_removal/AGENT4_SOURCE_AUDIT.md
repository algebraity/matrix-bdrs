# Live-kernel conditional row-reduction source audit

Agent4, recorded **2026-11-16 09:15:10 UTC**: complete source/math reviews **PASS**.
The unchanged helper is periodic_row_kernel_controls.py,
SHA5ccd48cdcff5e843ddda89bc054c53ead170e0feef21250a1c0316f9d0658cc8.
The seed-center driver remove_rows_flexible_kernel.py has SHA
f01b3b8d8f470b86fb8dab81eea0bb5163c9e5ae5d35d881859c0f82d9d5a029;
the state-certificate wrapper remove_rows_from_state.py has SHA
e3483c5cca80f5916275d849e1f64d83aaa072f8cee2b67b9c263631f4b2620f.

For g retained rows, ten state coordinates, g-1 conditional proportions
and5g kernel ratios give6g+9 variables/10 equations. The last kernel
column and last conditional raw proportion are fixed references. Actual
auxiliary probabilities are exactly(1-parameter)*source, so retained
total is fixed to the remainder; no common raw mass escape is possible.
Kernel forcing is-P_i,last*rowProb_i,a-P_ij*(delta_ja-rowProb_i,a),
with the separate audited conditional-mass forcing. State and parameter
Jacobians are propagated through all six chronological steps.

The new wrapper validates the exact positive rational m-by6 state
certificate, probability marginals and all ten current-first centers,
then uses arbitrary valid retained indices. The helper loops over
len(K), so no hidden twelve-row assumption survives. The initial center
is a numerical guess, not an old-root identity. At the endpoint zero
rows are deleted, retained K/r frozen to positive rationals, row scaling
and probability normalization are exact, source c is retained, and the
fixed ten-state correction/phase guard runs before candidate emission.

Parent's independent150-digit1650-entry derivative check passed
08:31:42.348920–08:31:44.586626 with the recorded hashes in
[ROOT_JACOBIAN_REPLAY.json](ROOT_JACOBIAN_REPLAY.json). The state wrapper
changes source plumbing only. I created no search worker and did not
repeat the parent differentiation. Actual existence is proved separately
by the eleven-/ten-row fixed-data certificates; no six-row endpoint or
minimum count is inferred from a finite path.
