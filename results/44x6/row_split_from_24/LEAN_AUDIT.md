# 44×6 exact row-splitting lift: verification audit

- Recorded UTC: 2026-11-16 03:05:24 UTC.
- Literal-data replay: 2026-11-16T03:02:33.673862+00:00–2026-11-16T03:02:33.801550+00:00, PASS.
- Shape/period: positive 44×6; actual matrix tail period six with six distinct phases.
- Exact input: [witness.json](witness.json), frozen original24 matrix rows retained, 20 additional copies of row zero, unchanged original positive auxiliary vector and column marginal. The original first row mass is divided among 21 copies; all other row masses are retained. Both marginals sum to one.
- Classification: row-splitting lift of the original24×6 failure; not a new primitive example. Exact checker confirms24 proportional row classes and unchanged crossratio2^68.
- Solver/version/variables/assertions: no new SAT/UNSAT query (zero solver variables/assertions). Lean4.35.0 and Python3.14.8 exact Fraction arithmetic.
- Precision: exact integer/rational input/update arithmetic and kernel-checked real identities; no numerical/interval tolerance for the lift. The original24 exact/interval witness is reused through a proved algebraic transformation.
- Formal theorem: `BDRS.RowLift24.counterexample44`, together with the all-m≥24 `positive_probability_counterexample`, proves positive actual input/start, positive probability marginals, actual matrix nonconvergence, tail period six and six-phase injectivity. Printed axiom set exactly `propext`, `Classical.choice`, `Quot.sound`.
- Independent source semantic audit: Agent2 PASS2026-11-16 03:04:00UTC. The complete canonical source replay status and exact theorem/data scope are centralized in the [family audit](../../mx6/row_splitting_lift/LEAN_AUDIT.md).
- Initialization: valid positive original matrix and auxiliary multiplier; eight literal original updates independently replayed. No state-space-only or speculative reachability claim.

The [full proof](../../../proofs/mx6/row_splitting_lift/PROOF.md), [semantic verification](../../../proofs/mx6/row_splitting_lift/VERIFICATION.md), [family Lean source](../../../lean/mx6/row_splitting_lift/Lift24.lean) and [concrete fiber counts](../../../lean/mx6/row_splitting_lift/ConcreteLiftRows.lean) match these saved arrays. [exact_check.json](exact_check.json) retains full exact-check metadata; [VERIFICATION_EVENTS.md](VERIFICATION_EVENTS.md) records replays. The mathematical witness SHA256 is `8594530cfa7d8cee0269621ddcb701f75144fdd4339be448a53f21fe052dcc59`.

Reproduce all four requested shapes with `python3 code/mx6/row_splitting_lift/check.py`; rebuild all formal dependencies with `bash code/mx6/row_splitting_lift/check_lean.sh`. No claim about a primitive18×6 failure follows from this inherited lift.
