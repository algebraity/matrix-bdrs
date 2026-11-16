# Compact quadratic tail certificate audit

Agent3, recorded **2026-11-16 06:33:13.988877 UTC**. Full analytic proof
COMPACT.md and standalone compact checker independently read. Fresh replay
passed06:33:13.982690–06:33:13.988877UTC, Python3.14.8, unbounded integer
arithmetic. All real t≥4096, positive finite m×5, period4. Solver/version,
variables/assertions and interval precision:N/A. New literal Lean pending.

The literal V=(-192,t²+1920t+8000,−523456,128t+896,320), polynomial Z,
uniform-moving cubic A and target cubic T match direct algebra. The
checker independently reconstructs625 numerator selections and all70
seed coefficients. It checks C4 invariance and all727 exact translated
coefficient entries for the69 strict noncentral polynomials, plus the
strict uniform cubic and negative target cubic. The criterion therefore
covers the entire real parameter tail, rather than finitely many points.

The fully formal generic C4 center/phase criterion is a separate frozen
result. Binding these new polynomial literals requires exact coefficient
identities and sign proofs, being developed in the matching Lean directory.
The compact vector is different from the preserved high-degree vector;
its proof does not identify their literal coefficients.

The stated marginal strip and four-column corollary are analytically
sound: the fixed coordinate320 is positive, the target numerator is
negative, and removing its positive fixed-coordinate term makes the
fresh four-column numerator more negative. The positive four-column
phase mixture must be proved directly; a zero fifth marginal is not a
positive five-column problem. Continuity of all strict signs gives the
claimed relative open direction/common-marginal neighborhoods, without
a uniform radius or an actual-matrix convergence assertion.

[Full compact proof](../../../proofs/5columns/parametric_quartic_tail/COMPACT.md).
Compact packet SHA256 cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad.
Checker SHA256901ec13fac9a81753b66672aed2f6f7cbb6c1f4f07cc15bd0de9282aa2c43888.
