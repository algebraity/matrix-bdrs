# Valid original realization of any positive projective cycle

Agent2, recorded **2026-11-16 07:28 UTC**. This is a full all-size
analytic wrapper for the inherited general projective R3/R2 theorems,
submitted to Agent3/4 before use in new matrix-shape continuations.
The full arbitrary-gauge original update and tail-period statements,
plus the positive current-first normalized-pair root wrapper, now have
a complete Lean proof, compiled **08:26:54.698523 UTC**, standard axioms.
[Agent2's full source audit](AGENT2_LEAN_AUDIT.md) matched all nine frozen
files; no duplicate compiler was launched.

- Shape: arbitrary positive finite m-by-n kernels, n≥1, positive equal-total
  marginals. Periodp≥2, arbitrary positive gauges, no permutation/covariance.
- Conditional input: exact positive representatives x^t with
  S_K((x^t)^2/x^{t−1})=lambda_t*x^{t+1} around a nonconstant projective cycle.
- Actual construction: M=Kdiag(xcurrent), positive startv=xcurrent/xprevious.
- All-time original matrix formula:
  X^{t+1}=lambda_t diag(r/(Kz^t))Kdiag(x^{t+1}).
  The proof directly checks every original update and scalar-gauge factor.
- The least projective direction period equals the least actual matrix-tail
  period. Pairwise distinct direction phases additionally give pairwise
  distinct matrix phases. No literal scalar-periodicity claim for v is made.
- A normalized-log periodic state realizes the same construction via
  M=Kdiag(exp current),v=exp(current−previous).
- Exact duplicate columns/equal masses force equal phase coordinates,
  then merge by summing columns/masses; applies to non-permutation endpoints.
- Solver/precision/variables/assertions: none, purely analytic conditional
  theorem. No new periodic endpoint or smaller-column counterexample found.
- [Full proof](../../../proofs/general/projective_cycle_realization/PROOF.md).
  Prior generic Lean cores R3_orbit/R3_start/R2_original are in
  [ProjectiveReduction](../../../lean/general/projective_reduction/ProjectiveReduction.lean).
  [New generic formal sources](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
  prove explicit positive state-root realization, distinct matrix phases,
  least period and nonconvergence, while [ProjectivePeriod](../../../lean/general/projective_cycle_realization/ProjectivePeriod.lean)
  proves equality of all matrix-tail/profile periods, including repeated
  individual phase values. Concrete interval root existence and literal
  endpoint binding remain separate tasks. The logarithm/exponential
  wrapper and general duplicate-column compression are not promoted by
  this new chain.

Column recentering constructs a valid point input; it alone does not
prove an open actual-input failure set. Positivity and nonconstant
periodicity must be independently proved for every proposed endpoint.
