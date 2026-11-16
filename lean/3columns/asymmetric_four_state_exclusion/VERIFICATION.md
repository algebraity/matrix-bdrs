# Irregular four-state direction exclusion by two-input order

`BDRS.Asymmetric.no_asymmetric_four_cycle` compiled successfully
2026-11-16 01:52:18 UTC with Lean 4.35.0 and standard axioms only. Reproduce with
`bash code/3columns/asymmetric_four_state_exclusion/check_lean.sh`.

The theorem quantifies over every positive matrix with three columns and
any finite positive row count, any positive row marginal and arbitrary
positive phase multipliers. It excludes the four directions and column
marginal explicitly defined in the source and matching analytic proof.

Only the first two phases are needed. The source proves the exact positive
scalings Z0=64z0=(1,128,64), Z1=4096z1=(1,4,4096), transfers the actual
Sinkhorn relations by proved homogeneity, and uses Euler to derive
D(Z0)_0/R=1/4129 and D(Z1)_0/R=1/268437505. Component order gives
D(Z0)_0≤64D(Z1)_0, contradicting those exact targets and R>0.

Thus the exclusion is bound directly to an actual positive-matrix
Sinkhorn orbit, including arbitrary projective scalar returns. It is
not just a polynomial coefficient identity or a finite feasibility
observation. No marginal-mass reachability or raw-vector-periodicity
premise is substituted for the projective claim.

The separate exact checker reports that these data pass the twenty
multiplicative input-cycle tests. That observation is not required as
a premise by the Lean exclusion. This source proves the exclusion,
not universal three-column convergence or every period-four exclusion.

No `sorry`, custom axioms, native-decide, solver verdict, interval or
floating-point premise occurs. Axiom reports contain only
propext/Classical.choice/Quot.sound. Analytic proof:
[PROOF.md](../../../proofs/3columns/asymmetric_four_state_exclusion/PROOF.md).
