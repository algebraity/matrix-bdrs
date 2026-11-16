# Weak phase separators for two-row cycles

Complete analytic proof recorded **2026-11-16T15:20:28.814286+00:00**, with independent full review pending. [Proof](../../../proofs/2xn/weak_phase_separator/PROOF.md), [source manifest](SOURCE_MANIFEST.json).

Every actual nonconstant positive two-row periodic word needs at least three distinct column ratios, by the complete two-column-class convergence theorem and exact scalar realization. A nonzero one-sided rational combination of two phase responses has a numerator of degree at most4, hence at most two distinct positive zeros. A zero-sum combination of three responses has a numerator divisible by k, with quotient degree at most5 and the same root bound. The positive orbit equations would force every physical column ratio to be a zero, a contradiction. Identically zero combinations are exempt; repeated phase values are allowed.

Thus any weighted two-phase combination, or zero-sum three-phase combination, must either be identically zero or change sign across the positive column-ratio axis. This is an all-period necessary condition, not an all-period exclusion. The general support hierarchy and the role of the already proved convergence theorem are explicit in the proof.

No solver, compiler, numerical worker, approximate root, stored solver proof or floating-point arithmetic is used. Specialized Lean binding remains pending. No running query has been modified, and universal two-row convergence remains open.
