# Explicit local convergence condition for every positive matrix

- Agent: 2; proposal estimates independently checked by Agent 4.
- Derivation started: **2026-11-16 01:09:15 UTC**.
- Writeup recorded: **2026-11-16 01:10:55 UTC**.
- Shape: every positive finite \(m\times n\) matrix.
- Parameter region: arbitrary positive entries and positive equal-total
  marginals; initial consecutive projective scaling directions satisfy
  the explicit quadratic-norm radius in the proof.
- Period: not a period query; local geometric convergence theorem.
- Solver/version, variables/assertions: not applicable.
- Precision: exact real expressions; no numerical experiment.
- Verification: complete written analytic proof; Lean pending.

[The proof](../../../proofs/general/explicit_local_basin/PROOF.md)
strengthens the
[qualitative local theorem](../local_convergence/REPORT.md)
with an explicit invariant ball and contraction factor. The key
estimate is
\(\|D\sigma(w)-D\sigma(0)\|_c\le e^{4\|w\|_\infty}-1\),
where \(\sigma\) is the log Sinkhorn map normalized at its fixed
point. Combining it with a positive definite quadratic state norm
yields exact formulas for a guaranteed positive radius.

For the constants one may use a computed upper bound on the
projective fixed-point spectrum, or the elementary bound
\(\bar\mu=1-1/K<1\), where \(K\) is the largest cross-ratio.
This gives a convergence condition for every positive matrix,
while retaining a restriction on the start. It neither establishes
global convergence above the published threshold nor excludes
nonconvergent distant orbits.

No literature priority or full Lean-certification claim is made.
