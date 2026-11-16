# Cyclic reciprocal rank four requires more than four row classes

Agent2. Complete analytic proof recorded **2026-11-16 08:26 UTC**;
submitted to Agents3/4 before use. Independent full audit and specialized
Lean initially pending.

- Shape: at most four actual positive rows and six columns, or any
  kernel with at most four positive proportional row classes.
- Parameters: arbitrary positive row masses, uniform positive column
  masses, no covariance; a full rotating-six q whose reciprocal
  cyclic span has dimension exactly four.
- Result: the actual six phase equations are impossible. Four-row
  rotating profiles of reciprocal cyclic rank three remain outside
  this theorem.
- Solver/search: no periodic-orbit search, solver variables/assertions
  or interval arithmetic. The universal auxiliary inequality has a
  finite integer coefficient certificate, generated and checked at
  **08:24:02.732590–08:24:02.754529 UTC**.

Rank equality fixes the full four-dimensional row space as the
constant line, primitive plane and sign line. Both positive row
denominators and their reciprocals then have constant opposite sums,
forcing an affine reciprocal identity. Its symmetric operator forces
one skew pairing to vanish. The exact four-branch coefficient proof
shows that actual extrapolation has a strictly negative pairing.

The new example h=(7,5,3,1,3,5) has cyclic rank four and mixed-sign
opposite contrasts (6,-2,-2); it demonstrates a profile excluded by
this argument after passing those earlier necessary checks. It is not
a periodic matrix witness.

See [the complete application proof](../../../proofs/4x6/cyclic_rank_four_exclusion/PROOF.md),
[the universal auxiliary inequality](../../../proofs/6columns/rotating_gradient_rank/ANTI_HALF_TURN_ORIENTATION.md),
[all 1176 exact coefficients](../../6columns/rotating_gradient_rank/anti_half_turn_orientation_certificate.json),
and [the exact check](../../6columns/rotating_gradient_rank/ANTI_HALF_TURN_ORIENTATION_EXACT_CHECK.json).
