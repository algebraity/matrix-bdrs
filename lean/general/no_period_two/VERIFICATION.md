# No nonconstant projective period-two cycle

The full theorem `BDRS.NoPeriodTwo.no_projective_two_cycle` checked
successfully with Lean 4.35.0 at 2026-11-16 01:15:46 UTC. Run
`bash code/general/no_period_two/check_lean.sh` for a complete source
rebuild. The toolchain, read-only mathlib and scratch artifact policy are
documented in the generic checker. All numbers and inequalities are exact.

For arbitrary nonempty finite row and column types, any positive K,r,c,
any positive a,b, and arbitrary positive scalars λ,η, the theorem assumes
only S(a²/b)=λb and S(b²/a)=ηa. It proves that a and b are proportional
by a positive scalar. Equal marginal mass is not required.

The proof derives the exact negative-square identity for the column
denominator map, its antimonotonicity, and the strict positive-square
identity for a balanced two-cycle. The general projective case constructs
a positive fourth-root rescaling from nested square roots, proves its
exact power relation, uses formal Sinkhorn homogeneity to balance both
equations, and obtains proportionality. No balancing or monotonicity
premise is left unproved.

This proves absence of every nonconstant projective period-two orbit in
the positive second-order recurrence, at any matrix shape. The existing
formal recurrence reduction binds this recurrence to the actual original
BDRS algorithm. It does not exclude higher periods or prove convergence.

The accepted top theorem reports only propext/Classical.choice/Quot.sound.
There are no custom axioms, `sorry` statements, solver or numerical premises.
The matching inherited analytic proof is
[PROOF.md](../../../proofs/general/no_period_two/PROOF.md).
