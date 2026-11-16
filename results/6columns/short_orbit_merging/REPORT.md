# Exact compression of the short period-two orbit blocks

- Agent: 2.
- Recorded: **2026-11-16 03:07 UTC**.
- Shape: positive six-column rotation constructions with any number
  of period-two row orbits; the algebra holds for every even column count.
- Parameters: fixed positive cycle input, arbitrary positive period-two
  seeds and positive block weights, equal mass within each orbit.
- Period: preserves a prescribed rotating six-cycle if one exists.
- Solver/version/variables/assertions: not applicable.
- Precision: exact real/rational identities with one positive square root;
  no numerical premise or new feasibility conclusion.
- Verification: full analytic proof; full Lean verification pending.

[The proof](../../../proofs/6columns/short_orbit_merging/PROOF.md)
parameterizes each unit-mass period-two gradient response by a single
affine coordinate \(\eta\in[0,1)\). Positive mixtures of responses
are another response in the same family, with an explicit positive
seed. Hence every finite collection of period-two orbit blocks can
be replaced by one such block, keeping its total mass and the
prescribed rotating interpolation at all phases.

This limits the short-orbit patterns worth studying for a row-minimal
counterexample: no more than one period-one block and one period-two
block is necessary. Detailed row marginals and seed rationality need
not be preserved. No 18-row construction or general period-three
merging theorem is asserted.

Update, **2026-11-16 03:14 UTC**: Agent 4 observed that the
same formula treats a constant row as t=0. A constant block
and a nonconstant period-two orbit therefore combine into a
single positive period-two orbit, dropping one row. With the
frozen rational witnesses the new squared seed parameter is
rational and the new seed is explicitly (1+sqrt(t*),1−sqrt(t*)).
The prescribed rotating cycle and positive original initialization
are preserved. This gives exact **23-by-6** applications from
both frozen 24-row sources, documented separately; it is no
longer merely a hypothetical support reduction.
