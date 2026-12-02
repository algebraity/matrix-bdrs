# Explicit analytic global convergence for an independent 3×3 box

Completed UTC: 2026-11-17T03:14:59.691441+00:00. **Complete analytic and Lean theorem, with all full
source gates and two independent canonical clean builds.**

For

    K(d) = [[1+d0, 11/2, 10],
            [11/2, 11/2+d1, 11/2],
            [10, 11/2, 1+d2]],
    0 <= each independent di <= 2^(-24),

every positive original auxiliary initialization converges for the SAME
original matrix K(d), with both uniform target margins C/3 at arbitrary
C>0. The limit has positive row and column scaling factors. The theorem
has no entry, scalar-convergence, local-stability, work-budget, rank,
interval-checker or asymptotic premise.

The principal declaration is
`BDRS.CalibrationTerminal.explicit_diagonal_original_converges` in
[TerminalFiniteEntry.lean](../../../lean/general/finite_iterate_convergence_certificate/terminal_entry/TerminalFiniteEntry.lean).
The [analytic proof](../../../proofs/general/finite_iterate_convergence_certificate/EXPLICIT_DIAGONAL_ENTRY.md)
and [formal verification explanation](../../../proofs/general/finite_iterate_convergence_certificate/TERMINAL_ENTRY_VERIFICATION.md)
retain the full physical scope.

Every positive pair enters the full four-coordinate signed absorber in
two updates. Exact quotient identities, actual monotonicity, positive
polynomial bounds and full residual/parameter comparisons give a nested
whole-state envelope. After 160 TWO-step blocks every state of the
absorber lies in the literal invariant profile basin
[10000/10001,10001/10000]^4. The safe global entry bound is322 updates.
The actual local map has two-step contraction15/16; its larger local
parameter cap2^-15 is derived separately. These are entry bounds,
not finite-time convergence or a bound on orbit periods. The complete
infinite original history and both original margins follow from the
actual chart/cumulative-profile/original-matrix bridge.

The frozen [source manifest](TERMINAL_ENTRY_LEAN_SOURCE_MANIFEST.json),
SHA `9c9901e6d3be7fdbafd4e775415dc01393e5f47b1865d91ec4b651f9df8dab09`,
contains153 files,20 new bodies/2,253 lines,142 ordered Lean modules,
205 actual local import edges and14 named top declarations. Root,
Agent2 and Agent4 read every new body in full and verified its semantics.
The canonical driver and all inherited132/20/26 source packages match.

One Agent3 canonical build from an empty project cache ran
03:00:06.941612–03:09:49.740021 UTC, actual exit0. One independent root
canonical build from a separate empty project cache ran
03:02:24.001798–03:11:46.877822 UTC, actual exit0. All142 ordered
compiler exits are zero and all objects are nonempty; all153 main and
both copied source sets match. Both logs are byte-identical,
SHA `0a5c8c30364a382433eb3c3fe549c76e0a1f38df7edaf7a03dc56aca8f3d8405`.
Each has379 raw axiom reports/377 unique names; the difference is exactly
two inherited chord-projection reports printed twice. All14 named tops
use exactly `propext`, `Classical.choice` and `Quot.sound`.
[Final gates](ROOT_TERMINAL_ENTRY_FINAL_GATES.json) and the separate
[root](ROOT_TERMINAL_ENTRY_LEAN_REBUILD.json) and
[Agent3](AGENT3_TERMINAL_ENTRY_LEAN_REBUILD.json) rebuild receipts contain
the evidence. No compiler was rerun to reconcile the counts.

The independently replayed [interval certificate](VERTEX_INTERVAL_FINAL_GATES.json)
covers the larger independent2^-20 box and gives safe114-step entry.
That numerical certificate uses its own reviewed exact enclosure and
independent unrounded-Fraction replay. It is separate from this analytic
Lean proof: no Python PASS/hash/trace is a premise here, and this Lean
closure does not yet certify the production evaluator or the2^-20 radius.

This makes part of the completed qualitative rank-two-neighborhood
convergence theorem explicit. It does not settle arbitrary positive3×3,
3×n or m×3 convergence. The original research goal remains active.
No further README edit was made.
