# No nonconstant projective period-three cycle

The complete theorem `BDRS.NoPeriodThree.no_projective_three_cycle`
compiled successfully at 2026-11-16 01:18:21 UTC using Lean 4.35.0.
Run `bash code/general/no_period_three/check_lean.sh` for a full rebuild
from source. The generic checker documents the read-only mathlib setup
and writes all new artifacts under `.work/lean`, with one worker per module.

The theorem quantifies over arbitrary nonempty finite row and column
types, positive K,r,c, three positive state vectors a,b,d and arbitrary
positive projective multipliers λ,η,θ. From S(a²/d)=λb,
S(b²/a)=ηd and S(d²/b)=θa it proves positive proportionality of a,b
and of b,d. Equal marginal mass is not required.

The proof establishes the scalar logarithm tangent inequality, derives
the finite-matrix concavity tangent identity directly from the exact
Sinkhorn column denominator, and sums the three tangent inequalities.
A kernel-checked cubic sum-of-squares identity makes equality possible
only when the balanced state vectors coincide. Arbitrary projective
multipliers are balanced by explicitly constructed positive cubic scales;
their exact cube relations and all Sinkhorn homogeneity steps are proved.
No concavity, potential, multiplier balancing or cycle exclusion is
left as an assumed hypothesis.

This excludes every nonconstant positive projective period-three orbit
for every positive matrix shape. It says nothing about periods four
and higher and does not imply global convergence. The existing formal
general recurrence reduction connects these cycles to original BDRS runs.

The top axiom report contains only `propext`, `Classical.choice`, and
`Quot.sound`. There are no custom axioms, `sorry`, native-decide, solver
or numerical premises. All finite sums, inequalities, real roots and
logarithms are checked exactly. The analytic statement matches
[the inherited proof](../../../proofs/general/no_period_three/PROOF.md).
