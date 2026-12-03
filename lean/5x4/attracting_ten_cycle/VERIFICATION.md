# Lean verification of the refined 5×4 ten-cycle

The generated phase data use the exact rational kernel and probability marginals from the state certificate in a normalized 30-coordinate multiple-shooting model. Integer checks justify the posterior rounding, Newton preconditioner and phase gaps. The root module applies the shared shooting theorem to obtain an exact real root. The physical realization module identifies the shooting equations with actual positive BDRS updates. [State certificate](../../../results/5x4/attracting_ten_cycle/interval_certificate.json) · [Integer checks](RefinedFiveFourIntegerChecks.lean) · [Root](RefinedFiveFourRoot.lean) · [Physical realization](RefinedFiveFourPhysical.lean)

The theorem `refined_five_by_four_counterexample` proves that a positive original matrix input and auxiliary start produce ten distinct matrix phases, least tail period ten from iteration one, and nonconvergence. Its predicate includes the cross-ratio inequalities on the original input matrix. The lower inequality uses rows five and four and columns three and two. The bounds pass through the input column scaling in the realization proof. [Counterexample](RefinedFiveFourCounterexample.lean) · [Cross-ratio bounds](RefinedFiveFourContrast.lean)

The theorem `attracting_ten_cycle` uses one shooting root for the original matrix counterexample and the attracting pair orbit. It identifies the strict derivative of the normalized ten-step return, proves complex spectral radius below $971/1000$, and identifies a neighborhood in which the rationally reparameterized return agrees with the original positive state update. On an invariant closed ball in that chart the ten-step return is $49/50$-Lipschitz, and the normalized BDRS states converge to the corresponding phase under successive ten-step returns. Exact integer checks verify both directions of the rational coordinate change and the approximating derivative product. [Derivative](RefinedFiveFourReturn.lean) · [Return bounds](RefinedFiveFourReturnBounds.lean) · [Attraction](RefinedFiveFourStability.lean)

The theorem `refined_counterexample_for_every_m_ge_five_n_ge_four` carries the counterexample to every shape with at least five rows and four columns. It restates `refined_five_by_four_counterexample` as the shape-independent predicate `IsPeriodicCounterexample 10` and applies the general row and column lifts, so every lifted input also has least tail period ten and ten distinct phases. [Lifts](RefinedFiveFourLifts.lean) · [General lifts](../../mxn/counterexample_lifts/CounterexampleLifts.lean)

Run the proof build and the independent directed-interval replay from the repository root.

    bash code/5x4/check_lean.sh
    bash code/5x4/attracting_ten_cycle/check.sh

Regenerate the two exact Lean data modules from the frozen certificate and the rational similarity guidance.

    python3 code/5x4/continuation_six_cycle/generate_shooting_lean.py --period-ten

On 2026-12-03, Lean 4.35.0 rebuilt all 36 modules in the proof's dependency chain from an empty project module cache. Both public theorems list `propext`, `Classical.choice`, and `Quot.sound` as their axiom dependencies.
