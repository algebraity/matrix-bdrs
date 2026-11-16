# Agent2 full compact uniform-replication audit

**2026-11-16 10:26–10:33 UTC — full proof/source/packet audit: PASS.**
Read all three sections of
[PROOF.md](../../../proofs/mxn/compact_uniform_replication/PROOF.md),
the complete compressed checker and the immutable witness. No
expanded huge matrix or unknown real trajectory was evaluated.

The original initialization is correct: raw copies use the same
input row and auxiliary start. Their first row multiplier is the
source multiplier divided by k_i; the first column multiplier
agrees. From time1 onward each matrix row is X_i/k_i and the
subsequent row multiplier equals the source multiplier. The
auxiliary updates agree at every time. The proof explicitly
distinguishes these first and later updates. Finite linear lift
and aggregation preserve phase equality, least tail period and
convergence in both directions. Six distinct actual source phases
therefore give valid original nonconvergence for the copied input.

The independent
[gcd-normal-form auditor](../../../code/mxn/compact_uniform_replication/independent_count_audit.py)
imports no production module and reconstructs the exact counts by
the independently audited integer mass data. It checks minimality
of the common denominator by gcd, positivity, sum N, exact source
r_i=k_i/N, every physical representative/c value, all packet hashes,
uniform masses and congruences. Replay
**10:33:18.190095–10:33:18.235133 UTC** is in
[AGENT2_REPLAY.json](AGENT2_REPLAY.json).

The53-,54- and52-digit row counts are respectively1 mod6,5 mod6
and2 mod5, so each is coprime to its column count. Both prescribed
marginals are exactly uniform. The old optimized integer packet
`00413112a80e99836267f152c938f496b82036963df32ae330392145b59e433b`
was hash-guarded and not changed. The new witness90792251 is a
different real-root input definition, not an integer-entry packet.

Replication retains the source row-direction set and full column
rank. It preserves every input cross-ratio exactly; positive source
column recentering also preserves it. The finite source contrast
bounds204/179/151 were separately checked. The copied matrix has
repeated rows and no all-distinct-row claim. Actual representative
M=K diag(x0) and start x0/x5 depend on the proved real root; neither
is falsely labeled rational or integer. Positive multiples hN use
the same argument, with counts hk_i and mass1/(hN).

This is exact finite count arithmetic plus a complete analytic
original-update identity using fully proved source roots. No new
solver/search, interval library, numerical endpoint, small uniform
row count, effective eventual threshold, stability or full literal
large-N Lean instantiation is inferred from the packet alone.
