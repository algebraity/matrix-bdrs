# Parametric quartic-tail semantic and exact-code audit

Agent3. Recorded **2026-11-16 06:16:10.914854 UTC**. Arbitrary positive
finite m×5 kernels, fixed four-moving/one-fixed phase profile, every
REAL t≥4096; period4. Solver/version, variables/assertions and interval
precision:N/A. Pure unbounded integer/Fraction replay, Python3.14.8.
Specialized Lean binding remains pending.

The full analytic proof and standalone checker were read independently.
The input z=(t²,8/t,t/128,4t,1), scale128t, polynomial Z and normalized
weighted target all agree exactly with the original phase recurrence.
The finite Euler identity cancels every phase gauge and the total row
mass, yielding a positive normalized mixture of actual seed responses.
It requires neither covariance of the original kernel nor row-probability
normalization. The fixed-coordinate six-column merge is also valid.

The checker directly enumerates625 selections from four linear row
forms, counting each selected coordinate to form the five numerator
features. It reconstructs all70 seed coefficients, verifies C4 invariance,
12 identically zero noncentral polynomials and all1902 translated signs
for the other57. Translation is the exact binomial identity t=4096+u,
not evaluation at sampled parameters. The positive fixed separator,
zero-slope/uniform polynomial identity and the degree26 negative-target
polynomial are independently checked with exact polynomial operations.
The source-profile proportionality comparisons are provenance checks;
the proof of continuum signs does not depend on them.

The standalone replay passed **06:16:10.881565–06:16:10.914854 UTC**.
Together with the independently audited cyclic quartic SOS/averaging
inequality and actual phase-mixture proof, this establishes the full
analytic exclusion for the stated real parameter tail. The threshold is
sufficient for this particular vector. No universal C4/convergence or
smaller-threshold assertion is inferred. Full generic/literal Lean is
being built separately, preserving the frozen earlier point theorem.

[Full proof](../../../proofs/5columns/parametric_quartic_tail/PROOF.md).
