# Generic positive-state cycle certification

Root, **2026-11-16 08:23 UTC**. The new tools certify arbitrary positive
normalized current/previous period points at fixed rational kernels and
probability marginals. They are intended for the unrestricted six-row
and physical column-reduction searches. They subsequently certified
the [uniform](../../12x5/uniform_column_six_cycle/REPORT.md) and
[weighted](../../12x5/weighted_column_six_cycle/REPORT.md) twelve-by-five
endpoints. No six-row endpoint is asserted. The validation below is a
separate twelve-by-six model.

The [full conditional proof](../../../proofs/general/periodic_state_interval/PROOF.md)
shows why exact rational preconditioner nonsingularity, a directed
contraction bound and strict self-map inclusion prove one genuine
positive period point. Each checker also verifies that every pair of
normalized current phases is distinct. The
[general original realization](../../../proofs/general/projective_cycle_realization/PROOF.md)
then gives the actual positive input `M=K diag(current_root)` and valid
auxiliary start `current_root/previous_root`, with least actual matrix
tail period equal to the certified period. The general original
realization now has a complete independently rebuilt
[Lean chain](../projective_cycle_realization/ROOT_REBUILD.json).
Full concrete root/literal Lean binding is separate; this report does not equate a numerical replay
with a completed Lean theorem.

The [generator](../../../code/general/periodic_state_interval/certify.py)
refines guidance at the fixed rational kernel and marginals. It estimates
a rational inverse from the chronological logarithmic monodromy. Only
the exported rational values and outward interval checks support the
certificate. The [raw-quotient checker](../../../code/general/periodic_state_interval/check.py)
uses direct rational forward derivatives. An independent
[posterior-monodromy checker](../../../code/general/periodic_state_interval/check_posterior.py)
uses a different derivative formula and imports neither search code nor
the first checker. Its logarithmic derivatives are rational expressions;
there is no interval logarithm or exponential in either replay.

The [validation packet](VALIDATION12_certificate.json), SHA256
`6dbedb74f91691e3a97afefca854daabc709b8658b2366a9ad5717048bc8932d`,
fixes the positive rational row-normalized seed centers and normalized
center masses of the original twelve-row interval model. It varies the
ten positive state coordinates instead of varying seeds and masses.
The exact root certified here is **not identified with** that original
unknown seed-parameter root or with the complete compact-model Lean
root. Its original matrix and start depend on the new state root.

Generation ran **08:20:15.698580–08:20:16.276703 UTC**, using mpmath1.4.1,
250 decimal directed digits, ten state variables, ten period-six
equations, a relative state cube of radius10^−20 and an exact rational
10-by-10 preconditioner. No SMT solver or solver assertions are used.
Both implementations independently prove strict contraction below1/2,
strict self-map inclusion, positive state boxes and all15 phase-pair
separations:

| Replay | UTC start–stop | Record |
| --- | --- | --- |
| Root raw quotient | 08:21:42.543070–08:21:42.936598 | [result](ROOT_VALIDATION12_QUOTIENT_REPLAY.json) |
| Root posterior monodromy | 08:21:42.536067–08:21:42.797478 | [result](ROOT_VALIDATION12_POSTERIOR_REPLAY.json) |
| Agent4 raw quotient | 08:21:43.598535–08:21:43.979122 | [result](AGENT4_VALIDATION12_REPLAY.json) |

Agent4 independently read the full initial checker and generator and
reported their mathematical audit PASS. Additional source/audit records
retain their exact scope and hashes. No old source certificate is
transferred to this new root.

Replay without any numerical search:

```sh
python code/general/periodic_state_interval/check.py results/general/periodic_state_interval/VALIDATION12_certificate.json --dps 250
python code/general/periodic_state_interval/check_posterior.py results/general/periodic_state_interval/VALIDATION12_certificate.json --dps 250
```
