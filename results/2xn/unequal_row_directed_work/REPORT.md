# Unequal-row direct energy: established work laws and the remaining target

**Subsequent status:** the one-step compatible-pair target below is now
refuted by the exact analytic [D1 energy obstruction](COMPATIBLE_ENERGY_REPORT.md).
The directed and paid-turn identities remain valid. A genuine full-excursion
or multistep budget is the open unequal-row problem; no deeper-image target
is proposed.

Agent2, 2026-11-16 UTC. Analytic work recorded after 21:02 UTC;
no solver, numerical energy experiment or compiler was run for this
companion. The matrix size is arbitrary positive 2-by-n, with positive
equal-total prescribed marginals and arbitrary positive original start.
There is no parameter box or searched period.

The full [directed work proof](../../../proofs/2xn/unequal_row_directed_work/PROOF.md),
SHA256 `38fc49e1c6e604833c750d091a74e2cca0c79313d64387083e05114e35708516`,
proves strict descent of the actual raw-log logit-force energy whenever
`log(r0/r1)*outgoing_log_jump<=0`, off the fixed pair. The coordinator
and Agent4 independently passed all five sections. This uses the completed
balanced-row theorem without assuming that a shifted logistic inverse
remains feasible: the proof explicitly constructs the required balanced
pair by the intermediate value theorem.

The separate [predecessor/energy companion](../../../proofs/2xn/unequal_row_directed_work/PREDECESSOR_ENERGY_TARGET.md),
SHA256 `130cfe9fd905a2efeb23292d37f59c3c0491e28b2b5d53f7c3bd5562d7df47a8`,
proves the exact positive-predecessor strip and its rational inverse,
the compact invariant image D1, a drift formula not requiring a fixed-point
approximation, and the exact paid-turn law

    Delta E = beta_bar*v*d-v^2/2-D(t,d),
    D(t,d)=integral_0^d(d-r)*(1-alpha(t+r))dr>0 when d!=0.

Consequently all reversals and rest steps pay energy at every row ratio.
The ONLY remaining pointwise case for strict descent on D1 is a compatible
same-direction step with `log(r0/r1)*d>0`. Descent in that case is an
explicit historical target, now REFUTED by the linked compatible guard;
its complete compactness-to-SAME-original
convergence implication is recorded, including aperiodic histories.
The coordinator and Agent4 passed all five sections. A final wording
clarification explicitly restores the original unnormalized r,c before
the matrix-completion equation; the reviewed initial 05b6 version is
preserved exactly in `.work/agent2-predecessor-energy-initial-05b6.md`.

The new [unequal-row all-pair guard](../../../proofs/2xn/unequal_logit_force_energy_obstruction/PROOF.md)
proves energy increase at a valid first original step outside the positive
predecessor image. It is not a compatible-pair obstruction or a divergence
example. The older rho1000 indication remains uncertified non-directed
guidance; no saved source or receipt was located and it is not used.

Universal convergence for unequal row targets is still open. No new
specialized Lean closure, production query assertion, README change,
restricted convergence family or period series is claimed here.
