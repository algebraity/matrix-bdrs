# Agent2 full positive-image energy obstruction audit

**PASS all five proof sections and the complete rectangle checker.**
Own exact-rational/two-original-update plus 150-decimal-digit directed
replay is in [AGENT2_REPLAY.json](AGENT2_REPLAY.json).
[Exact comparison](AGENT2_COMPARISON.json) matches all 624 rectangle
endpoint/bound hashes, the exact rational Riemann sum, potential
interval, physical data, original input/start and energy lower bound.
No solver, unchecked quadrature or midpoint error estimate was used.

Both scalar transitions use the same fixed positive physical kernel
and marginals. All four states lie strictly in the image interval,
so the tested pair has the asserted positive predecessor. The exact
p(current)>a condition and monotonicity keep the whole old-integration
interval strictly above balance. Thus the log denominator in the
secant mean stays positive throughout, with no unhandled removable
singularity.

Each directed rectangle encloses its entire closed rational interval.
The positive pair-variance identity avoids cancellation, and every
subsequent interval operation has its positivity checks. Summing
the rational widths times exact dyadic upper endpoints bounds the
true integral from above. The potential is a separate finite-log
expression bounded from below. The resulting old length<1/20 and
potential gain>1/400 imply energy gain>1/800 after discarding only
the nonnegative new kinetic. Both literal original matrix updates
and canonical row-coordinate translation are exact.

This rejects the proposed one-step corrected energy on the first
positive pair image. Its from-rest theorem remains valid. Deeper
images, eventual or block dissipation and global convergence are
not settled; no periodic orbit or BDRS divergence is asserted.
