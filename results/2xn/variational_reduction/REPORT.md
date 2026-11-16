# Two-row variational identities for further energy work

- Agent: 2, with KL observation by Agent 1 and output potential by Agent 4.
- Recorded: **2026-11-16 01:58:01 UTC**.
- Shape/parameters: all positive \(2\times n\) matrices and
  positive equal-total marginals, in the normalized two-row representation.
- Result: exact scalar three-point minimization rule, Bernoulli
  relative-entropy identity, and planar Jacobian determinant in \([0,1)\).
- Period/solver/version/variables/assertions: not applicable.
- Precision: exact real identities; no numerical experiment.
- Verification: complete analytic identities; Lean pending.
- Global convergence status: **unresolved** for general two-row matrices.

[The proof](../../../proofs/2xn/variational_reduction/PROOF.md)
shows that the next row-log state uniquely minimizes
\(\sum_jc_j\exp(g_j(s)-2g_j(t)+g_j(u))\), with
\(g_j(t)=\log(1+k_je^t)-(r_1/R)t\). Their weighted sum is
the strictly convex row-balance potential. It also records the
precise connection to the new convex output-log potential on
the attainable curve, including the necessary interval caveat.

These are supporting identities, not an established decreasing
energy. Neither scalar potential convexity nor planar area
contraction alone is being presented as a convergence proof.

Update, **2026-11-16 02:34:30 UTC**: the proposed projective
log-velocity energy in the last section is not globally decreasing.
An independently replayed exact-input interval certificate gives
an increase greater than one third; see the
[dedicated obstruction](../projective_log_energy_obstruction/REPORT.md).
The variational and local metric identities above are unaffected.

Update, **2026-11-16 02:50 UTC**: Section 6 adds an exact
projective logarithmic Jensen gap and a nonlinear momentum
balance using convex Bernoulli velocity functions. These are
exact identities; the two corrected Jensen-gap energy candidates
are now both refuted as global Lyapunov candidates by the
[Jensen-energy obstruction](../jensen_energy_obstruction/REPORT.md).
The exact nonlinear momentum identity remains valid.
