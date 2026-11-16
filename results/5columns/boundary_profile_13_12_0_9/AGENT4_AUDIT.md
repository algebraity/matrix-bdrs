# Agent4 independent proof and packet audit

Full analytic proof/report and exact arithmetic audit: **PASS**.
Recorded **2026-11-16 05:49 UTC**. Scope: the prescribed four-phase
profile on five columns, with arbitrary positive row count and positive
probability row marginals; the six-column fixed-pair application follows
by exact column merging. Specialized Lean binding remains pending.

The frozen [witness](witness.json) SHA256 is
`3daea3f845d7553ba490036675da484d2479b3561161d42d801f2e6699ce1b0c`.
The [checker](../../../code/5columns/partial_rotation_boundary_reduction/check.py)
SHA256 is
`a336c854311a9a6a43b7ec6539ffbd8cd0fc4afe0686b5471d89d6ba26c4ad2f`.
The original packet/checker are unchanged by the separate strictification.

I independently replayed the checker at
**05:48:26.321851–05:48:26.325628 UTC** using Python3.14.8 exact
integer/Fraction arithmetic. It reconstructed all625 terms, the target,
125 retained boundary coefficients (112 positive,13 zero), and the one
negative interior coefficient. Solver variables/assertions:0/0;
interval precision: not used. An earlier replay passed at05:43:50 UTC.
The [separate convolution record](AGENT4_CONVOLUTION_REPLAY.json) uses
independent sparse multiplication of the four linear forms and matches
the exact target and coefficient signs.

The full [proof](../../../proofs/5columns/boundary_profile_13_12_0_9/PROOF.md)
and [report](REPORT.md) were read again after the generic phase-averaging
link was corrected. The integer denominator scale512 yields
`B_j=N_j/(4 product ell_i)`; the positive multiplier therefore preserves
the functional sign. The negative fully supported monomial is used only
after restriction to a boundary face, where it vanishes. The audited
constant-denominator affine fiber expresses every strictly positive
seed response as a convex combination of two checked boundary responses.
The two sampled quotient identities only check conventions; the full
algebra supplies the universal interior statement.

The generic phase-averaging theorem gives the positive mixture for
arbitrary kernels realizing all four actual equations. Kernel covariance
is unnecessary. Adding the two fixed kernel columns preserves their
common phase input and sums their gradients, with marginal1/3; no
proportionality assumption enters the six-column application.

The strictly negative target contradicts the mixture without needing
strict coefficient positivity. No universal C4 exclusion, convergence
theorem, positive periodic matrix, or nearby-profile box follows from
this packet. No external theorem or unchecked solver UNSAT reply is used.
