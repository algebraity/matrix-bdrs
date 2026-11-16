# Agent 2 independent compressed uniform-row audit

- Shape: N by6, with N the exact251-digit integer in witness.json.
- N modulo6: **3**, so N is not divisible by six and is not coprime to six.
- Marginals: uniform row1/N and column1/6; total one.
- Initialization: identical positive rational six-entry source start.
- Independent replay: **2026-11-16 05:11:58.402854–.546872 UTC**.
- Arithmetic/version: unbounded exact Fraction/integer, Python3.14.8.
- Solver/variables/assertions/interval precision: none.
- Verification: 24 positive integer counts summing to N; integer input;
  exact eight ORIGINAL updates with multiplicities in every column sum;
  six distinct phases; same start; exact largest cross-ratio2^64: **PASS**.

The full checker source was read. It keeps one actual per-copy matrix
row for each old group, rather than its aggregated row; the integer
multiplicity is applied to each column denominator. Its uniform row
factor is exactly1/N. This matches the expanded original algorithm.
The all-time implication follows from the exact grouping/lift identity,
not just the finite return check.

The [complete proof](../../../proofs/mx6/explicit_uniform_replication/PROOF.md)
retains exactly24 input row directions. The matrix is defined by its
24 integer representative rows and positive integer multiplicities;
no N-row array is generated. No requested-small-size uniform result or
all-distinct-row assertion is made. The literal Lean binding is separate.

Witness SHA256:
`00413112a80e99836267f152c938f496b82036963df32ae330392145b59e433b`.
Checker SHA256:
`0f5e0818bd3c39e2458be885c50bc3d641b587476a25dd73679efc3d20453d25`.
