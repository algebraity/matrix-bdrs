# Positive 11-row six-column counterexample

Root, **2026-11-16 09:00 UTC**. A positive
11×6 input with selected positive rational probability row marginals
and uniform column marginals c=(1/6,...,1/6) has a valid positive
auxiliary start whose actual matrix tail has six distinct phases and
least period6. This is an analytic, directed-interval-certified failure;
the new concrete root/literal Lean binding remains pending. The generic
original-realization Lean theorem is complete and independently rebuilt.
No minimum row count is claimed.

The [full root/phase/original-start proof](../../../proofs/11x6/remove_small_block_row_six_cycle/PROOF.md)
uses the [frozen certificate](interval_certificate.json), SHA256
`38b5d808418ac8d87e9668477e28228a7c57c515d087a17dae5ba4d5feb86849`. It fixes all66 kernel
entries, all11 row probabilities and six column probabilities as
positive rationals. Ten positive current/previous state coordinates vary
in a relative cube of radius10^−20. Exact rational preconditioner
nonsingularity, interval contraction below1/2 and strict self-map
inclusion prove one exact periodic point. All15 normalized direction
phase pairs are interval-separated.

The actual original input is **M=K diag(current_root)** and the positive
auxiliary start is **current_root/previous_root**. The full
[general realization](../../../proofs/general/projective_cycle_realization/VERIFICATION.md)
proves every original update, distinct matrix phases and least tail
period6. Its [fresh independent rebuild](../../general/projective_cycle_realization/ROOT_REBUILD.json)
passed08:28:17.035083 UTC, all9 frozen source hashes matching. The new
matrix and start are root-dependent real quantities; rationality of the
fixed kernel and marginals does not make them rational.

The [row-deletion driver](../../../code/general/remove_rows_flexible_kernel.py)
uses the audited conditional-mass/live-kernel model. Every discarded
actual probability is prescribed as1−t times its source probability;
the retained total is fixed to the remainder. Conditional proportions
and five kernel ratios per retained row can change. The final discarded
probability is exactly zero at t=1. Discarded rows are then removed,
positive kernel/probabilities are frozen rational and normalized exactly,
and a fixed ten-state correction must succeed before a candidate is
emitted. There is no hidden extra row and no raw common-scale deletion
inference.

Search started **2026-11-16T08:36:23.596522+00:00**, and the fixed-rational endpoint
candidate was obtained **2026-11-16T08:47:37.014065+00:00**. It used75
variables,10 period-six equations,150 decimal digits,100 residual digits,
up to300 adaptive attempts and80 damped Newton iterations per correction.
The certificate ran **2026-11-16T08:48:07.386340+00:00–2026-11-16T08:48:07.934640+00:00** with
mpmath1.4.1 and250 directed decimal digits,10 variables/10 equations.
No SMT solver or solver assertions are used.

Root's two distinct replay implementations both pass:
[raw quotient](ROOT_QUOTIENT_REPLAY.json) and
[posterior monodromy](ROOT_POSTERIOR_REPLAY.json). Exact rational
[matrix checks](AGENT2_EXACT_MATRIX_CHECK.json) prove rank6 and all55 row pairs
nonproportional. Positive input-column recentering preserves both
properties. Independent teammate checks: [AGENT2_RAW_REPLAY.json](AGENT2_RAW_REPLAY.json), [AGENT2_POSTERIOR_REPLAY.json](AGENT2_POSTERIOR_REPLAY.json), [AGENT4_RAW_REPLAY.json](AGENT4_RAW_REPLAY.json), [AGENT4_POSTERIOR_REPLAY.json](AGENT4_POSTERIOR_REPLAY.json), [AGENT4_EXACT_DATA_CHECK.json](AGENT4_EXACT_DATA_CHECK.json), [AGENT4_AUDIT.md](AGENT4_AUDIT.md).

This root differs from every preceding seed-center, compact and state
root; no prior stability or openness result is transferred. Exact
positive row/column subdivisions give analytic extensions to every
m≥11,n≥6. This does not reduce the row count of the separately
certified five-column examples. Uniform row marginals, attracting
failure and a full concrete Lean theorem are not asserted.

```sh
python code/general/periodic_state_interval/check.py results/11x6/remove_small_block_row_six_cycle/interval_certificate.json --dps 250
python code/general/periodic_state_interval/check_posterior.py results/11x6/remove_small_block_row_six_cycle/interval_certificate.json --dps 250
```
