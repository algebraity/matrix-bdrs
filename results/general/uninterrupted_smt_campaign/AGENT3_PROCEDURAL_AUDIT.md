# Agent3 procedural review of the uninterrupted campaign runner

2026-11-16 UTC. The initial review below requested corrections on
snapshot `11c6824e0ab8d4e752a4698a0d064f782b8fbd378d8cc36d89576b34c2d74ddf`.
All five were fixed before freeze. The full final delta review and
immutable-input gate **PASS** on runner
`30dc003f17c1f85b51e51c1d3ae69724c83e09bbdc79a3b6a201441fe86c8249`,
manifest `d147747fe11bcbc0262ddff028208f91bcf0b807f9ffcf42f4177bbaa954a8d5`.
No solver or live-worker action was performed by Agent3.

## One-check and mathematical-scope handling

There is exactly one `solver.check()` call, inside `attempt`, with
no retry loop around it. The remaining shared monotonic campaign
budget is computed after query build, parse and backend construction.
That remaining timeout is set after the frozen factory's initial
900000ms timeout, so it replaces the short timeout for the actual
check. Expiry before checking records zero calls. No timeout answer
is retried internally or presented as preserved search state.

The original assertions are parsed and forwarded unchanged; length
and pairwise AST equality are checked after backend construction.
First-attempt raw bytes must match each declared input hash. Every
later SMT2 attempt still checks its frozen input file hash. Matrix
retries use the same audited builder with newly recorded config and
raw bytes. Resource retries deliberately may change the original
shard's period/bounds/seed using the old palette. Only the first
snapshot attempt should be described as byte-identical to that
snapshot, rather than every retry being one fixed formula.

The two frozen backend factories contain no check in `make_solver`.
Their native, CNF and QF_NRA factories receive the exact same
assertion sequence. SAT checks all original assertions under the
returned model and records exact zero-arity values, while retaining
the label `SAT_CANDIDATE_UNVERIFIED`. UNSAT remains unverified and
no solver proof is saved. Physical/original realization and abstract
state-only scope are correctly kept distinct in the candidate text.

The supervisor launches at most one registered worker per job, and
accepts at most 36 jobs. A resource-UNKNOWN retry occurs only after
the old child has exited and only while the shared budget remains.
Timeouts and other UNKNOWNs do not trigger that retry. Existing
campaign retirement and the overall host process inventory remain
the coordinator's separate owned transition; this runner alone does
not discover or stop unrelated jobs.

## Initial findings, all resolved before final source freeze

1. The `finally` block calls every forced cleanup a budget stop,
   including owner Ctrl-C and launch errors. It should record the
   actual cause and child exit codes.
2. The aggregate `status.json` can remain stale `running` with live
   workers after cleanup. Final status must agree with the zero-live
   final receipt.
3. A child killed externally or by the OOM killer can retain a
   `solving`/`building` stage while being terminal. Abnormal exits
   need an explicit process-exit error classification.
4. There is a narrow interruption window after Popen creates a child
   and before its handle is registered in `active`. Deferring an
   owner interrupt through spawn and registration closes this gap.
   A blocked signal mask must not silently remain inherited by a
   worker. Plain SIGTERM presently has no Python cleanup handler;
   the owner should specify the supported stop path or handle it.
5. Every retry's stdout file remains open in the supervisor until
   the entire campaign ends. Repeated memory/resource UNKNOWNs can
   exhaust its file descriptors. The parent log handle can be
   closed after successful Popen, because the child holds its own
   duplicated descriptor, or closed when that attempt terminates.

Cleanup otherwise targets only direct owned Popen handles, with
terminate/wait/kill rather than any broad process search. No live
handle has been stopped or tested by this audit.

The final source installs SIGINT/SIGTERM handlers which defer the
stop only around Popen plus registration and during owned cleanup.
It does not block or inherit a signal mask. Each completed attempt's
log is closed before a replacement starts. Unexpected nonterminal
process exits become `ERROR_PROCESS_EXIT`, preserving the originally
reported stage for diagnosis. Cleanup records actual owned child
exit codes, its reason and termination requests; both aggregate
`status.json` and `final.json` end with zero live workers. This
closes every requested delta without changing the initial formulas.

## Mock-only calibration

The [independent checker](../../../code/general/uninterrupted_smt_campaign/independent_agent3_check.py)
passed at 16:26:57.641561–16:26:57.666055 UTC. It statically counts
the one check site and exercises the actual frozen factory functions
with an in-memory fake Z3 interface. Six controls cover all four
backends, timeout/resource UNKNOWN, SAT, UNSAT and budget expiry,
including original assertion forwarding and replacing the short
factory timeout with the full remaining budget. See the
[receipt](AGENT3_ATTEMPT_MOCK_CHECK.json).

The same six mock-only controls were rerun on final `30dc003f` at
16:29:15.954908–16:29:15.978657 UTC. The
[final mock receipt](AGENT3_FINAL_ATTEMPT_MOCK_CHECK.json) confirms
the same one-check and remaining-timeout behavior.

These controls invoke zero real solver checks, launch zero worker
subprocesses, alter no live runtime, and restore the auditor's own
resource-limit hook. They do not test real solver search, supervisor
signals, process termination or any SAT/UNSAT statement. Final frozen
manifest and initial query snapshots passed the separate gate below.

## Final immutable-input gate

The [final receipt](AGENT3_PRELAUNCH.json) passed at
16:30:51.768590–16:30:53.416516 UTC. All 40 manifest source/input
hashes matched before and after checking. All 22 builder-generated
queries were independently rebuilt and compared byte-for-byte to
their frozen inputs and copied old current-status records. All 14
immutable SMT inputs were compared to their original input bytes.
All 36 recorded seeds, backends, variable counts, assertion counts
and forwarded assertion AST sequences matched. Exactly 20 jobs are
the original requested shards; the shared budget is 14400 seconds.

The real Z3 `Solver.check` method was replaced by an exception guard
for this construction-only audit, and the guard was never invoked.
No worker subprocess or real solver check was launched. The parent
owns its separate real smoke tests, old-result scan, old-handle
cleanup and final gate opening. In particular a previously terminal
resource-UNKNOWN comparison is a fresh replacement attempt, not an
extra old live process. No checked solver answer or mathematical
convergence/periodic-existence conclusion follows from this gate.
