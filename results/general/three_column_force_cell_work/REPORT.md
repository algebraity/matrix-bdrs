# Actual three-column work inside six force cells

For every positive finite `m-by-3` kernel, arbitrary rank and positive
equal-total prescribed targets, each actual step pays its full
Jeffreys and conditional-information loss in one of six fixed kinetic
branches. The branch is selected by the **next actual intermediate
marginal’s** deviation from target. The [complete proof](../../../proofs/general/three_column_force_cell_work/PROOF.md)
retains all original history, velocity, force and measure bindings.

For a branch with weak positive-force side `A` and weak negative-force
side `B`, its kinetic function is

\[
K_\sigma(v)=\tfrac18\sum_{a\in A,b\in B}
                         \max(v_a-v_b,0)^2.
\]

There are six such functions in three columns, with one vertex on
one side and two on the other. For every branch admissible at the
next marginal, the **same** energy before and after that step obeys

\[
\Delta[P(u)+K_\sigma(v)]
 =-\tfrac12\operatorname{Jeff}(c,p_{next})
  -D_\Psi(p_{next},p_{current})-D_{\sigma,n},\qquad D_{\sigma,n}\ge0.
\]

The proof uses an exact target-force tree, the global binary-logodds
bound `w<=1/4`, and a scalar monotonicity inequality valid for both
velocity signs and zero crossings. No small-velocity, constant-weight,
rank, component-history or future-entry premise is supplied. No
existing entropy loss is counted twice. Every block admitting one
fixed branch has a full-loss budget bounded independently of duration.

Changing the selected branch has a genuine remaining cost:
`S_n=K_(sigma_next)(v_n)-K_(sigma_current)(v_n)`, with the **same
current velocity** on both sides. The actual canonical transport has
the exact decomposition

\[
\sum T_n=\sum(S_n-D_{\sigma_{next},n})+R_{end}-R_{start},
\qquad |R_{end}-R_{start}|\le5B^2/8.
\]

Thus within-cell nonlinear mass transport is paid, and the global
obligation is explicit signed switching work between six fixed
quadratics. Its sum is **not proved controlled**. Bounded velocities,
infinitely many switches and force-sign crossings do not supply that
missing estimate. This does not prove unrestricted all-start convergence.
It does prove that an eventually fixed admissible force pattern gives
whole same-original convergence and both prescribed margins.

The four-section, 178-line final source has complete independent
Root, Agent2 and Agent4 mathematical/history reviews, bound by the
[final analytic gates](ANALYTIC_FINAL_GATES.json) and
[source manifest](ANALYTIC_SOURCE_MANIFEST.json). The
[verification record](VERIFICATION.md) states the next-pattern,
force-zero, prefix and switching distinctions. Specialized Lean
verification is pending; no compiler, solver or numerical run was used.
Earlier correction packets and README remain unchanged. Unrestricted
positive `3x3`, `3xn` and `mx3` convergence remains open.
