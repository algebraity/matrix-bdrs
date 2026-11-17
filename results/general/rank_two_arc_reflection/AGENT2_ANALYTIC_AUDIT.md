# Agent2 full rank-two reduction and aligned-convergence audit

Full independent reads: **PASS**, 2026-11-16 20:17 UTC.

- Six-section [rank-two reflection bridge](../../../proofs/general/rank_two_arc_reflection/PROOF.md), SHA256 `285f44ab8b190cb77e54f81533fd2db59569b7d7ca69d793dbcb0c33841367f1`.
- Six-section [aligned rank-two convergence theorem](../../../proofs/general/rank_two_arc_reflection/ARC_MINIMUM_CONVERGENCE.md), SHA256 `407aced8950bb2730cc3e091742687e8d32cf342d65cb32e188585f8c0796487`.

I checked the attained positive extreme-row factorization, including the required zero individual coefficients and positive physical kernel entries. The fixed positive column gauge conjugates the cumulative recurrence and its deterministic seeds to exactly the SAME original matrix and auxiliary start. The scalar is a dual coefficient ratio in mixed physical rows; it is not substituted for an actual two-row ratio.

The mixed response `Phi=V/U` is positive and strictly decreasing. Its derivative is the stated finite variance, strict because pure endpoint rows have positive physical masses. The ordinary column mean, positivity/absorbing interval and exact scalar profile prefix are correct. The input mean-match/SOS/arc geometry transfers without using `Phi=rho/m`. The separate two-row no-six theorem is correctly not imported.

For the convergence theorem, the logarithmic derivatives of `Uout` and `Vout` are probability averages of the same physical row-log derivatives in `[0,1]`. This gives the global endpoint bound `S'<=1-l/b`; positivity follows from the strict column covariance and the decreasing mixed response. The three-class speed minimum, fixed-point alignment and SAME-metric arc contraction then give the exact geometric implicit energy estimate, with no unresolved forcing or velocity hypothesis.

I separately checked every time index in the general-shape original completion: `Q0=1/v0,Q1=1`, `Z_n=Q_n^2/Q_(n-1)`, `P_n=r/(K Z_n)` and `M^n=diag(P_n)K diag(Q_(n+1))` are consistent. Positive profile-direction convergence gives the projective limit of `Z_n`; a profile fixed point gives `S_K(qstar)=lambda*qstar`; original marginal totals force `lambda=1`. The resulting limit has the SAME positive original kernel scalings and both prescribed marginals. This avoids an unjustified use of a two-row-only limit theorem at a mixed-row shape.

The result is conditional on the stated rank-two, exactly-three-class and arc-minimum alignment hypotheses. Rank-three small shapes and arbitrary rank-two data remain outside it. This audit ran no solver, compiler, quadrature, numerical orbit or duplicate implementation control. Exact finite calibration and specialized Lean remain separate gates.
