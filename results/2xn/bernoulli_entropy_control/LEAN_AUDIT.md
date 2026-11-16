# Physical elasticity: semantic scope and rebuild evidence

**PASS**, 2026-11-16 UTC. The complete source/driver snapshot is pinned
by [LEAN_SOURCE_MANIFEST.json](LEAN_SOURCE_MANIFEST.json), SHA256
`e6ac870542b0a9bdfb72d24748a3e1ec6b663ed10caf378b7ebb488701b92ea0`.
There are 17 Lean modules and 21 frozen files. The three added modules
are `ElasticityMoments`, `ActualElasticity`, and `ElasticityCurvature`.

The finite tilted-weight Cauchy inequalities supply both signs of the
exact derivative numerator. The same actual logistic cells identify
that finite damping with the previously formal physical fraction.
All differentiations refer to one fixed physical kernel and mass
vector. Positivity and unit column mass are explicit. The Gronwall
transport includes zero relative curvature and both endpoint orders;
no logarithm or division by a possibly zero variance is used.

The public results prove the sharp derivative bound
`|mu'| <= mu*(1-mu)`, its quarter bound and global Lipschitz consequence,
the actual diagonal logarithmic curvature, and exponential transport
of `eta=mu*(1-mu)`. Full scope and direct source links are in
[VERIFICATION.md](../../../proofs/2xn/bernoulli_entropy_control/VERIFICATION.md).

[AGENT3_REBUILD.json](AGENT3_REBUILD.json) records a canonical whole-driver
empty-cache replay at **16:56:27.857874–16:57:55.278693 UTC**, with all
17 compiler exits zero, all 21 hashes matching and all 17 objects.
[ROOT_LEAN_REBUILD.json](ROOT_LEAN_REBUILD.json) independently records
the whole 17-module empty-cache replay at
**16:57:20.639331–16:58:55.501697 UTC** with the same complete coverage.
The coordinator's final verification at **16:59:34.459493 UTC** corrects
only the initial command-token parser; it does not conceal a compiler
failure or repeat a compile. The preserved initial receipt documents
that reporting error.

All six named new tops report exactly the standard three axioms
`propext`, `Classical.choice`, and `Quot.sound`. Full semantic/hash
audits also passed for [Agent2](AGENT2_LEAN_AUDIT.md) and
[Agent4](AGENT4_LEAN_AUDIT.md). This audit adds documentation only;
none of the 21 frozen files was changed.

The full entropy inequality, velocity curvature, cyclic amplitude,
energy decrease, summability, global convergence and feasible-periodic
or solver claims remain outside this closure.
