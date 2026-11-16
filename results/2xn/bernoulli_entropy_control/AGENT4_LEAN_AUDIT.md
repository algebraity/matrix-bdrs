# Complete independent new-source semantic and frozen-closure audit

Agent4, 2026-11-16 16:58 UTC. **PASS** for all three new Lean bodies
(358 lines), the full analytic formal route and the replay driver.
All21 frozen entries and the17-module local import order match manifest
`e6ac870542b0a9bdfb72d24748a3e1ec6b663ed10caf378b7ebb488701b92ea0`.
The fourteen unchanged dependencies retain their earlier complete
Bernoulli/core audits; the physical fraction/diagonal interfaces were
checked again here. No duplicate compiler or solver was launched.

`ElasticityMoments` assumes explicitly positive probability masses,
strict cell probabilities, a finite nonempty carrier and total one.
Its mean and activity bounds are correct, including zero variance.
The two tilted positive-weight variances produce the two sharp Cauchy
bounds. The two exact numerator identities then sandwich the damping
derivative by mu(1-mu). Division uses only the strictly positive
Bernoulli product M, not mu, a variance or a state difference. The
quarter bound is the elementary square estimate.

`ActualElasticity` differentiates the literal physical logistic cells
and their finite sums. Its activity is exactly x times the pre-existing
physical first moment, and its damping is proved equal to the already
formal `fraction` for the SAME fixed k,c. The quotient derivative gives
the stated `slope`, then the two bounds apply to the actual function
t ↦ fraction(k,c,exp(t)). No separately selected diagonal map, changing
column measure or scalar convergence assumption is introduced.

`ElasticityCurvature` applies the real mean-value theorem on the whole
line to get the quarter-Lipschitz bound. The earlier proved actual
diagonal-log derivative identifies its second derivative with this same
physical slope, for every positive rho. Eta's derivative is exactly
mu'(1-2mu), giving |eta'|<=eta. The generic nonnegative transport lemma
reparametrizes either orientation of the interval onto[0,1] and applies
Mathlib's proved scalar Gronwall comparison. It divides by neither eta
nor an interval length. Equal endpoints and eta=0 are included. This
correctly supplies eta(t)<=exp(|t-s|)eta(s).

The [frozen source receipt](AGENT4_LEAN_FROZEN_CHECK.json) was saved at
16:58:06.509412 UTC. It independently checks all21 hashes and every
local dependency edge, with no compiler action. The new sources contain
no admitted proposition or new axiom declaration. Standard-axiom
compilation and the independent cold replay remain separately recorded
by the responsible builders; this is a source/semantic audit.

Formal scope is sharp actual elasticity curvature, quarter regularity,
actual diagonal second derivative and eta transport. It does not close
the full entropy inequality, velocity curvature, cyclic amplitude,
energy decrease, velocity summability, periodic witness or global
two-row convergence. No earlier frozen file or live query was changed.
