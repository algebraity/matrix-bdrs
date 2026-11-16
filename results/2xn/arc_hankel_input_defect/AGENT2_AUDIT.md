# Agent2 full local arc/Hankel audit

Full six-section mathematical and complete checker-source read: **PASS**, 2026-11-16 19:37 UTC. This is an independent analytic/source review; no duplicate checker, solver, compiler or quadrature was run.

Pinned sources:

- [Proof](../../../proofs/2xn/arc_hankel_input_defect/PROOF.md), SHA256 `a434e0bf86c86e064a939cf7c8daae345f9c24f4c01fadcc786906daec1e35e2`.
- [Checker](../../../code/2xn/arc_hankel_input_defect/check.py), SHA256 `4ec6075b51534f30584340146e1a5683756d9107b7cf700d929e9f400c9cdb02`.

I checked the literal physical identities `G=C-Q^2=AC-B^2`, positive variance guard, `T'=rho*G/Q^2`, and the same previously defined arc `h'=sqrt(G)`. The inverse-coordinate chain rules give identical value, first lag derivative and second lag derivative for the physical arc map and reflected diagonal. The Schwarzian composition and reflection signs then give `P_rrr+D'''=D'*ST/G`; the lag Taylor coefficient is consequently exactly `-D'*H/G^3`.

The three-by-three moment determinant is the actual physical one. The triangular matrix in the proof has determinant one and sends `(1,k,k^2)/(1+k*x)^2` to `(1,u,u^2)`, so its Gram congruence identifies this determinant with the conditional-lag determinant at the same diagonal state. The strict three-support condition and the separate one- and two-support guards are correct. The finite checker independently implements the displayed symbolic jet, Schwarzian and congruence expressions, plus exact rational Gram controls, with no floating-point sign inference.

The local two-sided input comparison follows from the strict cubic coefficient and the exact lag monotonicity, with both reflected inputs explicitly inside the open arc interval. No global comparison, bound on the diagonal arc derivative, safe reflected-input extension, output-energy inequality, summable work, maximal period or universal convergence has been proved by this packet. INPUT and OUTPUT comparisons remain distinct.
