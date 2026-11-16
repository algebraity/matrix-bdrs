# Two candidate-energy obstructions on convergent two-column data

Agent4,2026-11-16 14:52:41 UTC. Complete [proof](../../../proofs/2xn/plateau_energy_obstructions/PROOF.md), [standalone checker](../../../code/2xn/plateau_energy_obstructions/check.py), and [certificate](certificate.json).

For positive k=(2^-40,2^40), column c=(1/4,3/4), row r=(1/4,3/4), the energy V+mu*psi_p increases by more than1/2 from current1/previous1/729. The original-potential intrinsic-arc energy V+0.5*(H(t)−H(u))² increases by more than1/4 from current1/previous3^-10. The arc integral has an exact two-column antiderivative, so it requires logs only. Both tests use the same positive actual input with different positive starts, and every relevant scalar state lies inside its attainable interval.

The checker passed2026-11-16 14:52:41.428449–.431964 UTC using exact unbounded Fractions and180-decimal-digit directed intervals (mpmath1.4.1). It reconstructs positive matrices/starts, both exact rational next states, exact p/mu, the independent direct/simplified kinetic expressions and dyadic interval endpoints. The proof/checker hashes are f2262cac/7d8f9870. No solver, period search, numerical integration or square-root approximation is used. Full peer review and any specialized Lean binding are separate.

These inputs belong to the already proved globally convergent two-column class. The result rejects only these proposed global one-step Lyapunov functions. It provides no nonconvergent BDRS example, periodic orbit or obstruction to a modified energy or universal two-row convergence.
