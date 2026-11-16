# Agent4 full half-line positivity audit

Complete five-section proof
`5a556491ee753806bc6e3f1736cdcd6569303f41a501279338dfdcdced9ac363`
and complete checker
`6de9d96af316fe453cc81f6b52b00ab768885062d8257566a27f49bb36104410`
read: **PASS**, 2026-11-16 UTC. All four frozen files match manifest
eff03e74; [source check](AGENT4_SOURCE_CHECK.json).

Real factorization and the two-term norm product identity prove the
claimed half-line representation, including zero, zero roots, repeated
positive roots and negative roots of either parity. The conjugate quadratic
factor formula has the correct signs. The different parity of the highest
degrees prevents leading cancellation, giving the exact degree bounds.
Real rank-one Grams establish completeness; full PSD Gram ranks preserve
the same cone. All six displayed quintic coefficient equations match
the direct quadratic-form expansion.

The full principal-minor criterion is correct, including singular matrices;
leading principal minors alone do not suffice. The six positive evaluation
knots are used ONLY to normalize a globally nonnegative nonzero polynomial,
not to infer positivity from samples. Degree at most five ensures their
sum is positive for every such nonzero polynomial. The linear normalization
therefore removes exactly the zero/scaling ambiguity over real data.

The chosen weighted-pair and zero-sum triple applications have the stated
degree bounds and rely on the separately audited weak hierarchy. Every
actual nonconstant cyclic word has at least three distinct physical ratios,
so their nonzero one-sided polynomials cannot have enough positive zeros.
This does not assert existence of a separator for every pair, triple or
word, a rational certificate on singular faces, or any solver verdict.

The complete exact checker independently replayed 28 controls, 20 norm
products, 392 original principal minors and 27 normalizations;
[replay](AGENT4_REPLAY.json). The two-positive-root polynomial is correctly
identified as a cone control, not an actual phase certificate. No solver,
compiler, numerical root or production source change was used. Specialized
Lean/query binding, any specific word exclusion and global convergence
remain separate.
