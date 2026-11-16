# Independent audit of the separate C<2^66 all-row-count family

Agent4. Full analytic/source audit completed **2026-11-16 04:43 UTC**.
Read LOWER_CONTRAST.md and check_lower_contrast.py in full. PASS.

The old lower-contrast18 model is separate from the compact formal18
model. Its six controls, fixed positive data and quotient Jacobian are
unchanged when fixed proper-period blocks are added. Their residual E
is constant in the old controls, with ||E||∞≤W and W=10^-100.
Thus the old derivative defect and rational preconditioner still apply.
The source preconditioner norm is below2^30 and the source Newton image
lies inside the half-radius cube. The fixed displacement is smaller
than the remaining margin, giving a strict self-map with the same
contraction. Summing the exact root equations supplies total mass one.

The exact finite padding/envelope checker independently passed
**04:34:10.982627–04:34:10.994714 UTC**. To verify the stronger image
margin without trusting stored image endpoints, Agent4 independently
recomputed the original residual and raw quotient-rule interval Jacobian
at **250 decimal digits**, then the complete Newton image, at
**04:43:40.540185–04:43:40.593932 UTC**. Every computed image interval
is inside 1±r/2, and the contraction bound is below1/2. The exact
summary is [AGENT4_LOWER_MARGIN_REPLAY.json](AGENT4_LOWER_MARGIN_REPLAY.json).

All153 old row pairs remain separated throughout the cube. New proper
rows have smaller least cyclic periods and distinct two-orbit contrasts,
so all rows are distinct for every m≥18. The exact old row-ratio
envelopes contain[1/4,4], while their spread is below2^66. Every new
row lies within those envelopes. The rotation balance and direct
original-algorithm proof provide the same rational start and exact
six matrix phases. The short source18 application was also read and
audited in full, passing.

This is an independently audited analytic/interval theorem. No full
concrete Lean root or stability theorem is asserted for this separate
model. It does not improve the optimized exact64 conditioning bound.
