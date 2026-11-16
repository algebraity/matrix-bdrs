# Procedural source audit of uninterrupted SMT attempts

Agent4, 2026-11-16 UTC. The complete final driver source and the two
unchanged backend factories have been read. Full source/procedural and
36-job prelaunch **PASS** at final driver SHA256
`30dc003f17c1f85b51e51c1d3ae69724c83e09bbdc79a3b6a201441fe86c8249`.
The final immutable manifest binding is detailed below. The coordinator
alone decides and performs production process replacement and gating.

The supervisor creates an empty runtime and waits for its audit gate
before starting any child. The gate binds the manifest digest and every
listed source/input digest. Each worker repeats this verification. At
most 36 unique named job slots are allowed. A replacement in a slot is
created only after the previous `Popen.poll()` reports its actual exit;
the supervisor does not equate a status-file update with process death.

Each worker constructs or reads the immutable query, parses every
assertion, and forwards the assertion ASTs without a filter or rewrite
to the selected frozen backend factory. Retry zero must reproduce the
recorded initial byte hash and assertion count. The actual factory
selection uses the legacy native factory only for `native_nlsat`; the
CNF factory handles `native_nlsat_cnf` and the unchanged default/no-
elimination branches. The factories add every parsed assertion and
the driver independently checks exact AST identity afterwards.

There is exactly one `solver.check()` call in the worker, outside any
loop. Its timeout is overwritten after construction with the common
campaign deadline's remaining milliseconds. An already exhausted
budget runs no check. Thus factory defaults of 15 minutes do not cause
a hidden timeout retry. This fixes the implementation issue documented
in the separate Z3 timeout-resume audit; no retained NLSAT search state
is claimed. A resource/memory UNKNOWN may start a fresh process and
solver with its own remaining budget. Timeout, SAT, UNSAT and other
UNKNOWN results end that job slot. Original shard retries retain the
old period/seed/box formula; generic immutable inputs vary only seed.

SAT assignments are evaluated against every original parsed assertion
before being labelled an unverified candidate. The original scope is
retained, including abstract necessary state cones versus sufficient
physical witness models. An UNSAT is explicitly unverified, with no
independently checked solver proof. These are operational result labels,
not new mathematical conclusions.

The supervisor owns only handles it created. On budget expiry, exception
or interrupt it terminates those remaining children, waits, escalates
to kill if necessary and reaps them. Its final receipt includes observed
exit codes and whether cleanup requested termination. Thread environment
limits, the 3-GiB address-space limit and the factories' 2048-MiB solver
limits have been checked. Coordination with older workers remains the
parent's responsibility; this audit stopped or changed none of them.

The separate [finite mock auditor](../../../code/general/uninterrupted_smt_campaign_audit/check_procedure.py)
imports no actual Z3 module and launches no actual child. Its
[earlier receipt](AGENT4_PROCEDURE_CHECK.json) passed at
16:25:44.035215–16:25:44.084996 UTC. It covers all 12 worker result
branches across generated/read queries, exact single-check forwarding,
gate-before-launch, observed-exit resource replacement, a 36-slot batch,
budget cleanup and interrupt TERM-to-KILL cleanup. All fake children
were reaped, and the original retry formula and seed-only generic retry
were independently checked. The first local mock run needed its fake
`Popen` object to expose the driver's newly added `returncode` field;
the corrected mock passed. This was no production failure or source fix.

The final lifecycle delta was separately read in full: per-attempt logs
close on exit; an unexpected exit with stale nonterminal status becomes
`ERROR_PROCESS_EXIT`; final status records zero actual workers and exit
codes; owner SIGINT/SIGTERM is deferred across Popen/handle registration
and cleanup, then previous signal handlers are restored. The
[final mock receipt](AGENT4_FINAL_PROCEDURE_CHECK.json) passed at
16:27:46.604805–16:27:46.660770 UTC, adding an owner SIGTERM arriving
inside Popen before its returned handle is registered. That child was
registered, terminated, killed when the mock ignored termination, and
reaped. The actual driver was never executed against a production runtime.

The [independent manifest auditor](../../../code/general/uninterrupted_smt_campaign_audit/check_manifest.py)
then read the manifest once, checked all 40 code/input hashes, rebuilt
all 22 matrix queries with the frozen builder, matched all 14 copied
SMT inputs to their saved original source bytes, verified the preserved
configurations/seeds/backends, recounted every variable and assertion,
and forwarded all ASTs through the real frozen backend factories. It
called **no solver check** and launched **no process**. Its
[prelaunch receipt](AGENT4_PRELAUNCH.json) passed at
16:28:46.842344–16:28:49.984767 UTC. Manifest SHA256 is
`d147747fe11bcbc0262ddff028208f91bcf0b807f9ffcf42f4177bbaa954a8d5`.
The portfolio has 20 original matrix shards, two recurrence-only matrix
controls and 14 other immutable queries, using 22 default, three
no-elimination, two native and nine native-CNF backends. The common
budget is 14,400 seconds. All distinctions between abstract necessary
models and sufficient physical models remain intact.

The first local manifest-auditor run required a variable-count field in
older generic receipts that those receipts never recorded. The auditor
was corrected to compare that field when present and independently
recount the parsed variables in every case. All 36 independent recounts
match the new manifest. No query or campaign source was changed.

The initial snapshot is a preserved recorded configuration, not a claim
that all older workers still had that configuration at replacement time.
In particular, the second recurrence-only control had already ended in
a recorded resource UNKNOWN; this fresh job is not counted as a formerly
live process. Root owns and records the actual handle inventory.

No existing running driver, input, worker, timeout or query was edited
or launched by Agent4. The finite mock audit supplies procedural controls;
the read source remains the basis for general control-flow conclusions.
