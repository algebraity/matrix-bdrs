# Applicability review

The paper studies a dual-inertial forward-reflected-backward method with a two-variable envelope. Its sufficient parameter conditions restrict inertia; the convex-case alternatives in Corollary 3.10 exclude fixed unit inertia. [Primary text](https://arxiv.org/html/2212.01504v1).

Our exact recurrence is `gradPsi(p_next)+gradH(p_next)=2gradPsi(p)-gradPsi(p_prev)`. The direct split uses their kernel `Psi`, implicit objective `H`, no forward term, and inertia one. It therefore does not satisfy the cited sufficient conditions. Rank-deficient `Psi` also need not satisfy their Legendre-kernel assumption.

No envelope descent, parameter restriction, or line search from this paper has been imported. We retain the prescribed iteration unchanged. This is a bounded applicability check, not a proof that every possible reformulation is excluded. No mathematical execution or formalization was performed.
