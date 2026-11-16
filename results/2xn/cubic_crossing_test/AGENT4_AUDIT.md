# Agent4 full analytic and source audit

Full five-section proof
`a1a66c1bd2f0485dd47c6bdbe2d22ae61e2de9bd5c8049050a0a900d2de67350`
and complete checker
`4e04df2f9b28b9d91e85edaa500f1b50756636d8b5e01ee81a91679322306530`
read: **PASS**, 2026-11-16 UTC.

The linear/quadratic branches correctly distinguish a positive-axis sign
change from a zero at the endpoint or an interior touching root. Factoring
positive k handles the cubic zero-constant branch. For equal nonzero endpoint
signs, crossing requires two positive simple roots; the discriminant and
middle-coefficient criterion is exactly equivalent. The proof of the
discriminant factorization includes its leading-coefficient scale, and the
sign reversal leaves the criterion invariant. All zero, lower-degree and
repeated-root cases are covered.

The application uses the separately audited actual pair-response numerator
with the correct signs and temporal indices. A zero polynomial remains an
explicit alternative unless least period excludes identical phase triples.
The resulting guard is necessary for an actual shared positive measure;
no sufficiency, all-period exclusion or convergence follows.

The complete original checker independently replayed at
15:45:04.001871–15:45:04.007808 UTC: 132 factored controls and 18 actual
noncyclic response pairs. [Replay](AGENT4_REPLAY.json).

A separate [auditor](../../../code/2xn/cubic_crossing_test/independent_sturm_audit.py)
uses exact Euclidean polynomial division, square-free multiplicity factors
and Sturm sign variations at 0+ and positive infinity. It does not use the
discriminant classification to count roots. All 2,401 coefficient quadruples
in [-3,3]^4 match the proposed test exactly, including zero polynomials,
zero endpoints and repeated roots. This passed at
15:45:04.198656–15:45:04.576378 UTC; [independent check](AGENT4_STURM_CHECK.json).
The finite enumeration supplements the universal analytic proof. No solver,
compiler, production assertion or earlier frozen file was changed.
