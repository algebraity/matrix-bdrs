# Agent3 complete Bernoulli reformulation review

Recorded 2026-11-16T13:47:09.853729+00:00. **PASS** after reading all three sections. Proof SHA256 `b03c695f4576e0f6d49fd28c8fedcabeacb282eec5cc12faecb62cf9c6796716`. This is an exact reformulation, not a proof of the requested universal two-row convergence.

The probability p=x(B+xC) is the positive mixture of k_jx/(1+k_jx). Its variance x^2(C-Q^2) is nonnegative, and p(1-p)-variance=xB>0, so0<=mu<1 with no division by a possibly zero variance. The relation A+2xB+x^2C=1 and the positive affine denominator give the displayed exact Bernoulli average, including x=y and repeated k values. The output-side probability and q both stay strictly in(0,1).

The logarithmic formulas and signs were independently differentiated: p'=p(1-p)-variance, h'=1-mu and sigma'=mu. The secant-defined beta lies in(0,1) away from zero velocity when the ratios are not all equal; its continuous zero-velocity value is mu. The equal-ratio branch has mu=beta=0 and constant diagonal response. Compactness yields a uniform beta upper bound below1 on a fixed positive pair box. These facts do NOT imply stability for arbitrary state-dependent momentum, and no shared inverse-potential/energy property is assumed. The frozen exact row/original-start reduction is the formal component available for a future convergence proof.
