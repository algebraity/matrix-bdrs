# Agent4 complete auxiliary-log-drift audit

Recorded **2026-11-16T11:20:14.679165+00:00**. Full read of all
five sections of [PROOF.md](../../../proofs/general/auxiliary_log_drift/PROOF.md),
SHA256 `3011c9cde2a10af189baa45f6ce7aa811f7da827afd03e41b4814155007fb973`: **PASS**. The
strong conclusions use the explicitly cited previously audited local
geometric theorem; that nonlinear/formal layer remains separate.

Section1 is exact finite algebra: h_j=vprev_j*(X^T u)_j sums to R,
and the literal weighted-log gain is exactly KL(c||h)/R. Equal totals
and strict positivity justify KL nonnegativity and its strict equality
case. This statistic uses the UNMODIFIED auxiliary scalar gauge.

Section2 correctly derives Qnext=S_M(Qcur^2/Qprev), the original
matrix output and h=z*D(z). Positive scalar factors cancel. The
Sinkhorn-image ratio box has positive finite endpoints and absorbs
every normalized direction after one image; the pair enters its
compact invariant product after two. Extrapolated inputs and all
later matrices then lie in fixed compact POSITIVE sets. No unbounded
literal auxiliary coordinate is confused with its bounded direction.

Section3's symmetric row-posterior KL identity proves projective
injectivity of h even at rank-deficient positive M. Bounded monotone
G forces every compact input limit to solve h=c; uniqueness gives
input/matrix convergence and finite scalar-auxiliary convergence.
Conversely a convergent matrix sequence has a POSITIVE limit by the
compact image. Its normalized right factors are recovered from any
positive row; the pair limit is fixed, and Euler/common mass forces
lambda=1. The audited local theorem then gives geometric pair
convergence, making the smooth KL gains summable and G bounded.
The one-column direct case is correct. The local theorem is essential
to the reverse implication's summability; no unsupported global
convergence assumption is used.

Section4's two-step W=g+g∘F vanishes only at the fixed pair: one
zero forces the next direction to x*, the second forces both old
directions to x*. A bad trajectory avoids the invariant local
convergence neighborhood. The compact complement therefore has a
strictly positive W minimum depending ONLY on the fixed data and
chosen neighborhood. Summing two-step gains gives the stated
one-half-rate lower bound, including its first two indices. Image
box ratios bound projective log-v coordinates; the extra2L scalar
comparison yields the claimed coordinatewise exponential literal-v
lower bounds. The rate is uniform over bad starts for these data;
the prefactor can depend on the start. Matrix iterates stay bounded.

Section5's phase sum telescopes exactly to log product(lambda)=
sum KL/R, independently of phase scalar gauges. A nonconstant
projective cycle has a positive gap, hence product(lambda)>1.
For the all-time original realization, b_t=a_(t+1)/a_t satisfies
b_t=lambda_t*b_(t-1); phase periodicity consequently gives
v^(t+p)=product(lambda)*v^t exactly. Periodic matrix tails thus
coexist with exponentially growing literal auxiliaries. This is
not a fixed-point feasibility cut or attraction claim.

All local links resolve. No new solver, numerical verification
worker or compiler was used; arbitrary finite positive shape,
equal positive marginal totals and positive start are the stated
parameters. Sections1/5 are elementary finite algebra/KL; stronger
Sections3/4 additionally use compactness and the local nonlinear
convergence theorem. Full specialized Lean verification and any
external promotion remain separately tracked.
