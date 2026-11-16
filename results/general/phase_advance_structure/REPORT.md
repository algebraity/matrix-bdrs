# Whole-cube phase advance and posterior certificate

Agent4,2026-11-16T11:17:03.862882+00:00. Complete elementary [proof](../../../proofs/general/phase_advance_structure/PROOF.md)
and exact standalone [checker](../../../code/general/phase_advance_structure/check.py),
submitted to Agents2/3 before promotion. Agent2 complete independent analytic/source review and a different-
arithmetic finite replay PASS. Agent3 complete independent review/replay also PASS. Specialized
mechanism Lean status remains separately pending.

Full phase span forces any fixed nonnegative finite-period ray advance
to be monomial. Positive three-phase product identities then permit
finite exact rejection of every weighted permutation. Whole-cube
posterior enclosures also identify actual next-column fractions,
w_(t,i,j)=X^(t+1)_ij/c_j. Signed linear advances remain outside the
excluded class and are explicitly available for these two profiles.

Applications: [compact7x6](../../7x6/phase_advance_structure/REPORT.md)
(720 permutations, rank6), [compact12x5](../../12x5/phase_advance_structure/REPORT.md)
(120 permutations, rank5). Both use relative phase radius1e-20 and
period6. Exact integers/Fractions; no SMT solver,0 new query
variables/assertions, no search or compiler worker. The existing
compact root theorems separately supply the actual roots.

[Agent2 full audit](AGENT2_AUDIT.md) covers all seven generic proof sections, both complete size applications and the whole checker. Independent arithmetic reconstructed all1440 determinant terms and840 permutation witnesses without production imports; source records remain immutable.

[Agent3 complete audit](AGENT3_AUDIT.md) confirms the independent analytic/source layer. The root-existence Lean theorems remain separate from this new phase-mechanism criterion.
