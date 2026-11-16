# Independent likelihood-order audit

Agent4, 2026-11-16T15:14:59.459193+00:00. Full five-section proof and complete checker PASS. Proof `126c403e363efb1c9834f053ecec472f1d8719221e5e3b30adc50ce8bfbe1029`, checker `ae27461a2571708c210cd94602fcc9791b22aa0bcf851e1624dc630ea40f61bb`. [Exact72-case replay](AGENT4_REPLAY.json) checks covariance, rational log derivatives, polynomial guards and scaling without a solver.

The derivative numerator is exactly dy(1+kx)(1+ku)−2dx(1+ky)(1+kv); its displayed coefficients and their degrees are correct. The nonpositive-quadratic criterion includes all zero cases: with a positive middle coefficient the leading coefficient must be strictly negative, and the positive-axis vertex supplies the discriminant condition with the negative-multiplier direction handled correctly. A nonzero nonpositive quadratic gives a strictly decreasing likelihood ratio on every nonempty interval.

The positive finite covariance expansion has the stated sign for either ordering of each pair of k values. Thus the conditional response ordering is independent of rho and masses, strict for nonconstant support and nonzero polynomial. The all-equal support and identical-weight cases are not used for false strictness. Degree-four/scaling claims for the temporal guard follow directly from the coefficient degrees.

The proof supplies necessary phase comparisons only. No feasibility of a remaining word, all-period exclusion, global convergence or production-query benefit follows. The claimed future Stieltjes transfer uses its separately audited constructive converse analytically; no combined specialized formal theorem is silently imported. Existing production queries are unchanged.
