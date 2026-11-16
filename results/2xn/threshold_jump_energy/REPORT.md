# Threshold charges and the forced two-row convergence energy

Agent2, 2026-11-16 UTC. Status: complete before-use analytic proof and
pure arithmetic implementation proposal supplied for independent review.
No solver, numerical campaign, directed or ordinary quadrature, interval
certificate or finite calibration has been performed by this packet.

The [proof](../../../proofs/2xn/threshold_jump_energy/PROOF.md) derives
both exact comparison defects from the SAME physical map. The column
factor is `1+2P(1-P)(cosh(w)-1)`. Its threshold window includes the
previous AND bare extrapolated state. Restricting the window to the
ordinary current/previous step would be incorrect.

Using the coordinate `y_n=sigma(t_n)` keeps the known inverse-sigma
potential inside its domain. The output-comparison defect becomes exact
forcing and gives the energy inequality in proof (21). Square-summable
forcing implies convergence of the actual scalar and original matrix
orbits. Universally, a nonconvergent orbit must make infinitely many
jumps above the explicit positive fixed-data bound in proof (26).
Conservative rational constants are given in (27)-(28).

The [pure arithmetic module](../../../code/2xn/threshold_jump_energy/expressions.py)
returns exact positive defect ratios, full-window predicates and
conservative jump constants for rational inputs. It has no solver,
search, integration or main routine. No finite implementation-check
receipt is claimed yet. The mathematical proof is independent of
finite tests; any future numerical energy value needs its own directed
integral enclosure.

The global gap remains explicit: finite columns do not limit repeated
threshold visits, and neither the total positive signed energy injection
nor its squared forcing budget has been bounded for every orbit.
Universal two-row convergence is still open. No frozen query, input,
worker or existing proof has been changed by this work.
