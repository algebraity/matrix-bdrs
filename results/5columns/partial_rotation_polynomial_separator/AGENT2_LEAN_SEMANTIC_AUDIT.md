# Agent 2 audit of the fixed-profile formal interface

Full semantic and literal-data audit: **PASS**, recorded
**2026-11-16 05:38 UTC**. Updated **05:39 UTC**: Agent 3 completed all
seven new modules, with final six-column object at
**05:37:39.901253 UTC**, standard axioms only. I read the final
[verification report](../../../proofs/5columns/partial_rotation_polynomial_separator/VERIFICATION.md)
and independently checked all **19 frozen-file hashes** at
**05:39:15.985377 UTC**, with no mismatch. The manifest SHA-256 is
`ef76327d4231e7cf70696d0d43f87df4215e5e9ebb4cf46ed9be2581b1f207ec`.
This is a semantic/data/fingerprint audit; I did not duplicate the
separately recorded kernel replay.

I read all seven new source modules, including the separately split
weak and strict top statements, their common denominator/phase model,
and the six-column fixed-pair application. I also read the complete
`normalized_gradient_target` dependency and coefficient emitter.

The literal model is exactly Q=(16384,8192,1,1024,1),
c=(1/6,1/6,1/6,1/6,1/3),
z=(67108864,1/1024,64,32768,1), and Z=1024z. The target agrees with
the frozen weak/strict packets. The row response uses integer-scaled
Z in both numerator and denominator, which cancels as required.

`phaseQ(t)` and `phaseInput(t)` use all four inverse rotations. The
proved identity input(t)=Q(t+1)^2/Q(t+2) is the correct next-output
convention; ordering the temporal phases by t decreasing produces
the usual forward rotation. Since the tops require all four
transitions, no phase is omitted or accidentally replaced by a
diagonal-map equation.

`OrbitModel5` derives each normalized gradient from the actual phase
equation and Euler's identity. It then interchanges finite sums and
reindexes the row denominators to obtain the positive response mixture
with weights r_i/sum(r). Thus no probability or equal-total assumption
on r, kernel covariance, extra row structure, or unverified existence
premise remains. Scaling the input by1024 scales the positive phase
gauge by1024, exactly as Sinkhorn homogeneity requires.

The two polynomial modules prove identities from the literal
definitions using `ring`, followed by positivity and exact target
arithmetic. Their coefficients are not trusted merely because the
emitter wrote them. An independent unbounded-integer polynomial
convolution, with no emitter/search imports, matched **all120 weak
and210 strict terms**, both vectors, and both exact targets during
**05:37:17.691645--05:37:17.699204 UTC**. The
[data audit](AGENT2_LEAN_DATA_AUDIT.json) pins their source hashes.

Each top then contradicts the positive row mixture. The weak top uses
strict response positivity and target zero; the strict top uses the
independently generated strictly negative target. The six-column
top merges columns4/5 by addition and uses their equal fixed
direction1. Their gradients sum and their uniform1/6 masses sum to
the literal1/3 fifth marginal. Proportional fixed columns are not
assumed.

These statements exclude this **fixed four-phase rotating profile**
for all positive finite kernels/row counts and arbitrary positive
phase gauges. They do not formalize the quantitative q/marginal box,
the new boundary-face reduction, or universal C4/nonconvergence
claims. The six-column specialization currently has uniform column
mass; the analytic merge allows general positive fixed-mass splits,
which is a separate stronger scope.
