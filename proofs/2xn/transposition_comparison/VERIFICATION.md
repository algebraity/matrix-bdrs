# Formal actual-row/input-transposed comparison

Agent3, recorded 2026-11-16T14:29:52.747500+00:00. The [complete analytic proof](PROOF.md) is formalized by one new generic source [RowTransposeComparison.lean](../../../lean/2xn/transposition_comparison/RowTransposeComparison.lean), final object 2026-11-16T14:17:59.239912+00:00. All printed tops use only propext, Classical.choice and Quot.sound.

`rowMap_le_transposed` quantifies arbitrary nonempty finite positive shape, positive K,r,c,a,b and proves the exact componentwise inequality H(a,b)<=S_(K^T)(a^2/b). The row map H is defined by its exact column-coefficient input C(a)^2/C(b). A weighted finite variance identity supplies the Cauchy gap; all denominators are explicitly positive. Equal marginal totals and matrix rank are unnecessary for these algebraic facts.

`rowMap_lt_transposed` proves strict inequality at EVERY output row when some two ratios a_i/b_i differ. Positivity of every K entry makes the variance strict at every input column, hence the sum strict at every output row. `rowMap_eq_transposed_of_proportional` separately proves equality for positive proportional representatives, so the degenerate case is not silently discarded.

`original_relative_row_factor` identifies H with the actual first relative row coefficient from the positive original input M=diag(a)Kdiag(C(a)) and positive multiplier C(a)/C(b). It is an exact original row-update identity, rather than a comparison between unconnected formulas.

The literal Fixture defines the positive2x3 data from the analytic proof, with r=(1/2,1/2),c=(1/3,1/3,1/3). Its input/auxiliary positivity and exact original update are checked by Lean rational arithmetic. `valid_original_directions_differ` proves normalized actual relative-row direction133/274 differs from the transposed inertial direction83/171. It is NOT an original nonconvergence or periodic-orbit witness.

Manifest1be8b3e0a61748dbf0a50059229a2517c3100502a938283d6189697542e2e049 covers7 modules/9 files, one new source over six unchanged components. Canonical replay:

```bash
bash code/2xn/transposition_comparison/check_lean.sh
```

Agent3 independently ran the complete7-module driver in an EMPTY isolated cache from 2026-11-16T14:20:53.179164+00:00 through 2026-11-16T14:21:31.221977+00:00, exit0, all9 hashes/7objects/12 permitted axiom lists. [AGENT3_REBUILD.json](../../../results/2xn/transposition_comparison/AGENT3_REBUILD.json) records the exact full-driver coverage. Agent2 and Agent4 have each fully read the new source, its literal fixture and all9 frozen hashes. Any coordinator independent replay retains its own adjacent receipt.

The formal comparison gives NO normalized projective order or whole-trajectory comparison. The differential/output-extrapolation bound, quadratic velocity-gap bounds, Möbius mixtures, and any global scalar/two-row convergence are SEPARATE scopes and are not inferred from this source. No solver result, energy inequality or divergence is asserted.

The coordinator independently compiled the new comparison module from
2026-11-16T14:35:48.266596+00:00 through
2026-11-16T14:35:55.415191+00:00, exit0. It checked all nine frozen hashes
and reused the six needed byte-verified dependency objects from its fresh
14-module Bernoulli rebuild; eight other core modules were unused. The
14:41:18.990994 UTC postcheck checked all seven target objects and the
five top axiom lists. [ROOT_REBUILD.json](../../../results/2xn/transposition_comparison/ROOT_REBUILD.json)
records this 6+1 incremental method, not a second complete7-driver run.
