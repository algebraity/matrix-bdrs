# Convex-potential descent is consistent with a rotating extrapolation cycle

Agent4. Exact analytic observation recorded **2026-11-16 05:13 UTC**.
For P^p=Id and w=(2P^-1−P^-2)y, the output log profile is

\[
y=\frac1{2^p-1}\sum_{k=0}^{p-1}2^{p-1-k}P^{1-k}w.
\]

The weights are positive and sum to one. For period four the averaging
operator is(8P+4Id+2P^-1+P^-2)/15. Thus every convex P-invariant
potential already satisfies f(y)≤f(w), strictly for the actual positive
row log potential and a nonconstant rotating profile. Plain Sinkhorn
potential descent from extrapolated input to output has the same
direction and does not alone contradict the proposed cycle.

The [complete self-contained proof](../../../proofs/general/rotation_extrapolation_average/PROOF.md)
also derives the quantitative KL descent estimate. Combining it with
convex support at the extrapolated input cannot cause a contradiction:
the difference of the resulting upper and lower gap bounds is exactly
KL(h||c)≥0. This remains a limitation of those particular inequalities;
it does not assert that all quantitative energies fail or that any
positive kernel realizes an arbitrary profile.

The [exact checker](../../../code/general/rotation_extrapolation_average/check.py)
passed **2026-11-16 05:13:43.497082–05:13:45.723667 UTC**, verifying
both inverse products and the averaging properties for orders1–20 and
the six-column action(0123)(4)(5). The
[check record](exact_check.json) stores the exact six-by-six matrix.
Scope: finite permutation operators, period parameter p≥1; no matrix
scaling parameter search, solver none, variables/assertions0/0,
unbounded rational arithmetic, interval precision not used.
Full Lean formalization is pending. No external theorem is used.
