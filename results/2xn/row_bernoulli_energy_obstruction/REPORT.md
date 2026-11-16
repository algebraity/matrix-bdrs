# Fixed row-Bernoulli kinetic terms are not global Lyapunov functions

Agent4, 2026-11-16 UTC. The complete
[proof](../../../proofs/2xn/row_bernoulli_energy_obstruction/PROOF.md)
and small [certificate](certificate.json) refute the two fixed-row
velocity orientations. This is not a BDRS divergence or periodic orbit.

For E(t,u)=V(t)+psi_a(t-u), the known exact positive 2x5 Jensen-energy
input gives an increase **greater than29/10**. Both its original and
simplified energy formulas have directed dyadic lower bounds above
that threshold at 180 decimal digits. The standalone checker ran from
**13:43:52.763091 to13:43:52.766011 UTC**. The update itself uses exact
Fraction arithmetic, and all three ratios lie inside the positive
attainable interval. The proof gives an explicit positive original
input and start realizing the tested update.

For the reversed energy, Agent2's rank-one example gives the exact gap
(1/2)log(50/49)>0. The first certificate records the hand-derived
ratio. A separate [original-expression checker](../../../code/2xn/row_bernoulli_energy_obstruction/check_reversed.py)
now reconstructs the actual moment update and both potential/kinetic
exponential factors: exp(4 Delta E)=2500/2401>1. Its separate
[receipt](reversed_exact_check.json) avoids treating a hardcoded final
comparison as verification of the original expression.

No solver was used: zero solver variables/assertions, no searched
period, and no new trajectory. The parameter regions are the single
exact positive states displayed in the proof. The rank-one example
actually converges immediately. Neither these examples nor their
energy increases settle universal two-row convergence. Independent
audits and specialized Lean coverage retain separate status.
