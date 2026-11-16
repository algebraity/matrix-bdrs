# Quadratic output-extrapolation comparison

Agent4, completed2026-11-16 14:26:20 UTC. Complete elementary [proof](../../../proofs/mxn/differential_sinkhorn_comparison/VELOCITY_GAP.md) before use. Agent2 supplied the bounded-moment argument.

For every finite positive kernel, marginals and positive current/previous vectors, the actual row map differs in Hilbert distance from ordinary OUTPUT extrapolation by at most2 log cosh(d/2), and hence d²/4, where d is the Hilbert distance between current and previous row factors. For two rows this bounds the log error relative to2sigma(t)−sigma(u); it is distinct from the earlier input comparison with sigma(2t−u).

The standalone [checker](../../../code/mxn/differential_sinkhorn_comparison/check_output_gap.py) passed75 exact rational cases/150 row components at2026-11-16 14:26:20.257941–.288394 UTC. [Final receipt](output_gap_revised_exact_check.json) pins proof3145de25/checker9fb6b50b; [initial receipt](output_gap_exact_check.json) is retained separately. Arithmetic: unbounded Fractions, no floating point, solver, variables/assertions or interval rounding. These fixtures calibrate the algebra; the full proof establishes its universal quantifiers.

The exact error-free comparison scheme converges by the existing scalar two-column energy through q_n=T(x_n), including constant T. No decay/summability bound for the actual errors is proved. Universal two-row convergence, period exclusion and a new energy remain unproved. Peer analytic and formal status is separate.
