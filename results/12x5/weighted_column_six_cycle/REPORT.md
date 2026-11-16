# Positive twelve-by-five failure with weighted column marginals

Root, **2026-11-16 08:40 UTC**. **Certified nonconvergence at12×5**
with c=(1/6,1/6,1/6,1/6,1/3), selected positive rational probability
row marginals, rank5, twelve distinct actual row directions, and a
valid positive start producing six pairwise distinct actual matrix
phases of least tail period6. The actual input and start depend on an
unknown real state root. This packet differs from the separately
certified uniform-column and compact twelve-by-five models.

The [complete proof](../../../proofs/12x5/weighted_column_six_cycle/PROOF.md)
combines an exact directed root/phase certificate with the independently
rebuilt [general original realization](../../../proofs/general/projective_cycle_realization/VERIFICATION.md).
The generic Lean bridge is complete; this concrete root/literal binding
still has full Lean work pending. Several independent numerical
certificate replays and complete analytic original-start audits passed.
A [different compact uniform-column model](../compact_state_six_cycle/REPORT.md)
now has a complete independently rebuilt Lean theorem. It does not
replace or identify the weighted data here.

The [frozen certificate](interval_certificate.json), SHA256
`b92fa32d8b32ed86c180405e70aea50441861055db3f4acc58922c052f4e4fba`,
fixes all60 kernel entries,12 row probabilities and5 column probabilities
as positive rationals. Eight positive current/previous coordinates vary
in a relative cube of radius10^−20. A nonsingular rational8-by-8
preconditioner, interval contraction below1/2 and strict self-map
inclusion prove one exact root. All15 direction-phase pairs are
interval-separated. With the certified current and previous vectors,
the actual original input and auxiliary start are
`M=K diag(current_root)` and `v=current_root/previous_root`.

The physical column-merging path started
**08:29:51.571941 UTC** and reached its exact duplicate-column endpoint
and fixed-rational correction at **08:30:24.498037 UTC**. It used69
variables,10 period equations,150 digits and100 residual digits.
Certification ran **08:32:26.064160–08:32:26.450717 UTC**, using mpmath1.4.1,
250 directed decimal digits,8 state unknowns and8 equations. No SMT
solver or solver assertions are used. Source model/provenance are
explained in the [search report](../physical_column_merge/REPORT.md).

Root's [quotient](ROOT_QUOTIENT_REPLAY.json) and
[posterior](ROOT_POSTERIOR_REPLAY.json) implementations both pass.
Agent2 independently passes [both](AGENT2_QUOTIENT_REPLAY.json)
[implementations](AGENT2_POSTERIOR_REPLAY.json), as does Agent4:
[raw](AGENT4_RAW_REPLAY.json), [posterior](AGENT4_POSTERIOR_REPLAY.json),
[full data/original-start audit](AGENT4_AUDIT.md).
Exact rank5 and all66 nonproportional row pairs are checked independently
by [root](ROOT_EXACT_MATRIX_CHECK.json),
[Agent2](AGENT2_EXACT_MATRIX_CHECK.json) and
[Agent4](AGENT4_EXACT_DATA_CHECK.json). These properties carry to the
actual input by positive column scaling. Its largest cross-ratio is
strictly between2^150 and2^151 by Agent2's exact calculation.

The proof also supplies analytic row/column lifts for every m≥12,n≥5.
In particular, splitting the last mass1/3 column into two proportional
copies of mass1/6 gives a positive12×6 failure with uniform column
marginals and ordinary rank5. Thus full column rank6 and six genuinely
different column directions are unnecessary for failure on six literal
columns. This is a new lift of this weighted packet, not an identity
with an older six-column witness. No new uniform-row, stability,
openness, minimal-size or rational actual-input/start claim is made.

```sh
python code/general/periodic_state_interval/check.py results/12x5/weighted_column_six_cycle/interval_certificate.json --dps 250
python code/general/periodic_state_interval/check_posterior.py results/12x5/weighted_column_six_cycle/interval_certificate.json --dps 250
```
