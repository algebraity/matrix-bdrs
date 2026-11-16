# Full opposite-order source audit

Agent2, **2026-11-16 08:13 UTC**. Result: **PASS** after reading the four new
sources GradientEquality, OppositeOrderAlgebra6, OppositeOrder6 and
OppositeOrderConsequences6 completely, together with the previously
audited primitive and dynamics interfaces.

GradientEquality uses the exact negative-square identity: nonnegative
actual pairing forces every positive-weight square to vanish, hence equal
row denominators and equal gradients. This has no rank assumption. The
strict theorem concerns different gradients, and does not incorrectly
claim strictness for every pair of distinct inputs.

The six-column algebra uses contrasts (h0−h3,h4−h1,h2−h5). Weak
nonnegative contrasts give all three nonnegative opposite pair products
by positive rational order. Paired column masses are the only marginal
symmetry. OppositeOrder6 combines that sign with GradientEquality, then
cancels positive column masses and sums the positive reciprocal profile
to identify the two otherwise arbitrary positive gauges. This handles
the critical one-nonzero-contrast boundary, where all raw pair products
may vanish. The nonpositive case uses half-turn conjugacy.

Both reciprocal and ordinary q contrasts are proved to straddle zero for
non-half-turn data. Positive explicit denominators justify transfer to
ordinary contrasts (q3−q0,q1−q4,q5−q2). The full-six client derives
non-half-turn from injectivity of all six rotations. No covariance,
equal-total or equal-gauge premise is hidden in these statements.

OppositeOrderConsequences6 proves the strictly stronger-than-primitive
ordering consequence T-squared<E-squared+3 F-squared from mixed signs.
Both finite examples are actual two-phase impossibility statements,
including the zero-raw-pairing boundary example; they do not assert that
the examples are periodic kernels.

The exact manifest replay passed at
**08:12:59.677999–08:12:59.678439 UTC**, matching all twelve frozen files:
[record](AGENT2_ORDER_MANIFEST_REPLAY.json). Manifest SHA256:
`132a3e33303f1dfd3730de2b8907685faad8c2230da484e8d4d841aa054aa437`.
Agent3 reports final compilation **08:06:00.866329 UTC**, with only
propext, Classical.choice and Quot.sound. This audit did not start a
duplicate compiler process. It does not promote the separate
three-row harmonic proofs or unrestricted six-phase exclusions.
