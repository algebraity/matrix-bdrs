# Complete Lean certification of the original24 row-splitting family

Agent 3, recorded 2026-11-16 03:05 UTC. The [full family proof](PROOF.md) is implemented by the general [positive row-splitting theorem](../../../lean/general/positive_row_splitting/PositiveRowSplit.lean), [six-phase base certificate](../../../lean/mx6/row_splitting_lift/Base24Phases.lean), [all-row-count family](../../../lean/mx6/row_splitting_lift/Lift24.lean), and [concrete fiber counts](../../../lean/mx6/row_splitting_lift/ConcreteLiftRows.lean). Agent 2 independently read all four new sources and reported semantic audit PASS at 2026-11-16 03:04:00 UTC.

For any integer `m≥24`, the formal map `g:Fin m→Fin 24` retains the original first24 indices and sends every additional row to zero. The actual original input is `M'ᵢⱼ=M24_g(i),j`, the column marginal and initial auxiliary vector are exactly the frozen original24 `c` and `initialV`, and the row mass is

\[
r'_i=\frac{r^{24}_{g(i)}}{\#\{h:g(h)=g(i)\}}.
\]

Surjectivity makes each fiber cardinal positive. The finite-sum theorem proves the grouped masses are exactly the frozen row masses and the new row masses sum to one. The actual gradient/Sinkhorn identity and original post-first-step matrix lift are inherited from the already certified [row-coalescence equivalence](../../mxn/row_direction_reduction/VERIFICATION.md); no new scalar recurrence or valid-start assumption is introduced.

`BDRS.RowLift24.positive_probability_counterexample` proves the complete `CertifiedLift m` proposition for every `m≥24`: every input entry, marginal and initial multiplier is positive; both marginals have total one; the **actual original matrix tail** is six-periodic; its first six phases are injective; and the full original matrix sequence has no limit. The named concrete theorems are `counterexample30`, `counterexample42`, `counterexample44`, and `counterexample48`.

The injectivity proof adds a useful exact base check. The row-zero coordinate ratios at the six original24 phases are

\[
(X_{01}/X_{00},X_{02}/X_{00})=
(2048,16384),(4096,262144),(256,32768),
(1/32,1/4),(4,1/256),(256,32).
\]

These pairs are distinct and the denominator entries are positive. The first ratio alone repeats, so two ratios are used. The exact grouping left inverse transfers injectivity to every lift. Period six together with six distinct phases proves that these tails have least period six.

For the requested concrete shapes, `ConcreteLiftRows.lean` checks all24 fiber cardinalities with kernel `decide`: row zero has multiplicity `7,19,21,25` respectively for `m=30,42,44,48`, and every other original row has multiplicity one. This binds the finite-count definition to the concrete mass arrays in [30×6](../../../results/30x6/row_split_from_24/witness.json), [42×6](../../../results/42x6/row_split_from_24/witness.json), [44×6](../../../results/44x6/row_split_from_24/witness.json), and [48×6](../../../results/48x6/row_split_from_24/witness.json).

The [independent exact checker](../../../code/mx6/row_splitting_lift/check.py) reconstructs the frozen original24 input from its seed exponents and original column factor. It reads each saved literal matrix/marginal/start back and replays eight original BDRS updates with `fractions.Fraction`. It checks positivity, unit marginal totals, exact row lift and unchanged auxiliary sequence, exact return after six updates, and six distinct matrix phases. It also checks unchanged maximum crossratio `2^68` and exactly24 distinct proportional row directions. These last two finite structural facts are exact-checker/analytic facts, not additional printed Lean claims in the current family theorem.

Reproduce the full mathematical source proof and literal-data replay with:

```
bash code/mx6/row_splitting_lift/check_lean.sh
python3 code/mx6/row_splitting_lift/check.py
```

All printed Lean theorems have exactly `propext`, `Classical.choice`, and `Quot.sound`. No new SAT/UNSAT query, interval tolerance, numerical cycle inference or external dynamics theorem is a premise. Canonical source replay and SHA256 source/data manifests are recorded in [LEAN_AUDIT.md](../../../results/mx6/row_splitting_lift/LEAN_AUDIT.md) and in each concrete result directory.

These are **row-splitting lifts of one frozen24 counterexample**, not new primitive examples. The 44×6 result disproves a necessary row-divisibility-by-six condition for arbitrary positive marginals. The family provides no18×6 witness or18×6 impossibility theorem, and preserves six columns rather than explaining arbitrary column counts.
