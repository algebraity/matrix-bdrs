# Agent4 independent literal quartic-profile audit

**PASS**, recorded **2026-11-16 06:10 UTC**. I read both literal
profile packets and the full production profile checker. Its raw625
expansion replay passed at **06:04:55.572883–06:04:55.576406 UTC**.
My separate sparse-convolution branch in the
[generic exact checker](../../../code/5columns/cyclic_quartic_center_reduction/check.py)
passed at **06:06:33.665443–06:06:33.675038 UTC**, along with the
SOS identity, cyclic counts and degree-five slice checks.

The frozen profile packet SHA256 is
`03825001e2fc6dfb0d66a97ecbc32ef5606b8f88cbc95709f0614aa0777e5a2b`.
Root profile checker SHA256:
`80be055c37ac55d8da9b9a41407461390d5e9aa05221e3432f2449447fe09e8a`.
Independent convolution/core checker SHA256:
`ba4e1ad400e9e434aba1b73a87e4be309e75741e2464230935672169f2bb452b`.
The complete finite output is in [exact_check.json](exact_check.json).

At each q exponent pattern(14,13,0,10,0) and(13,12,0,9,0), with
c=(1/6,1/6,1/6,1/6,1/3), both expansion methods agree on all70
quartic coefficients. Exactly57 noncentral coefficients are positive,
12 noncentral coefficients are zero, and the central coefficient at
(1,1,1,1,0) is negative. Cyclic coefficient invariance holds. The
uniform moving value is strictly positive and equals
4*scale^4*S^3*sum_{j<4} yj*zj; the integer input scales are1024/512.
The exact normalized target is negative and the fiber slope is zero.

The independently audited
[central-quartic proof](../../../proofs/5columns/cyclic_quartic_center_reduction/PROOF.md)
therefore gives a direct polynomial nonnegative separator for both
actual row-response models. In fact its positive uniform value gives
strict positivity for every strictly positive moving seed. The full
phase-averaging interface needs invariant c and all four actual phase
equations, as explicitly stated in that proof. It removes an old-kernel
covariance premise and yields the prescribed-profile contradiction for
arbitrary positive row count and row marginal.

The search packets record five separator variables and21 assertions
per exact LRA query, Z3 5.4.1.0. This audit runs no solver: variables/
assertions0/0, Python3.14.8 unbounded integer/Fraction arithmetic,
no interval approximation. A returned model is used only through its
independently checked finite values and the complete analytic proof.

These are alternative certificates at two already excluded profiles.
The first profile has a separate completed older Lean theorem; the
new quartic proof/literal bindings are not promoted to full Lean by
these arithmetic checks. No new parameter point, periodic matrix,
uniform-row example or universal C4 exclusion follows. The coordinator's
forthcoming literal-profile exposition receives its own text review.
