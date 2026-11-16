# Lean binding audit: 30×6 real-seed six-cycle models

Recorded **2026-11-16 03:40:20 UTC** by Agent 3. The canonical full-source rebuild started
2026-11-16 03:35:29 UTC and was observed completed with exit 0 by
2026-11-16 03:39:20 UTC. Lean 4.35.0 (commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc), one thread per module.
Only standard axioms `propext`, `Classical.choice`, `Quot.sound` were printed.

Both [the literal interval model](../../../lean/30x6/seed_parameter_six_cycle/Certificate30.lean)
and [the distinct rounded rational model](../../../lean/30x6/seed_parameter_six_cycle/RationalNewton30.lean)
compile. Each exact positive residual zero, or zero in its declared positive
box, implies a positive actual 30×6 original BDRS input, positive unit-total
marginals and auxiliary initialization, exactly six distinct tail phases and
nonconvergence. Arbitrary real seed entries are permitted. The general
[semantic verification](../../../proofs/mx6/seed_parameter_six_cycle/VERIFICATION.md)
describes every construction and assumption.

The interval and rounded rational data define two separate nearby models.
Root existence and pairwise row separation remain outside these Lean
implications. The separate directed-interval and exact-rational checkers,
analytic bounds and independent audits retain their stated status. No SMT
query is performed by this Lean check (variables/assertions/precision: N/A).
The interval certificate reports its own six-variable precision and box.

Replay: `bash code/mx6/seed_parameter_six_cycle/check_lean.sh 30`.
See [the analytic proof](../../../proofs/30x6/seed_parameter_six_cycle/PROOF.md),
[interval data](interval_certificate.json), [rational Newton data](rational_newton_certificate.json)
and [source fingerprints](source_fingerprints.json).

## Compact-model completion

The separate compact rational30 model now has complete Lean root existence, original six-cycle/nonconvergence and same-root30 distinct actual input rows. See [LEAN_ROOT_AUDIT.md](LEAN_ROOT_AUDIT.md), recorded2026-11-16 04:51:26 UTC. Original interval-root identity remains separately scoped.
