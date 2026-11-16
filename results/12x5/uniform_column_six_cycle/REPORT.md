# Positive twelve-by-five failure with uniform column marginals

Root, **2026-11-16 08:40 UTC**. **Certified nonconvergence at12×5**:
positive rational probability row marginals, uniform column marginals
c=(1/5,1/5,1/5,1/5,1/5), a positive actual input of full column rank5,
twelve pairwise nonproportional rows, and a valid positive auxiliary
start whose actual matrix tail has six distinct phases and least period6.
Six columns are therefore not necessary for failure. The exact input
and start depend on a real root; they are not asserted rational.

The [complete shape-specific proof](../../../proofs/12x5/uniform_column_six_cycle/PROOF.md)
applies the independently audited directed state-root certificate and
the [fully formal general original realization](../../../proofs/general/projective_cycle_realization/VERIFICATION.md).
That generic Lean chain passed a fresh independent rebuild at
**08:28:17.035083 UTC**, all9 frozen source hashes matching.
The new concrete eight-state root/literal binding is **not yet fully
Lean-certified**. Its analytic interval/original-start proof and several
independent replays are complete.
A [different compact uniform-column model](../compact_state_six_cycle/REPORT.md)
now has a complete independently rebuilt Lean theorem; its fixed data
are not identified with this packet.

The [frozen packet](interval_certificate.json), SHA256
`5b62680cf3ee741a3dc7f6ee309f63b3120498500b0431ed7f3fffaa07954a7f`,
specifies all60 positive rational kernel entries,12 rational row
marginals,5 rational column marginals,8 rational positive state centers
and a rational8-by-8 preconditioner. It proves a unique exact root in
a relative state cube of radius10^−20, with strict preconditioned
contraction below1/2 and strict self-map inclusion. All15 pairs of
normalized current directions have interval differences excluding zero.
The actual input is `M=K diag(current_root)` and the positive auxiliary
start is `current_root/previous_root`.

The search let individual row masses and kernel ratios vary while two
physical columns merged. Its69-variable/10-equation path used150 digits
and100 residual digits, started **08:29:51.556353 UTC**, and reached an
exact duplicate-column endpoint and fixed-rational five-column
correction at **08:30:24.139370 UTC**. The endpoint column gap was zero.
The [search report](../physical_column_merge/REPORT.md) and its source
audits explain that model. The certificate holds its final rational K,r,c
fixed; the old twelve-by-six root is not transferred to it.

Certification used mpmath1.4.1 and250 decimal directed interval digits,
**08:32:26.063345–08:32:26.426813 UTC**. There are8 period-six state
unknowns and8 equations. No SMT solver or solver assertions are used.

| Independent check | Evidence |
| --- | --- |
| Root direct quotient derivatives | [250-digit replay](ROOT_QUOTIENT_REPLAY.json) |
| Root posterior monodromy | [different implementation](ROOT_POSTERIOR_REPLAY.json) |
| Agent2, both implementations | [quotient](AGENT2_QUOTIENT_REPLAY.json), [posterior](AGENT2_POSTERIOR_REPLAY.json) |
| Agent4, both implementations and exact data binding | [raw](AGENT4_RAW_REPLAY.json), [posterior](AGENT4_POSTERIOR_REPLAY.json), [full audit](AGENT4_AUDIT.md) |
| Independent exact kernel rank and row directions | [root](ROOT_EXACT_MATRIX_CHECK.json), [Agent2](AGENT2_EXACT_MATRIX_CHECK.json), [Agent4](AGENT4_EXACT_DATA_CHECK.json) |

Exact rational kernel checks establish rank5 and all66 row pairs
nonproportional. Positive root-dependent column scaling preserves these
properties in M. Agent2 also bounds the largest cross-ratio strictly
between2^150 and2^151; this example does not improve the earlier2^64
six-column bound. Row marginals are selected and nonuniform.

The shape proof gives analytic positive row/column subdivisions for
every m≥12,n≥5; the new general family has no claimed complete literal
Lean binding. Attraction, positive-measure bad starts, robustness,
smaller failing shapes and a rational/integer actual witness remain
separate questions. The weighted-column packet and the new compact
formalization model have different fixed data and are not identified
with this root.

Replay without guidance or a solver:

```sh
python code/general/periodic_state_interval/check.py results/12x5/uniform_column_six_cycle/interval_certificate.json --dps 250
python code/general/periodic_state_interval/check_posterior.py results/12x5/uniform_column_six_cycle/interval_certificate.json --dps 250
```
