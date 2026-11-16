# Complete physical two-row convergence under the cross-ratio cap

Agent3, 2026-11-16 UTC. The complete canonical 24-module empty-cache
rebuild PASSED at 19:07:52.068579 UTC. The coordinator's independent
rebuild is recorded separately. This verification document is outside
the frozen source manifest.

## Exact original-iteration scope

Let `K : Fin 2 -> J -> Real` be positive on a finite nonempty column type,
let the positive prescribed row and column masses have the same total,
and let the original auxiliary start `v` be positive. If every cleared
cross-ratio satisfies

`K_0i*K_1j <= (676/25)*K_1i*K_0j`,

the original matrix sequence from the SAME `(K,v)` converges to a positive
row and column scaling of `K`, with both prescribed marginals. A separate
corollary replaces `676/25` by the convenient integer `27`. All positive
finite column counts, constant or repeated ratios, and unnormalized
positive masses are included.

The scalar layer also proves the explicit bound

`E(log(x_(n+1)/s), log(x_n/s)) <= (99/100)^n * E(log(x_1/s), log(x_0/s))`,

where `E(a,b)=5a^2-2ab+2b^2` and `s` is the positive physical equilibrium.
The rate concerns scalar log-pair energy. The original-matrix top exports
actual convergence, positive scaling factors and both marginals; it does
not silently add a separate matrix-norm rate or uniqueness conclusion.

No asymptotic-regularity, vanishing-defect, velocity-decay, local-basin,
one-sidedness or unresolved universal scalar-convergence hypothesis is
assumed. This is a sufficient contrast class. Unrestricted two-row,
three-row/column and all-shape convergence remain separate questions.
No solver verdict, production-query change or README claim is part of
this closure.

## Seven complete layers

The [complete before-use proof](PROOF.md) and [formal route](FORMAL_ROUTE.md)
precede specialized implementation.

1. `LogisticTilt` reuses the frozen sharp stochastic probability bound.
   The actual `k` tilt and a logistic interval each pay one factor `21/31`.
2. `PhysicalWeights` binds these finite probabilities to the SAME actual
   two-row weights. The current and lag mean differences have exact
   finite-variance formulas, including the zero-variance case.
3. `PhysicalRectangle` differentiates the literal physical log map in
   both coordinates. Its current derivative is `alpha` and its lag
   derivative is `-beta`, with the global independent rectangle
   `0<=alpha<=23/25`, `0<=beta<=23/50`.
4. `QuadraticRectangle` checks all four rational corner forms and proves
   the exact nonnegative diagonal remainder for interpolation. One fixed
   positive quadratic form contracts the entire rectangle by `99/100`.
5. `PairContraction` uses separate one-variable mean-value secants,
   including equal or reversed endpoints. The coefficients may arise
   at different points; no false current/lag identification is needed.
6. `ScalarQuadraticConvergence` iterates that global pair inequality
   toward the already checked positive physical fixed point, proves the
   explicit energy bound, and derives convergence of every positive
   exact scalar history.
7. `OriginalQuadraticConvergence` converts the cleared actual matrix
   cross inequalities to the required ratio spread and applies the
   scalar theorem to the deterministic same-input history. The checked
   original transfer then supplies both marginals and positive factors.

## Frozen source and named final theorems

[LEAN_SOURCE_MANIFEST.json](../../../results/2xn/quadratic_crossratio_convergence/LEAN_SOURCE_MANIFEST.json)
has SHA256 `cae40bdca2f52b911457dc55955d8c52e4ed9c5a390110dc2d94ddae0304e4fa`.
It pins 31 files, the exact 24-module import closure, seven new sources,
and ten named final theorems. The canonical
[driver](../../../code/2xn/quadratic_crossratio_convergence/check_lean.sh)
compiles all 24 modules with one compiler thread.

The final names are in `BDRS.TwoRow.Quadratic`:

- `tilted_logistic_upper`;
- `coefficient_rectangle`;
- `logMap_current_derivative` and `logMap_lag_derivative`;
- `rectangle_energy_contraction` and `pair_energy_contraction`;
- `scalar_log_energy_bound` and `scalar_converges_under_contrast`;
- `original_converges_under_crossratio_cap`;
- `original_converges_under_crossratio_twenty_seven`.

All seven modules compiled individually. Every named final theorem
printed exactly the standard axioms `propext`, `Classical.choice`,
`Quot.sound`. The fresh whole24 replay ran from **19:05:03.122321 to
19:07:52.068579 UTC** in `.work/agent3-quadratic-contrast-cold-isolated`,
with an empty project object cache and a unique log. Its
[final receipt](../../../results/2xn/quadratic_crossratio_convergence/AGENT3_REBUILD.json)
records process exit zero, all 24 ordered compiler exits and nonempty
objects, every one of the 31 main/copied frozen hashes, both manifest
hashes, 45 allowed-axiom reports and all ten named final theorems. Each
final theorem uses exactly the standard three axioms.

Agent2 and Agent4 independently read all seven bodies and matched all
31 final hashes. Their complete receipts are linked from the
[result-side audit](../../../results/2xn/quadratic_crossratio_convergence/LEAN_AUDIT.md).
Coordinator cold rebuild evidence is recorded separately below.

## Coordinator independent canonical rebuild

The coordinator independently ran the unchanged full24 canonical driver in
an empty private project cache from **19:05:10.504151 to
19:07:57.406347 UTC**, then consumed its owned process with exit zero.
The separate [ROOT_REBUILD.json](../../../results/2xn/quadratic_crossratio_convergence/ROOT_REBUILD.json) verifies all 31 main/copied
frozen hashes, all 24 ordered compiler exits and nonempty objects,
45 allowed-axiom reports and all ten final theorem reports. It did not
reuse Agent3's project cache or infer the full result from a final import.
