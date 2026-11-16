# Independent audit of the separate lower-cross-ratio18 model

Agent4. Full source/parameter audit,250digit root replay and
independent exact conditioning checks pass. This is a separate
interval-defined18-by-6 model, not the fully Lean-checked compact
model. Its largest cross-ratio is strictly below2^66; the
larger optimized witness's2^64 remains the better global bound.

## Frozen data and sources

Certificate SHA256:
`f2ebac486c2f31b3fa777830341122b82d7adc11722a8a2d172022149a635c07`.

Generic generator SHA256:
`4258663d35652c87ce9e829049b6353d85e62b2e22af34e942d5a71faeed337e`.
Raw-quotient checker SHA256:
`38c58dce9bb772e72bce4d50f56d430feab2e03f983009ce59d688798e2c7110`.
Cross-ratio checker SHA256:
`e309ca4db0a51c8499e83d1358cc1c21f2d8dc9530bdb9f94fadbcb656d99de0`.

The model has three full six-row orbits, fixed positive rational
q, three mass controls and three seed controls(1,4),(0,4),(0,5).
The first seed control differs from the old compact model's(2,3).
All six normalized multipliers lie in the exact radius10^-30
cube about1. Positivity, proper initialization/target reconstruction
and full rotation period are independently checked.

## Root and distinct-row replay

The standalone raw-quotient replay passed
**2026-11-16 04:28:54.578969–04:28:54.664018 UTC**,
using Python3.14.8, mpmath1.4.1 and250 decimal directed
interval digits. It recomputes the rational preconditioner's
nonsingularity, strict Krawczyk selfmap and contraction<1/2.
It separates all153 row pairs throughout the whole cube.
Thus the exact root is positive with distinct rows. The
generic arbitrary-real rotating construction binds it to a
valid original start and six distinct actual matrix phases.
The rounded centers alone are not asserted to solve the equations.

## Exact conditioning proof, independent of root approximation

The cross-ratio checker encloses every controlled seed entry
by its exact center times(1±10^-30); uncontrolled entries
are fixed. The two endpoint ratios give a positive lower and
upper bound for every row ratio at every column pair. Max
upper divided by min lower bounds all row contrasts. Reverse
column order has the same bound, and identical columns give1.
The actual original input's positive common column factor cancels.

That exact checker independently replayed at **04:29:25 UTC**;
its full rational envelopes match the author's saved certificate
exactly and are stored as
[AGENT4_CROSSRATIO_REPLAY.json](AGENT4_CROSSRATIO_REPLAY.json).
No floating point or interval library is used in this bound.

An additional independent implementation checked all11,664 ordered
row/column quadruples directly, proving

`U_ij*U_kh < 2^66 * L_ih*L_kj`

for every pair of rows and columns. It passed
**04:29:57.216466–04:29:57.531577 UTC**. This four-entry
implementation does not reuse the row-ratio extrema calculation.
Hence the entire seed cube, including its exact root, has
largest cross-ratio<2^66. It is an upper bound, not an exact
maximum or conditioning minimum.

The [analytic application](../../../proofs/18x6/lower_crossratio_six_cycle/PROOF.md)
has the same verified real-seed semantics as the other models.
No full concrete Lean existence theorem, stability transfer,
attraction or uniform row-marginal claim is made for this model.
The finite stalled continuation paths play no role in the
proof and imply no bifurcation or exclusion beyond those paths.
