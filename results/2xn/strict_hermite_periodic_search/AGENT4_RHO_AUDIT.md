# Agent4 full row-ratio normalization audit

The complete strict-word and free-Stieltjes-word `RHO_NORMALIZATION.md`
companions and complete standalone checker received full independent
analytic/source review: **PASS**, 2026-11-16 UTC. Their exact fingerprints
are recorded in [independent replay](AGENT4_RHO_REPLAY.json).

The physical row exchange and positive state scaling have the stated
orientation: k becomes 1/(lambda*k), rho becomes 1/rho, and the new output
is lambda/F at the reciprocal input pair. Three-phase rotation with
lambda equal to the old maximum preserves the strict word order and
normalization and is an involution. Column masses retain the same total.

Strict augmented B has rank seven. The finite realization bound therefore
forces exactly seven distinct support points, which survive the physical
transformation. The transformed Cauchy Gram functions remain independent
at seven distinct points, so BOTH transformed strict matrix conditions
hold. This establishes coverage of the same strict sufficient model after
rho inversion, rather than assuming that definiteness survives an unrelated
jet transformation.

For the separate free N-term Stieltjes model, realization has at most N+1
physical ratios. Row exchange retains their number and interlacing gives
at most N transformed positive terms. Nonconstant words ensure at least
one term to split; positive repeated-pole padding and weak pole sorting
therefore preserve exactly N terms. Minimum-phase normalization preserves
the same rho and all transitions. This does not turn N<p into a complete
p-word model.

The boundary rho=1 is retained. Its rational-core argument fixes that
rational coordinate before approximating the other independent coordinates.
These are symmetries of free-word classes: a fixed numeric word or labeled
physical data must also be transformed, so no same-data half-space claim
is made.

The exact checker independently replayed 54 physical identities and four
strict noncyclic Gram controls, with no solver, floating arithmetic or
compiler. Frozen live builder/input bytes were not edited. A future variant
must receive its own complete source/input gate; no feasible periodic word,
verified UNSAT or convergence theorem follows from this symmetry.
