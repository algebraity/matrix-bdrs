# Agent4 full row-coefficient reduction audit

Recorded **2026-11-16T12:12:02.518116+00:00**. All five sections of the [complete proof](../../../proofs/mxn/row_coefficient_reduction/PROOF.md), SHA256 `546cfcd8a1bb8381801a0c9a4d2e06ad8376242c8da85b4e8e7b145f4e9e66f3`: **PASS**. Exact finite algebra and differential/compactness arguments; no numerical solver or compiler was used. The complete specialized Lean closure remains pending.

The identity C(a)^2/C(b)=diag(c/(K^Ta)^2)K^Tb gives H(a,b)=r/[B(a)b] and the exact semiconjugacy C(H)=S(C(a)^2/C(b)). Positivity of every B entry/denominator and degree(2,-1) homogeneity hold on every positive row pair. The finite weighted-square identity proves B=-Hessian(sum c log K^Ta), kerB=kerK^T and rankB=rankK with no full-rank hypothesis.

The negative-square gradient identity makes C projectively injective on the canonical A(z)=r/(Kz) image, even for deficient K. If C(Az)=theta*C(Aw), it equals C(A(theta*w)) by homogeneity, forcing Az=A(theta*w). Compact normalized canonical images extend to nonnegative z of sum1 because K is strictly positive; normalizedC is continuous and injective there, so its inverse on that image is continuous. No ambient positive-cone inverse is claimed.

For EVERY original positive start, Q0=1,Qprevious=1/v_initial and a^t=A(z^(t-1)) for t>=1. The H recurrence starts at t>=2; no reachable a0 is assumed. The original matrix at t>=1 equals diag(a^t)Kdiag(C(a^t)). Positive K makes this matrix a projectively injective function of a, while canonical injectivity through C identifies currentQ directions. Thus actual matrix phase equality, row coefficient direction equality and cumulative-column direction equality agree after the first update. The coefficients a are cumulative canonical coefficients, not incremental original row updates.

DA has rank k=rankK; its canonical image has dimensionk, with a genuine radial direction. DC has zero kernel on its canonical tangent image by the displayed positive quadratic form, so both current direction images have dimensionk-1. Ambient null Gram directions are transverse. The product-of-images statement is not an attractor dimension claim.

A positive periodic row H profile gives the reciprocal gauge eta^-1 column recurrence. Every row phase is projectively canonical because it is an H image. Equality patterns and least periods therefore transfer; the generic M=Kdiag(q0), start=q0/qprevious realization gives the same least nonconstant matrix tail. This is a conditional algebraic equivalence with no new constructed cycle, minimum row count, m>n necessity, global convergence/rank-two claim or auxiliary scalar-growth deduction.

Reviewed the subsequent wording-only Section2 correction at **2026-11-16T12:12:55.009412+00:00**: homogeneity rewrites the RIGHT side as C(A(theta*w)). The argument and all other statements are unchanged; the header hash now pins that corrected version.
