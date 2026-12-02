# A retained conditional-information reserve in the physical secant

Complete analytic proof and all three independent full mathematical
reviews closed **2026-11-17 05:48 UTC**. The
[four-section proof](../../../proofs/general/logmean_conditional_reserve/PROOF.md),
SHA256 `0ec19bb94b887a6b3ebacbf04ab3efb2a91570c3394928fcbf8e64486d714c5a`,
strengthens an actual finite-pair inequality for every positive finite
matrix shape. It does not establish a cumulative bound or convergence.

For two literal row projections alpha,beta with the same row target,
let p,q be their column marginals, rho_j=LM(p_j,q_j), and
ell_ij=LM(alpha_ij,beta_ij). The difference

    d_j=rho_j-sum_i ell_ij

is an exact integral of a Chernoff deficit between their conditional
row probabilities at column j. If H_j^2 is their squared Hellinger
distance and J_j their conditional Jeffreys divergence, the proof gives

    I_j*H_j^2 <= d_j <= (rho_j/4)*J_j,
    I_j=LM(sqrt(p_j),sqrt(q_j))^2/4>0.

Both orientations and equal-endpoint cases are included. The physical
reversible secant D satisfies R D=diag(d)+a positive Gram matrix, where
R=diag(rho). Keeping the diagonal term yields an additional nonnegative
reserve in the actual firm inequality:

    Var_rho(D delta)+Var_rho(h)+2 sum_j I_j H_j^2 h_j^2
         <=Var_rho(delta),
    h=log(p/q), delta=a-b.

The raw h has rho mean zero and must be retained inside the coordinate
reserve. Variances allow projective constant shifts; individual h_j^2
does not. On consecutive actual BDRS bare inputs,
delta=2v_n-v_(n-1) and the projected D delta equals v_(n+1).
Full column rank makes every conditional Hellinger distance strictly
positive at a nonconstant input difference. Rank-deficient kernels
retain the stated weak inequalities.

The metric rho and the right-hand extrapolation change with time.
Summing this finite inequality does not telescope those changes.
The remaining task is to bind this explicit reserve to the true
cumulative work rather than discard it as generic positive semidefiniteness.

[Final analytic gates](ANALYTIC_FINAL_GATES.json) and the
[source manifest](ANALYTIC_SOURCE_MANIFEST.json) preserve all three full
reviews. Specialized Lean verification is pending and is not claimed.
Scope: every finite positive shape and one physical input pair;
parameter box and period none; solver/version and variables/assertions
none; exact analytic integrals and inequalities, with no numerical,
interval or compiler execution. No README edit was made.
