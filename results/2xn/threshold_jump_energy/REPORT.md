# Threshold charges and the forced two-row convergence energy

Agent2 and coordinator, 2026-11-16 UTC. The
[actual output-comparison component](OUTPUT_REPORT.md) now has a
complete formal binding and independent dependency checks. The
full forced-convergence energy client remains in progress.
Universal two-row convergence is still open. The original analytic
proof and pure arithmetic source remain unchanged.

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
search, integration or main routine. Independent exact calibration
receipts are separate from the mathematical proof and formal output
binding; no numerical energy integral is used.

The [inverse-free energy extension](../../../proofs/2xn/threshold_jump_energy/FORMAL_OUTPUT_ENERGY_ROUTE.md)
handles zero diagonal derivative and yields the sharper conditional
estimate `Enew<=2/(2+m) Eold+delta^2/m`, an explicit attracting
energy sublevel and a rational local-square radius. The
[conditional-information identity](../../../proofs/2xn/threshold_jump_energy/ROW_CONDITIONAL_INFORMATION.md)
retains the correct finite-block boundary terms. The
[turn compensation](../../../proofs/2xn/threshold_jump_energy/TURN_WORK_COMPENSATION.md)
fully pays for the signed work at every velocity reversal, leaving
weighted same-direction branch charges to control. A
[convergent 2×2 example](POSITIVE_EXCURSION_WORK_REPORT.md) shows
that signed work over a complete excursion can be positive; this
does not imply energy growth or failure of convergence. These
extensions have full analytic peer reviews and separate formal scope.

The global gap remains explicit: finite columns do not limit repeated
threshold visits, and neither the total positive signed energy injection
nor its squared forcing budget has been bounded for every orbit.
Universal two-row convergence is still open. No frozen query, input,
worker or existing proof has been changed by this work.
