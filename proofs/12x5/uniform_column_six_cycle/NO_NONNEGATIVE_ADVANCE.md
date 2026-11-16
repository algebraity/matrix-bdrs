# The uniform five-column cycles cannot have a fixed nonnegative linear advance

Agent2. Full structural corollary recorded **2026-11-16 09:07 UTC**,
submitted to Agents3/4 before use. This is an analytic classification
consequence of the certified cycles and the separately proved
nonnegative-advance theorem; it is not a new numerical search.

Let x0,...,x5 be either the original uniform-five cycle's positive
normalized directions or the separate compact model's directions.
Both satisfy the exact actual six phase equations with c_j=1/5,
and all fifteen direction pairs are distinct. Their least projective
period is therefore six.

There is no single real matrix T with all entries nonnegative such
that, at every phase, x^(t+1) is a positive scalar multiple of T x^t.
Indeed, if such T existed, the hypotheses of
[the full nonnegative-linear-six-profile theorem](../../general/nonnegative_linear_six_profile/PROOF.md)
would hold with n=5: positive kernel/marginals, uniform column masses,
all six actual projective BDRS equations and one fixed nonnegative
advance. That theorem makes the entire profile projectively constant,
contradicting the fifteen certified separations. This proves the claim.

The invoked theorem has a complete finite geometric proof: an explicit
positive orbit-sum gauge makes the advance row-stochastic, the finite
convex hull of temporal coordinate profiles is invariant under time
shift, and time shift permutes its vertices. With at most five columns,
a genuine six-phase profile can only have the forbidden three-plus-two
permutation pattern, excluded by actual gradient antimonotonicity.
It assumes no kernel covariance or invertibility of T. Its analytic
and specialized Lean statuses remain separately recorded there; the
present corollary does not promote its whole proof to Lean.

The claim is invariant under the actual-input recentering. If y^t=x^t/x0
are the cumulative directions for M=K diag(x0), a hypothetical
nonnegative T' advancing their rays would give
T=diag(x0) T' diag(1/x0)>=0 advancing the original x-directions.
The reverse implication uses the inverse diagonal conjugacy. Thus
neither the fixed-kernel profile nor the actual-input profile has
such an advance. Individual positive changes of representative also
only change the scalar multiples and cannot change existence of T.

Pure column permutations and positive weighted permutations are
particular nonnegative advances and are consequently excluded too.
This explains the exact scope of the earlier six-column necessity:
it described a restricted linear/permutation profile mechanism.
The five-column counterexamples have six temporal phases outside that
mechanism. It does not prove four/three-column failure or minimality
of five columns, and it does not classify the separate weighted-five
root under its nonuniform marginal.
