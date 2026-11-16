# Static covariance geometry of the common resolvent family

Agent4, 2026-11-16 UTC. Complete [proof](../../../proofs/2xn/secular_operator_form/GROUND_STATE_COVARIANCE.md)
and [standalone checker](../../../code/2xn/secular_operator_form/check_covariance.py)
were written before use. Proof31b208b6/checkerb4be4cbf; independent full
reviews and specialized formal binding remain pending.

Normalizing by the positive fixed-point resolvent turns the weighted
operator form into a covariance under one positive probability measure.
The cross-state error K(x,y) therefore has exactly the sign of
(x-x_star)*(y-x_star) whenever at least two pole values differ.
Two distinct pole values give equality in the correlation bound;
three or more give strict inequality for distinct nonroot shifts.
For m distinct nonroot shifts, the static Gram rank is min(m,d-1),
where d counts distinct pole values. This is not the input matrix rank.

The [exact check](ground_state_exact_check.json) passed from
16:05:28.546664 to 16:05:28.658958 UTC: ten rational noncyclic fixtures,
40 arbitrary signed-vector identities, 360 cross-state expansions,
360 correlation/equality cases and 40 Gaussian rank controls. Original
mass need not be normalized. Repeated support values and the constant
case are included. Arithmetic is unbounded exact Fractions; no logs,
eigensolver, solver variables/assertions, numerical orbit or compiler.

These identities supply no decrease along a coupled update. The known
zero-current-error/nonzero-next-error example still blocks a one-state
Lyapunov interpretation. No global convergence, all-period exclusion,
actual BDRS counterexample or imported theorem is asserted. The main
operator proof and all running queries remain unchanged.
