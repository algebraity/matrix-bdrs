# Exact reset-vector quotient and a secular fixed-point operator

Complete analytic derivation before use; independent reviews and
specialized formal binding are pending. No global or multistep
convergence claim is made.

The actual two-row update is a generalized Rayleigh quotient of one
positive diagonal operator in a lag-dependent commuting metric.
The balanced scalar state is exactly the unique negative eigenvalue
of a self-adjoint rank-one modification. The full
[proof](../../../proofs/2xn/secular_operator_form/PROOF.md) gives its
secular equation, shifted residual, inertia, and a static positive
error form. That static error is explicitly shown NOT to be a
one-step Lyapunov function by itself; no new uncalibrated energy is
offered as a convergence proof.

The fixed right-hand side is reset at each state. Ordinary inverse
or Rayleigh-quotient iteration theorems therefore do not transfer
merely from the quotient notation. No external theorem is used.

The [standalone checker](../../../code/2xn/secular_operator_form/check.py)
passed **2026-11-16 16:01:31.615264–16:01:31.635525 UTC**, with
110 exact actual-quotient identities and six static-error limitation
controls, including the previously certified obstruction inputs.
[Receipt](exact_check.json). Unbounded Fractions, no approximate
eigenvalue, logarithm, solver variables/assertions, numerical campaign
or search worker. The operator framework still lacks an actual
history-dependent dissipation or uniform trapping argument.
