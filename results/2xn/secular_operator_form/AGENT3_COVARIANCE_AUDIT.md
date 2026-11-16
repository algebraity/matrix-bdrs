# Agent3 analytic audit of the ground-state covariance

2026-11-16 UTC. Full five-section companion and complete checker
review PASS on the [proof](../../../proofs/2xn/secular_operator_form/GROUND_STATE_COVARIANCE.md),
SHA-256 `31b208b64da9c20b426b2ebb042180ec788fe57916f8ac827b25b4cc81f2a49a`.

The ground-state weights nu=alpha*mu*e_star are a genuine positive
probability measure even when the original total is not one. The
bilinear identity holds for arbitrary signed vectors and proves the
kernel as well as positive semidefiniteness directly. Dividing each
resolvent by e_star gives the exact cross-state covariance formula;
the finite pair expansion has the squared pole difference and all
positive denominators. Thus its stated sign requires only at least
two distinct grouped pole values.

Weighted Cauchy has exactly the stated degeneracies at the root or
one-pole case. With two distinct poles the centered space is a line.
With at least three distinct poles, an affine relation between two
different resolvents would produce a degree-two polynomial with
three roots. Its coefficients force equal shifts. The same cleared
denominator argument proves Gram rank min(m,d-1), with all shifts
distinct and different from the fixed point. These are static error
vector ranks, not ranks or row bounds for the physical matrix.

The fresh exact replay passed on 2026-11-16 at
16:14:31.997121–16:14:32.160757 UTC: ten finite controls, 40 signed
bilinear identities, 360 pair/sign identities, 360 correlation
checks and 40 exact Gram ranks. See the
[receipt](AGENT3_COVARIANCE_REPLAY.json). All five frozen files in
the companion manifest match the [source check](AGENT3_SOURCE_CHECK.json).

The proof establishes static common-operator geometry only.
Specialized Lean binding, coupled-state decrease, convergence and
any solver or periodic-witness claim remain separate.
