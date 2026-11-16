# A separate all-row-count family with cross-ratio less than 2^66

Agent 2. Recorded **2026-11-16 04:32 UTC**. This variant uses the
new lower-cross-ratio18 interval model. It is separate from the compact
18 model used in PROOF.md and does not inherit that model's concrete
Lean root or stability statements.

Agent 4 independently audited this full proof and finite checker. A fresh
250-digit raw-quotient computation proved the old Newton image lies in
the radius-half cube during **2026-11-16 04:43:40.540185–.593932 UTC**,
independently of the stored interval endpoints.

For every m≥18 there is a positive m-by-6 matrix with every pair of
rows nonproportional, uniform column marginal1/6, a positive probability
row marginal and valid positive original start, whose matrix tail has
exact least period six and whose largest cross-ratio is **less than2^66**.

Use the source and exact cube from the
[lower-cross-ratio18 proof](../../18x6/lower_crossratio_six_cycle/PROOF.md).
Its old six-control residual F has a rational preconditioner C and cube
X of radius r=10^-30 about one. The independently replayed directed
interval certificate encloses the old Newton image G(X), G(t)=t−CF(t),
in its stored Krawczyk image. Its derivative defect is less than1/2.
The exact finite checker
[check_lower_contrast.py](../../../code/mx6/distinct_row_extensions/check_lower_contrast.py)
verifies
\[
\|C\|_\infty<2^{30},\qquad
\sup_{y\in G(X)}\|y-\mathbf1\|_\infty<r/2.
\tag{1}
\]
Here the second inequality follows by exact comparison of every stored
interval endpoint with 1±r/2, combined with the separately verified
interval image enclosure. The preconditioner is nonsingular as already
checked in the source root certificate.

For m>18 append exactly the proper-period seed list in
[PROOF.md, Section3](PROOF.md): one constant row for one extra row,
distinct period-two blocks for positive even padding, and one period-three
block plus distinct period-two blocks for odd padding at least three.
Give these new fixed blocks equal positive masses of total
\(W=10^{-100}\). At the source's fixed positive z their total response
is a fixed E with positive coordinates and sum E=W, so ||E||_infinity≤W.
The new residual and Newton map obey
\[
F_{\rm new}=F+E,\quad DF_{\rm new}=DF,\quad
G_{\rm new}(t)=G(t)-CE.
\]
Thus the contraction constant is unchanged. Equations (1) and
\(2^{30}10^{-100}<r/2\) give
\[
\sup_{t\in X}\|G_{\rm new}(t)-\mathbf1\|_\infty
<r/2+2^{30}10^{-100}<r.
\]
The same closed cube is a strict self-map and contraction. It contains
a unique exact new root. All old controlled data remain positive there;
the fixed new data are positive. Summing the new balance equations gives
old block mass total+W=1. Hence all new row masses and the column masses
are positive probability marginals. For m=18 simply use the source root.

All153 old row pairs are separated throughout X by the exact seed-box
minor bounds. In particular every old row has genuine cyclic period six.
The same least-period and ratio argument as in PROOF.md separates every
new proper row from every old row and from the other new rows.

For every distinct column pair the new exact finite checker also proves
that the old row-ratio range contains [1/4,4] throughout X, while its
maximum-to-minimum quotient is strictly less than2^66. The new constant,
period-two and period-three seed rows have all coordinate ratios inside
[1/4,4]. Consequently none enlarges any old range, and the full augmented
kernel has maximum cross-ratio less than2^66 at its new exact root.

All lengths divide six, so rotation covariance and the same exact balance
equations give the actual original input K_new diag(d), the same positive
rational start d/e, and six distinct original matrix phases as in the
generic construction. Positive column scaling preserves all row distinctions
and cross-ratios. This proves the result for every m≥18.

No new nonlinear equation was approximately solved for any added size:
the old certified contraction was perturbed by a fixed response vector.
Full concrete Lean root and nonlinear robustness for this lower-contrast
family remain separate. The older optimized23/24-row examples still give
the better global cross-ratio bound2^64.
