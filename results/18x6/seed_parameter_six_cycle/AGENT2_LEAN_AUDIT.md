# Agent 2 independent audit of the complete compact 18-row Lean theorem

- Shape: 18 by 6; three full six-row orbit blocks.
- Analytic source audit: **2026-11-16 03:29–04:12 UTC**.
- Complete compilation reported by Agent 3: center matching **04:10:15**,
  root existence **04:10:28**, distinct-row and all-row-count tops
  **04:10:43 UTC**. Every printed axiom list contains only the standard
  Lean axioms. This file records an independent semantic/data audit;
  coordinator source-chain replays have their own records.
- Arithmetic: exact real calculus and kernel-checked rational arithmetic;
  no external numerical root or interval-library premise.
- Parameters: the compact 40-significant-digit rational model, six controls
  in the closed radius-10^-20 cube about one. This is a separate model
  from the original 250-digit interval-source construction.
- Verification: **PASS** for the claimed complete scope below.

## What the final theorem actually proves

[exists_distinct_eighteen_row_counterexample](../../../lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean)
proves that the row index set has cardinality 18 and that one real control
vector in the declared cube simultaneously gives:

- positive actual input entries and positive probability marginals;
- the specified positive valid original auxiliary initialization;
- the exact original BDRS matrix-phase formula at every step;
- an exact period-six matrix tail with six distinct phases;
- failure of the actual matrix sequence to converge;
- all 18 actual input rows pairwise nonproportional, certified by a
  nonzero minor for every distinct pair.

There is no root, interval, derivative, contraction or solver assumption
in this top theorem. Its existence proof is part of the checked chain.
The nonproportionality statement and the failure statement use the same
root, rather than separate existential choices.

[counterexample_for_every_m_ge_eighteen](../../../lean/18x6/seed_parameter_six_cycle/Lift18.lean)
then proves positive probability-marginal failures for every integer
m≥18 by exact positive row subdivision. Those larger formal lifts can
have repeated row directions. The stronger proper-block family with all
m directions distinct has a separate analytic proof and formal status.

## Complete chain and exact data comparisons

The arbitrary-real rotating-orbit chain was read in full. Its covariance,
automatic mass normalization, original input column factor, positive
auxiliary start, all-time matrix identity and six-direction injectivity
match the analytic construction.

All generic Newton modules were independently read in full. They prove
the normalized affine posterior variation and derivative bounds, allow
shared controls, bound Jacobian entry variation by 60r and its induced
norm by 360r, prove segment contraction, and use a complete closed ball
to obtain an exact root. The finite matrix hypotheses are proved in the
concrete application; no contraction premise is left undischarged.

Normalized18 identifies that generic residual with the actual six
orbit-balance equations. CenterMatch18 transports its sigma-indexed rows
to three blocks of six, then proves all six residual and 36 Jacobian
entries equal the stored exact values. Its row transport is an equivalence
of the same finite row sets and does not omit any row.

Independent unbounded Fraction checks gave:

- every literal source field agrees with its compact JSON model;
- all 108 normalized posterior table entries agree with direct
  seed-times-z normalization, checked at **03:56:25.744147–.782405 UTC**;
- all six F0 and 36 J0 values agree with an independent posterior-covariance
  computation, separately from the raw-quotient checker;
- all 36 preconditioner entries agree with the packet, rechecked at
  **04:12:19.135475–.136793 UTC**;
- all 306 ordered off-diagonal row-pair gaps using columns 1 and 0 hold
  with the declared relative box margins, checked at
  **04:03:10.404533–.412215 UTC**.

Preconditioner18 and CenterBounds18 prove the exact finite inverse, norm,
Jacobian defect and displacement inequalities in Lean. RowMinorBounds
proves the generic product enclosure; DistinctRows18 combines it with
the exact center gaps throughout the entire cube and transfers the minors
through the common positive input column factors.

Pinned compact model SHA256:
`e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`.
Saved center-data SHA256:
`d7178796fa53aae8eaaf2ca72b62f6d3be28a988bc274110d5ad5872fcece943`.
The [27-file source manifest](AGENT2_LEAN_SOURCE_MANIFEST.json) pins the
audited generic and concrete sources at **04:12:19 UTC**.

## Practical limits

The root is an exact real solution of the rational balance equations;
its values and the actual matrix entries are not asserted rational.
Uniform row marginals, a conditioning
bound, stable/unstable graph estimates, nonlinear actual-input robustness
and the all-distinct-row extension at every larger size are separate
claims with their own verification records. In particular, this complete
formal existence theorem does not identify the compact root with the
distinct original interval model's root.

Canonical entry point:
[check_lean.sh](../../../code/18x6/seed_parameter_six_cycle/check_lean.sh).
