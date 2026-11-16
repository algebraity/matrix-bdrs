# Mathematical configuration and input-preservation audit

Agent2, 2026-11-16 UTC. **PASS** for immutable manifest
`d147747fe11bcbc0262ddff028208f91bcf0b807f9ffcf42f4177bbaa954a8d5`
and runner
`30dc003f17c1f85b51e51c1d3ae69724c83e09bbdc79a3b6a201441fe86c8249`.
The [independent receipt](AGENT2_PRELAUNCH.json) passed at
16:29:24.376729–16:29:25.560866 UTC. I read the entire new runner,
both unchanged backend factories, the frozen mathematical builder,
the manifest and the old-status snapshot binding. This audit ran zero
solver checks, launched zero worker processes and touched no live job.

All twenty originally requested general-real three-by-three shard
configurations match their saved current configurations exactly.
Rebuilding their assertions with the unchanged mathematical builder
reproduced each original query byte hash. Worker index, period,
subfamily, encoding, marginal restrictions, finite bounds, rank-two
flag, optional pair-product flag and initial seed are preserved. Their
default QF_NRA backend matches the prior builder's backend. In particular
the rank-two shard is retained; no full-rank restriction was silently
added.

The two recurrence-only controls were independently rebuilt and also
match their recorded bytes. They retain `include_cuts=False`, with zero
derived exclusions. The previously terminal resource-UNKNOWN control
remains a resource retry, not a recovered uninterrupted old search.
All fourteen saved SMT inputs were compared byte for byte against their
old source paths. Their individual backend and initial seed match the
saved status. These include complete free-word Stieltjes models, strict
Hermite sufficient models and the abstract necessary state cone; those
different mathematical scopes remain explicit.

Every query's assertion and variable counts match the manifest. Every
listed source and input hash matches, both before and after regeneration.
The runner forwards all parsed assertions to the unchanged factories,
then checks ordered AST identity. No new amplitude cut or other new
mathematical condition was introduced.

There is exactly one check site in `attempt`, outside any loop. The
worker replaces the factory's short timeout with the shared deadline's
remaining time after construction. A resource retry uses a fresh worker
and solver only after the previous process has actually exited.
Original-shard later retries follow the old palette/seed/bound formulas;
108 finite retry controls matched them. Generic saved inputs keep their
bytes and vary only the retry seed. These later regenerated shard queries
are not described as byte-identical to the first snapshot.

The runner retains exact model evaluation plus the unverified SAT
candidate label, and unverified UNSAT without a stored solver proof.
Neither the new scheduling nor this audit establishes a feasible
physical orbit, a checked UNSAT theorem, or convergence. Old-job
retirement, global host concurrency and the actual final opening of the
new gate remain the coordinator's responsibility.
