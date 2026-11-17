# Four-hour small-shape SMT campaign completed without a verdict

The controller started **2026-11-16T16:32:16.911101+00:00** and recorded all36
owned workers terminal at **2026-11-16T20:32:23.020376+00:00**. Root's owned tool
handle92804 completed with exit0 and was consumed. No SAT or UNSAT answer
was produced by any attempt. This is an unresolved finite search outcome,
not a convergence theorem or a proof that counterexamples do not exist.

Of the final36 solver calls, **18 returned explicit timeout UNKNOWN**
and exited0. The other **18 had not returned an answer** when the
controller's five-second deadline grace ended; the controller terminated
its own children with SIGTERM, observed exit−15 and reaped them. Their
last status files can still say solving, but the authoritative owner
[final snapshot](FINAL_RUNTIME_SNAPSHOT.json) records them terminal.
They are not relabeled as solver-returned UNKNOWN or UNSAT.

There were **60 fresh attempts**, including
**24 resource retries**. Every attempted process performed
one check. All completed resource retries reported an explicit memory
failure; they were fresh processes using the remaining shared budget,
with the documented shard progression where applicable. No timeout was
resumed, and elapsed time across retries is not uninterrupted search time.
The [completion audit](COMPLETION_AUDIT.json) records every attempt's
formula hash, dimensions, check count, reason and timing. All frozen
source hashes and all36 initial input hashes still match the original
manifest. No source, input or in-progress query was altered for this audit.

The portfolio was the original20 requested real3×3 shards, six additional
3×3 queries, nine physical two-row queries and one abstract necessary
state cone. It used Z3**5.4.1.0**, exact rational QF_NRA constraints,
single-threaded solvers with2048MB solver/3072MB process limits and a
shared14400-second budget. Per-job variable/assertion counts and final
periods are in the audit; resource-retried original shards may change
formula according to their already frozen progression. The abstract
cone has no standalone physical-matrix witness interpretation.

The distinct one-worker reciprocal2×3 anti-eight campaign remains live
under its own owner11256 and unchanged input. Its physical family is now
covered analytically by the all-start theorem, but its formal and
literal-applicability gates remain distinct from an actual solver result.
No replacement period-by-period campaign is launched here. The ongoing
research objective remains direct convergence proofs or certified
failures for2×n,3×3,3×n andm×3.
