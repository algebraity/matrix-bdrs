# Two-row entropy and elasticity controls

The physical elasticity/curvature part now has a complete independently rebuilt **17-module Lean chain**, manifest e6ac8705. The [independent root rebuild](ROOT_LEAN_REBUILD.json) compiled all17 modules from an empty cache16:57:20–16:58:55UTC, with21 main/copied source hashes,17 objects and six standard-axiom top theorems checked. The initial report-only source-token parsing mismatch was corrected against the same successful run and its failed reporter record is preserved. Full [Agent2](AGENT2_LEAN_AUDIT.md) and [Agent4](AGENT4_LEAN_AUDIT.md) semantic/source gates pass. The [verification note](../../../proofs/2xn/bernoulli_entropy_control/VERIFICATION.md) distinguishes actual damping derivative, Lipschitz, diagonal curvature and zero-safe eta transport from the separate entropy inequality, velocity curvature and full amplitude theorem.


Complete analytic proof written before use; full Agent3/4 proof and
checker reviews pass. Specialized Lean binding remains pending. This is not a global two-row
convergence or energy-dissipation result.

For arbitrary positive finite two-row kernels and positive marginals,
the exact Bernoulli averaging identity yields

    psi_a(w) <= KL(a||p(t)) + mu(t)*psi_p(t)(v)
                - mu(t)*(p(t)-a)*v.

The static relative entropy has derivative
`(1-mu(t))*(p(t)-a)`. Concavity of the ordinary diagonal and of its
row-swapped reciprocal additionally give
`|mu'(t)| <= mu(t)*(1-mu(t))`; for nonconstant ratios, the logit of
mu is therefore 1-Lipschitz in the row log coordinate.

The full [proof](../../../proofs/2xn/bernoulli_entropy_control/PROOF.md)
separates these statements from the missing trajectory estimate.
Neither `V+mu*psi_p` nor any other proposed energy is asserted to
decrease. That particular candidate has since been refuted on a
positive two-column original step in the separately audited
[plateau obstruction](../../../proofs/2xn/plateau_energy_obstructions/PROOF.md);
the entropy and elasticity inequalities here remain valid.
No solver or new search worker was used. Exact finite
implementation checks passed at **2026-11-16
14:47:56.851394–14:47:56.917222 UTC**, using unbounded rational
arithmetic on 75 fixtures. See the [receipt](exact_check.json) and
[checker](../../../code/2xn/bernoulli_entropy_control/check.py).
There are zero solver variables/assertions; no interval precision
or parameter box is used in the universal analytic proof.
