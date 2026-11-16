# Agent4 full positive-operator/secular audit

Full five-section proof
`bf94a226a042544d187b6d1306d9cf94f57cb6a122d05be7170da8fd083e7d1d`
and complete checker
`ef2dc1179e932af929e6220e19ef5eed1a2239e42677b7c544377fea1130590d`
read: **PASS**, 2026-11-16 UTC.

The weighted inner product uses c_j*s_j, so W_y=I+y*A^-1 is the
correct lag metric; the numerator is A*W_y. This exactly agrees with
the original positive column formula. The resolvent is reset from the
constant vector at each current shift. No ordinary inverse-iteration
or Rayleigh-quotient iteration identity is claimed.

The secular function has the stated increasing sign and unique root.
The rank-one operator is self-adjoint in the weighted metric. Its
congruence has one negative and all remaining positive directions;
the proof correctly distinguishes its eigenvalue -rho from the actual
operator eigenvalue -x_star. The residual column establishes the
negative eigenpair, its one-dimensional eigenspace and all positive
shifted inverses away from the unique root.

The shifted operator L is positive semidefinite with the prescribed
one-dimensional kernel. Both displayed static error identities hold,
and nonconstant support makes the error vanish only at the root.
The explicit zero-current-error/nonzero-next-error argument correctly
rejects interpreting this static quantity alone as a Lyapunov function.
The constant-pole case is kept separate. The rank-one perturbation need
not commute with A, despite the commuting operators in the actual quotient.

The full exact checker independently replayed at
16:02:39.220215–16:02:39.234605 UTC: 110 actual-quotient identities and
six nonmonotonic-static-error controls. [Replay](AGENT4_REPLAY.json).
An additional production-independent [direct linear solver](../../../code/2xn/secular_operator_form/independent_inverse.py)
checks the shifted inverse formula at three rational shifts on both sides
of a rational target with a new positive three-pole measure;
[independent replay](AGENT4_INVERSE_REPLAY.json).

This is analytic structural verification, not an operator energy,
multistep trapping result, external eigeniteration theorem or global
two-row convergence proof. No solver search, compiler or earlier frozen
source was changed.
