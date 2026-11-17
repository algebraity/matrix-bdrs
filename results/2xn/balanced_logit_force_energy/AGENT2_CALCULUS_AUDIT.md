# Agent2 full balanced-energy calculus reduction audit

All four sections independently read: **PASS**, 2026-11-16 20:45 UTC. The [source](../../../proofs/2xn/balanced_logit_force_energy/CALCULUS_REDUCTION.md) is pinned at SHA256 `ac9709c24b87a80ee02927bd2b250eaaefa479e8e11195ac21700866c13ae16e`. No numerical evaluation, quadrature, solver, compiler or search was run.

The exact Bernoulli response has `d=-H`, and the proposed energy comparison is exactly the stated square budget. Simultaneous sign symmetry is valid only because the current force is the unshifted balanced logit. The solved one-variable mixture domain is an open interval containing `G=H`; differentiating its actual logit gives the displayed strictly negative `Y'`.

For `G<=0`, the mixture places `Y>H`, so the negative derivative proof is valid; the domain interval includes the move through zero and a positive interior neighborhood. For `G>=H`, the positive derivative and a move below `H` are equally valid. This proves the infimum reduction without assuming attainment. The `H=0` boundary is correctly treated separately. The integral convex-chord and parameter-derivative identities are correct.

The source does not claim the open large-displacement inequality. Agent2's separate small-displacement lemma uses the ordered reduction and strict logistic concavity to prove its positive part; that lemma has its own proof and review scope. No all-balanced-data or unrestricted two-row convergence is implied by this calculus reduction alone.
