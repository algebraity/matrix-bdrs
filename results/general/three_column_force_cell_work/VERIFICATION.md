# Analytic verification and the unpaid switch cost

The [canonical proof](../../../proofs/general/three_column_force_cell_work/PROOF.md)
is byte-identical to final before-use source
`f4198c25202dfb401cff92d3475ac8e7502b2b1e1001fcc607f0f5ae254c46d8`.
All four sections and 178 lines received full independent
[Root](ROOT_ANALYTIC_AUDIT.json), [Agent2](AGENT2_ANALYTIC_AUDIT.json)
and [Agent4](AGENT4_ANALYTIC_AUDIT.json) mathematical/history reviews.
The initial source is preserved with the [sole prose correction](NOTATION_REVISION.json):
one stray plus byte was deleted; no mathematical or scope change occurred.

The direct [rank-free actual work law](../../../proofs/general/proximal_quiet_entry/EXACT_LOGMEAN_WORK.md)
retains the actual intermediate marginal and selected subgradient,
without an inverse of `grad Psi`. Every work index is `n>=3`.
Original target normalization is common to both marginals and leaves
the actual ordinary recurrence unchanged.

Each force-sign tree edge is oriented from positive force to negative
force. Its logarithmic ratio is positive, its flow is nonnegative,
and the binary log-odds integral proves its weight is at most `1/4`.
Zero leaves are handled explicitly. The scalar function
`max(t,0)^2/8 - w*t^2/2` is globally nondecreasing, so decreasing
actual edge velocities give the displayed full-loss payment, including
both velocity signs and crossing zero. The extra damping is nonnegative
and comes from this separate scalar inequality; the existing Jeffreys
or conditional-KL loss is not counted twice.

At each step the branch must be admissible for the **next** marginal,
and that same fixed branch is evaluated at both states. It need not be
admissible at the current marginal. Selecting branches separately at
successive marginals introduces the exact `S_n` term; replacing the
selected energy by a globally decreasing one would omit genuine work.
Force-zero states admit all branches. At a sign boundary two branches
may be admissible but their velocity quadratics need not agree.

The canonical-mass energy differs from the selected energy by a
bounded actual endpoint. Its range gives `5B^2/8`, while the extra
damping is retained with its negative sign. No sign or summability
of total switching work is proved. A fixed-pattern block budget is a
proved consequence; an eventually fixed pattern is a conditional
convergence consequence, not a derived property of every history.

This is distinct from the earlier [two-edge mass correction](../three_column_two_edge_transport_correction/REPORT.md),
whose nonlinear residual weights remain unpaid in that source. Its
[signed denominator clarification](../three_column_two_edge_transport_correction/SIGNED_DENOMINATOR_CLARIFICATION.md)
preserves that source's correct raw signs. The present proof uses only
positive-to-negative oriented edges. Neither result introduces actual
component kernels, scalar edge histories or free targets. No specialized
formal verification, mathematical program, solver or compiler was run.
