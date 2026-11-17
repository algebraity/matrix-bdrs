# Agent4 complete read of the chord binding/formal routes

**PASS**, 2026-11-16T22:34:32.756799+00:00. Read all eight sections of each route, source-pinned
in [AGENT4_CHORD_ROUTES_AUDIT.json](AGENT4_CHORD_ROUTES_AUDIT.json).
No calibration, compiler, solver or numerical evaluation was run.

The binding route f2874fd8 gives the exact covariance determinant as
X1 X2 Y1 Y2 (X2-X1)(Y2-Y1) times the positive unnormalized Hankel Gram.
The common-denominator coefficient matrices reproduce all three raw
functions, and their determinant signs match. Repeats and two classes
are included. The matched-lag solve and physical output target use
the SAME finite kernel and have all required positive domain guards.
The new weighted speed inequality cancels the square roots correctly;
its kernel factors cannot be dropped on inward S>R. The independent
raw response derivative (12) has the required Y/S, Delta squared,
normalizer squared and variance factors. Both orientations follow
from the stated ordered kernel comparison.

The final formal route ec910e58 uses the already proved GLOBAL diagonal
correlation bound, not its older between-inputs corollary. The finite
centered curve, projection/chord derivatives, matching projected force
and both nonturn/turn/rest arguments reproduce the full analytic proof.
The projection sign correctly differentiates in its SECOND endpoint b.
The actual inverse is used on J, and the proposed compact descent
instantiation on the subtype J times J correctly avoids a false total
inverse continuity assertion. Finite extrema, constant kernels, actual
original scalar seeds and original equal-total matrix completion retain
the intended unrestricted positive two-row scope. These are sound
implementation plans, not completed new machine-checked results.
