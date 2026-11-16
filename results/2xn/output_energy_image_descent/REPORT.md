# Compact-image one-step output-energy descent is false

Coordinator and Agents2–4, **2026-11-16 UTC**. The
[complete six-section proof](../../../proofs/2xn/output_energy_image_descent/OBSTRUCTION.md)
and [standalone exact check](../../../code/2xn/output_energy_image_descent/check_obstruction.py)
show that the SAME inverse-free output energy increases by more than
**1/6** on a positive **2×5** pair in the compact physical image
`D1=G(I^2)`. Both predecessor inputs lie inside the positive absorbing
interval, and two literal original updates are checked. This refutes
the direct one-step target from the
[conditional compact-convergence reduction](../../../proofs/2xn/output_energy_image_descent/REDUCTION.md).
That reduction's implication remains correct; its required inequality
is false. This is an energy obstruction, not nonconvergence of BDRS.

The exact data are `k=2^[27,22,18,53,-2]`,
`c=(1,2^16,2^36,2^24,2^15)/68736352257`,
`r=(1,512)/513`, `rho=1/512`, older scalar `2^-26` and previous
scalar `2^-20`. Current and following states are reconstructed from
the actual physical map. The
[certificate](certificate.json) records the positive original matrix
and auxiliary start, all ten rational premises and both original steps.

The proof brackets the exact scalar equilibrium using the ordinary
diagonal, bounds the old potential by monotonicity, and compares both
squared output velocities with elementary logarithm bounds. Its exact
lower bound is `3793/22400`, exceeding `1/6` by `179/67200`.
**No quadrature, fixed-point approximation, floating arithmetic or
interval calculation is used in the certificate.** The exact run lasted
**19:21:48.562159–19:21:48.570193 UTC**. An
[independent Agent2 replay](AGENT2_OBSTRUCTION_REPLAY.json) passed
**19:24:16.259307–19:24:16.268315 UTC**. Full source/proof reviews by
[Agent2](AGENT2_OBSTRUCTION_AUDIT.md),
[Agent3](AGENT3_OBSTRUCTION_AUDIT.md) and
[Agent4](AGENT4_OBSTRUCTION_AUDIT.md) pass.

Earlier 85-digit guidance found negative drifts at 72 other compatible
pairs; those samples did not prove descent. A targeted 120-digit
quadrature of this previously frozen fixture suggested positive drift
at **19:18:48 UTC**, and the proof above replaced that estimate with
exact analytic bounds before certification. Raw guidance stays in
ignored `.work`; the earlier corrected-metric energy obstruction is
separate and is not a premise of this new calculation.

The [source manifest](SOURCE_MANIFEST.json) freezes the conditional
reduction, new obstruction and exact code/certificate. Specialized Lean
for this new obstruction remains separate. No solver was used: zero
variables/assertions, no SAT/UNSAT claim and no period searched.
Full-excursion or corrected multistep energies and unrestricted positive
2×n convergence remain open. No further image-depth search or README
change follows from this obstruction.
