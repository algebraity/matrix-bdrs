# Strict outgoing velocity scattering at the directed-path boundary

**Analytic result, fully reviewed; specialized Lean remains pending.**
For every fixed nonnegative matrix

    K_d=[[1,1,d],[0,1,1],[0,0,1]], d>=0,

and EVERY positive cumulative starting pair, the three actual raw
multiplicative velocities converge to finite positive limits satisfying

    r_infinity>h_infinity>k_infinity>0.

Their logarithms have finite total variation. There are positive
constants Ahat_j and a rate 0<rho<1, depending on this history and d,
such that

    Q_n,j=Ahat_j*(R_infinity,j)^n*(1+O(rho^n)).

The literal matrix output converges exponentially to I. At original
common uniform total C>0 and every positive original auxiliary, the
WHOLE SAME-original matrix history converges exponentially to (C/3)I,
with both margins. Fixed positive row/column gauges preserve the raw
velocities, so the strict ordering also holds for weighted acyclic
supports containing BOTH consecutive path edges, in topological order.

The [complete proof](../../../proofs/3x3/directed_path_boundary_convergence/STRICT_VELOCITY_SCATTERING.md),
SHA `3b842752`, has four sections /211 lines. It first derives raw
velocity bounds and total variation from the already closed actual
finite-work budget, including the shortcut. If either adjacent limiting
gap vanished, the opposite strict outer gap would make one interaction
exponential. A one-sided future-tail bound would then prevent the other
position logarithm from tending to minus infinity. This excludes both
equalities without assuming a sign for the instantaneous velocity gaps.

Root, Agent2 and Agent4 each independently read the complete proof and
passed its mathematics, actual history, indices and SAME-original
scope. Their pinned receipts and the unchanged earlier 24-file packet
are included in [STRICT_SCATTERING_SOURCE_MANIFEST.json](STRICT_SCATTERING_SOURCE_MANIFEST.json).
[STRICT_SCATTERING_FINAL_GATES.json](STRICT_SCATTERING_FINAL_GATES.json)
records their final closure. The earlier finite-impulse report and its
weak-order statements remain unchanged as their historical result.

This is a fixed NONNEGATIVE boundary theorem. It gives no uniform rate
over starts or d, incoming-independent impulse bound, finite positive
matrix scaling factors for the diagonal limit, positive-epsilon transfer
or convergence theorem for a positive cyclic matrix. No code, compiler,
solver, numerical evaluation or original-input mutation was used for
this extension.
