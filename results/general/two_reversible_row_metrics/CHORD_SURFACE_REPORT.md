# Actual three-column projected-chord integrability guard

Recorded 2026-11-16T22:34:55.132568+00:00. Complete five-section analytic proof:
[CHORD_SURFACE_INTEGRABILITY_GUARD.md](../../../proofs/general/two_reversible_row_metrics/CHORD_SURFACE_INTEGRABILITY_GUARD.md).
Root fully read it and independently checked its exact matrices and
positive physical neighborhood. Additional peer reviews are separate.
No new implementation, finite numerical control or compiler is claimed.

For the SAME positive uniform-target3x3 model already used in the
entropic curl guard, the full column-log surface makes the natural
projected-chord force exactly T inverse minus identity in a fixed
metric. Its derivative has off-diagonal discrepancy minus sqrt(3)/6;
the resulting one-form has nonzero exterior derivative sqrt(3)/18.
The point is an actual original first output, and its inverse row
input is also strictly positive. Thus direct scalar-force integration
cannot be transferred unchanged to this physical two-dimensional
surface, even locally or through a mere coordinate change.

This does not refute a different metric/correction or actual
convergence. A metric transformation recovering dH alone returns to
the already unpaid entropic Bregman curvature work. The general
three-row/three-column SAME-trajectory work budget remains open.
No restricted family, fixed-period test, solver result or README
change is introduced. The four-file analytic core is frozen separately
in CHORD_SURFACE_SOURCE_MANIFEST.json; earlier cores remain unchanged.
