# Corrected uninterrupted SMT campaign

The corrected campaign started **2026-11-16T16:32:16.911101+00:00**. Its controller owns 36 actual worker processes, including the twenty requested real 3×3 shards. All 36 were live and solving at **16:37:42UTC**, with no SAT or UNSAT answer. The four-hour deadline is approximately **20:32:16UTC**. This is a search-status report, not a mathematical result.

An [installed-version/source audit](../z3_timeout_resume_audit/REPORT.md) found that repeated bare checks on the old tactic-backed Z3 objects restarted NLSAT's internal search. The earlier descriptions of continuing search after fifteen-minute timeouts were incorrect. Old UNKNOWN checks remain separate attempts of at most fifteen minutes; their elapsed wall time is not uninterrupted search time. The polynomial formulas and existing mathematical certificates are unaffected.

The [frozen replacement runner](../../../code/general/uninterrupted_smt_campaign.py), SHA256 `30dc003f17c1f85b51e51c1d3ae69724c83e09bbdc79a3b6a201441fe86c8249`, performs exactly one solver check per fresh worker, using the remaining campaign budget as its timeout. After a resource failure, the controller can launch a fresh process. The twenty original shards preserve their prior period/seed/box progression on such retries; later attempts can therefore have different formulas. Other controls preserve their formula and diversify seeds. SAT and UNSAT are terminal for that job; a deadline timeout is terminal. The runner never claims checkpoint/resume.

The initial 36 queries, backend choices and seeds were preserved exactly: 22 generated matrix queries were rebuilt byte-for-byte, and fourteen standalone SMT inputs were copied without changes. The [root snapshot](ROOT_SNAPSHOT.json) and independent [Agent2](AGENT2_PRELAUNCH.json), [Agent3](AGENT3_PRELAUNCH.json), and [Agent4](AGENT4_PRELAUNCH.json) audits bind all forty source/input hashes. The runtime manifest is `.work/uninterrupted-replacement-20261116-1627/manifest.json`, SHA256 `d147747fe11bcbc0262ddff028208f91bcf0b807f9ffcf42f4177bbaa954a8d5`.

| Group | Jobs | Meaning |
| --- | ---: | --- |
| Requested general real 3×3 shards | 20 | Original derived convergence exclusions and infinite-family cuts retained |
| Additional 3×3 searches | 6 | Two recurrence-only controls and four other physical periodic models |
| Two-row physical searches | 9 | Seven finite-pole models and two strict Hermite witness models |
| Abstract two-row state cone | 1 | Necessary six-word conditions; SAT does not supply a physical matrix |

Z3 is **5.4.1.0**, logic QF_NRA, with 22 default, three equality-elimination-disabled, two native NLSAT, and nine CNF-preprocessed native NLSAT jobs. Each solver is single-threaded, with a 2048MB solver memory limit and a 3072MB process address-space limit. This uses 36 search slots and reserves four verification slots within the forty-process budget authorized by the request for twenty additional searches. Inputs use exact rational polynomial constraints. Exact SAT assignments and 260-digit decimal guidance are exported; decimals are never a certificate.

The [real-worker smoke checks](ROOT_RUNNER_SMOKE.json) passed on an exact SAT fixture, an exact UNSAT fixture and a short timeout, each with one check. Before handover, all old attempt results were scanned for pending SAT/UNSAT conclusions. Sixteen old owner sessions were then stopped through their own tool handles and observed terminal with exit130. Child cleanup was independently tested, including a detached child ignoring SIGINT. The [handover receipt](ROOT_HANDOVER.json) and [launch gate](LAUNCH_GATE.json) preserve this evidence. No unrelated process was signaled. One old comparison child had already stopped on OOM at14:28:59UTC; a prior aggregate live count overstated the old campaign by one. The new campaign actually launched all36 children.

The sole search-controller tool handle is **92804**; runtime status is `.work/uninterrupted-smt-20261116-1625/status.json`. Child PIDs are namespace-local and must be controlled through their owner. The old owner handles are retired. Frozen source and manifest files must remain unchanged while loaded.

Every physical SAT answer remains a candidate until independently certified against the original algorithm and a valid positive initialization. The abstract state-cone job has weaker semantics. UNSAT remains unverified unless a separate checker verifies its proof; solver proofs are not stored. No general 3×3 or two-row convergence conclusion follows from this campaign's current status.

At **2026-11-16T17:17:00.989011+00:00**, all36 actual workers remain solving. The four jobs with resource retries are native3×3p4 (`saved_query_99938`, two OOMs), native family3×3p6 (`saved_query_95847`), the recurrence-only3×3p4 control and original shard04 (one OOM each). Every completed attempt recorded exactly one check and an explicit out-of-memory reason; 32 jobs continue their first uninterrupted check. No SAT or UNSAT answer has been returned.

The four-hour run is now complete; see the [exact completion report](COMPLETION_REPORT.md) and [per-attempt audit](COMPLETION_AUDIT.json). All36 jobs remain unresolved:18 explicit timeout UNKNOWN and18 owner budget terminations without an answer. All owned workers are confirmed terminal; no SAT/UNSAT conclusion is claimed.
