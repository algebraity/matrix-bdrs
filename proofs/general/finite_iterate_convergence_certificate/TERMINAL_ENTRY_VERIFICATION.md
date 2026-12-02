# Actual local basin and explicit analytic entry: verification

The frozen implementation is the literal positive matrix

```
K(d) = [[1+d0, 11/2, 10],
        [11/2, 11/2+d1, 11/2],
        [10, 11/2, 1+d2]].
```

The main top is `BDRS.CalibrationTerminal.explicit_diagonal_original_converges`
in [TerminalFiniteEntry.lean](../../../lean/general/finite_iterate_convergence_certificate/terminal_entry/TerminalFiniteEntry.lean).
It quantifies three independent real increments `0 ≤ di ≤ 2⁻²⁴`, every
positive original auxiliary start and every common target total `C > 0`.
It concludes convergence of the same original matrix history to positive
row/column factors of the same `K(d)`, with both original uniform margins
`C/3`. There is no supplied local stability, entry, scalar limit, factorization,
energy budget or interval-checker premise.

The local cap `2⁻¹⁵` has a separate meaning. All physical derivatives,
center drift, invariance of the literal profile interval
`[10000/10001,10001/10000]⁴`, and two-step contraction `15/16` are derived
for that larger local cap. The new analytic layer proves entry after at most
320 signed updates from the full signed absorber, or 322 updates from any
physical pair, only for the declared global cap `2⁻²⁴`. These are safe
projective entry bounds, not first hitting times or times of exact balance.

The proof retains both signed residuals and the same fixed independent
parameters throughout. Its base physical quotient and derivative signs are
proved from the literal finite graph. Exact polynomial identities give the
global reference budget; positive finite-sum comparisons pay residual and
parameter errors. A nested two-step envelope and exact finite rational power
bounds then discharge the entry hypothesis of the original-completion helper.

The complete before-code routes were independently reviewed before use:
[the local/semantic route](FORMAL_TERMINAL_ENTRY_ROUTE.md),
[the analytic-entry addendum](FORMAL_EXPLICIT_DIAGONAL_ENTRY_ROUTE.md), and
[the shorter finite derivative identities](BASE_QUOTIENT_DERIVATIVE_ADDENDUM.md).
Their authoritative final gate receipts are in the matching results directory.
The analytic entry source is [EXPLICIT_DIAGONAL_ENTRY.md](EXPLICIT_DIAGONAL_ENTRY.md).

The frozen [source manifest](../../../results/general/finite_iterate_convergence_certificate/TERMINAL_ENTRY_LEAN_SOURCE_MANIFEST.json)
has SHA `9c9901e6d3be7fdbafd4e775415dc01393e5f47b1865d91ec4b651f9df8dab09`:
142 Lean modules, 153 source files, 20 new bodies comprising 2,253 lines,
205 local import edges and 14 named tops. The unchanged canonical driver is
[check_terminal_entry_lean.sh](../../../code/general/finite_iterate_convergence_certificate/check_terminal_entry_lean.sh).
All prior 132 neighborhood, 20 signed implementation and 26 entry implementation
pins were checked unchanged. No old frozen source was edited.

At freeze, all 20 new modules incrementally compiled; the final owned compiler
61162 was terminal and consumed with exit zero. The three final entry/original
tops report exactly `propext`, `Classical.choice` and `Quot.sound`. All root/A2/A4 full20-body semantic/source/hash gates closed on the frozen
142/153 package. Agent3's canonical whole142 build ran in its own private
copy with an initially empty project cache from 2026-11-17 03:00:06.941612
through 03:09:49.740021 UTC; owned37903 was terminal and consumed with actual
exit zero. Its receipt is
[AGENT3_TERMINAL_ENTRY_LEAN_REBUILD.json](../../../results/general/finite_iterate_convergence_certificate/AGENT3_TERMINAL_ENTRY_LEAN_REBUILD.json).
It checks all153 main/copied pins, all142 ordered zero compiler exits and
nonempty objects, 377 unique/379 raw allowed-axiom reports, and every one of
the14 named tops as exactly the standard three axioms. Root's independent
whole142 empty-cache build also PASSED:03:02:24.001798--03:11:46.877822 UTC;
its owner consumed39047 with actual exit zero. Its separate
[ROOT_TERMINAL_ENTRY_LEAN_REBUILD.json](../../../results/general/finite_iterate_convergence_certificate/ROOT_TERMINAL_ENTRY_LEAN_REBUILD.json)
checks every142 exit/object,153 main/private pins and14 exactStd3 tops.
Agent3 independently inspected that receipt, all root private source copies,
actual objects and the full root log. Both logs are byte-identical.
All source and both cold gates are CLOSED/PASS in
[AGENT3_TERMINAL_ENTRY_FINAL_GATES.json](../../../results/general/finite_iterate_convergence_certificate/AGENT3_TERMINAL_ENTRY_FINAL_GATES.json).

The production vertex graph and its independently replayed larger `2⁻²⁰` box
are separate interval evidence. This Lean chain imports neither a Python result
nor a trace hash as an axiom, and proves no production implementation/refinement
binding or `2⁻²⁰` formal radius. No unrestricted positive full-rank-three theorem,
new period bound, rank/determinant specialization or explicit scaling formula
is claimed by this package.
