# Agent 2 independent full audit

Full proof and checker semantics: **PASS**, including Section3.
Recorded **2026-11-16 05:34 UTC**. Exact replay passed
**05:33:50.839757--05:33:53.113595 UTC**; no solver or rounding.

The inverse identity follows by finite telescoping for every P^p=Id,
including actions with fixed coordinates. The geometric coefficients
are positive and sum to one. Convexity and permutation invariance give
the stated potential comparison, with strictness for a nonconstant
profile because the positive-row logsumexp Hessian is positive on
the quotient by constants. Distinct finite permutation rotations
cannot differ by a nonzero constant vector.

The Sinkhorn descent has the correct KL orientation. The row posterior
sum telescopes to the equal total mass, so the linear terms in
log(t)<=t-1 vanish. Under an actual rotating transition, c dot(w-y)=0,
h=c exp(w-y)/alpha and sum h=R give the exact identities
KL(c||h)=R log(alpha) and
h dot(w-y)-R log(alpha)=KL(h||c)>=0. Thus the particular one-point
convex support bound and the descent bound are always compatible.
This is a limitation of those inequalities and is not a construction
or exclusion of periodic data.

The checker verifies both inverse products and doubly stochastic
averaging entries at orders1--20 and the embedded six-column C4
action. The general proof uses telescoping, rather than relying on
the finite list. Source SHA-256:

- Proof: `1c29f7e97979285e9631cd9cc4d1ad75cc253ae27fd3a7e986176df02d087bcf`.
- Checker: `a52c1e4c58681dea879827b658c2073e2e71c91b6a98c9701d0c3a25b2006a12`.

Complete Lean coverage remains pending; no outside theorem is imported.
