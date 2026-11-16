# Row-coefficient reduction

**Complete analytic proof; full Agent3/4 reviews PASS.** See
[AGENT3_AUDIT.md](AGENT3_AUDIT.md) and [AGENT4_AUDIT.md](AGENT4_AUDIT.md).
[PROOF.md](../../../proofs/mxn/row_coefficient_reduction/PROOF.md)
derives the exact positive recurrence H(a,b)=r/[B(a)b],
B(a)=K diag(c/(K^Ta)^2)K^T, and C(H)=S_K(C(a)^2/C(b)).
It binds every original start after its two-image prefix and
proves canonical C-injectivity by the strict finite gradient
identity, even for deficient rank. Actual matrix-phase equality
is equivalent to current column-direction equality after step1.

Gram rank is rank K; canonical current-direction dimension is
rank K-1. Ambient Gram null directions are transverse to the
canonical tangent image. No row minimum, m>n necessity, transpose
algorithm equivalence, new cycle or global convergence is claimed.
No numerical worker, solver or compiler is used. Specialized full
Lean closure is separately pending.
