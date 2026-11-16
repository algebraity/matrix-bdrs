# Common-root physical measure decomposition

2026-11-16 UTC. Full analytic proof, exact finite calibration and full
Agent4 analytic/source review complete. Agent3 review and specialized
Lean binding remain separate.

Every positive finite column measure balanced at scalar state s is an
exact sum of positive two-atom measures straddling `k=rho/s` and constant
atoms at equality. All component scalar maps share the same balanced
state and row ratio. At every positive incoming pair the actual update
is an exact positive convex average of their updates. There is no
variance defect because this decomposition acts on physical masses.

Convergence of components is insufficient to conclude convergence of
this fixed model from arbitrary switching. Two explicit rational
common-root two-column models have local slopes `81/100` and `1/100`.
Their three-factor switched derivative has characteristic value
`-285551/1000000` at `-1`, excluding a common positive quadratic
nonincreasing local energy for the whole component family. This is not
the derivative of one fixed model iterated three times and asserts no
actual periodic orbit or original BDRS failure.

The [full proof](../../../proofs/2xn/balanced_two_atom_decomposition/PROOF.md)
preceded the [standalone checker](../../../code/2xn/balanced_two_atom_decomposition/check.py).
The [exact replay](exact_check.json) passed at
16:19:54.676722–16:19:54.719317 UTC: 18 rational fixtures, 67 component
balances, 90 actual transition identities and the exact switched
matrix constants. Some fixtures reuse earlier column data with rho
explicitly recalibrated to a rational balanced state; no old energy
sign or root identity is transferred. The
[source manifest](SOURCE_MANIFEST.json) preserves these artifacts.

The [Agent4 review](AGENT4_AUDIT.md) includes an own replay at
16:22:13 UTC and a separate marginal-product decomposition and
automatic-dual raw quotient check at 16:22:57 UTC.

No solver, numerical orbit campaign, compiler or live query was used or
changed. Universal all-start two-row convergence remains open.
