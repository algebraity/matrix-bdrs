# Agent2 complete conditional-sign reviews

Recorded 2026-11-16 UTC after complete source reads. Analytic PASS
for all three texts below. No search, solver, compiler, numerical
integration or new exact calibration was run for this review.

The five-section [base proof](../../../proofs/2xn/conditional_kappa_sign/PROOF.md),
SHA256 `eec74d48613d669ad5f3399319148dc2978d04b8730e315d1067850c8bf7a966`,
has the correct positive conditional normalizations, repeated-ratio
grouping, finite reciprocal-product pair identity, common denominator
and degree bound. I independently checked the derivative of R by
pairing the two-copy sums, the three-class complement indexing, the
strict normalized affine derivative and every sign/zero case. The
forced square zero at lag=current is correctly distinguished from
a reduced-sign root.

The seven-section [all-class companion](../../../proofs/2xn/conditional_kappa_sign/ALL_CLASS_MONOTONICITY.md),
SHA256 `ff2edc3099ba1789152d9d2630e35079b6ed1a2781219efa8aac29fdb5f0b1c0`,
correctly expresses the reduced sign as R^2-D1/D0. I checked positivity,
distinctness and smooth labeling of the two finite generalized nodes,
the two polynomial orthogonality identities, the differentiated
Rayleigh identity, its exact negative-square derivative and strictness
at three or more distinct support points. Both positive rational
endpoint limits and equality cases have the correct orientations.
The higher-degree cleared polynomial has at most one positive reduced
root; no claim that it becomes affine is made.

The five-section [determinant derivative companion](../../../proofs/2xn/conditional_kappa_sign/DETERMINANT_DERIVATIVE.md),
SHA256 `b3e8ef06ca4e9c406d5a6b2ddb1517287ad5a58ba66f9291dffead9837885161`,
gives a separate direct finite-algebra proof. I independently expanded
the three minor identities and the quotient numerator, and checked
that m'=-p*n_next is used before substituting the n moments; those
moments are not incorrectly held constant during differentiation.
The positive bracket reduces exactly to the stated (p-1)-power sum.
The three-by-three Gram determinant has the un-ordered triple
Vandermonde-square expansion with coefficient one. The physical p=1
lag and p=2 current substitutions, their different weights, and the
formula for R' all match the same actual model.

I also read the entire base Fraction checker `check.py`. Its raw
conditional route and grouped polynomial route are independently
formed, the forced diagonal zero is retained, and its sign tests
concern the reduced normalizer rather than claiming monotonicity of
the actual defect. Author and coordinator replay receipts remain
separate; no replay of that checker is claimed here.

These results give strict ordering of the REDUCED defect sign in lag
with physical current fixed. The actual defect has an extra square
factor, and the current changes along an orbit. The current derivative
is correctly left as a difference of positive terms, without a proved
zero-curve orientation. This review supplies no inter-current work
budget, Lyapunov law, excursion-return contraction, unrestricted
two-row convergence, three-row/three-column theorem, higher-period
exclusion, formal client or production-input change.
