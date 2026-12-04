# Lean verification of convergence for cross-ratios at most 43

The theorem `BDRS.CR43.cross_ratio_43_bdrs_converges` in [CR43Certificate.lean](CR43Certificate.lean) states: for finite nonempty row and column types, a positive matrix `K` with `K i j * K l h ≤ 43 * (K i h * K l j)` for all rows `i, l` and columns `j, h`, positive marginals `r, c` with equal totals, and a positive auxiliary start `v`, there are positive vectors `a, b` such that the matrices of the actual BDRS iteration `(bdrsStep r c)^[n] (K, v)` converge to `diag(a) K diag(b)`, whose row sums are `r` and column sums are `c`. The hypothesis is exactly that every cross-ratio of `K` is at most 43, and the conclusion is the same as that of the repository's other global convergence theorems, such as `marginal_overlap_bdrs_converges`. The [written proof](../../../proofs/general/cross_ratio_43_convergence/PROOF.tex) is the source of the argument.

## How the modules follow the written proof

The reduction from the original iteration to the normalized log recurrence `x(n+2) = logMap(2x(n+1) - x(n))` and back to matrix convergence reuses `original_has_recurrence`, `normalized_log_recurrence` and `R1_original` from [ProjectiveReduction.lean](../../projective_reduction/ProjectiveReduction.lean) and [GlobalConvergence.lean](../marginal_overlap_convergence/GlobalConvergence.lean). Common scaling of `r` and `c` does not change `logMap`, so the core works with probability vectors.

[CR43Birkhoff.lean](CR43Birkhoff.lean) proves the finite-distance Birkhoff bound `tanh(osc(logMap x - logMap y)/4) ≤ κ tanh(osc(x - y)/4)` with `κ = ((√43-1)/(√43+1))²`, by the two-mean argument of the written proof, and the total-variation bound used for the infinitesimal version. [CR43Potential.lean](CR43Potential.lean) defines the potential `F`, its gradient `p` (the intermediate column marginal) and Hessian form, and proves `(1-κ) Var_p(h) ≤ hᵀF''h ≤ Var_p(h)`. The lower bound comes from the oscillation contraction of the Jacobian, its self-adjointness in the `p`-weighted product, and an iterated Cauchy–Schwarz argument.

The written proof works with the Legendre dual `Ψ = F* - KL(·‖c)`. The formalization states every dual quantity through primal points `q = p(z)`. [CR43Dual.lean](CR43Dual.lean) proves `D_F(y,z) = ∑ rᵢ KL(πᵢ(z)‖πᵢ(y)) ≥ KL(p(z)‖p(y))` (convexity of `Ψ`) and injectivity of `p` modulo constants, and [CR43Inverse.lean](CR43Inverse.lean) proves that `p` maps onto the open simplex by minimizing a coercive function. [CR43Smooth.lean](CR43Smooth.lean) shows that the reduced gradient map on gauge coordinates has an invertible derivative and that its global inverse is differentiable (inverse function theorem, `to_local_left_inverse`). [CR43Relative.lean](CR43Relative.lean) proves `D_F(y,z) ≤ λ KL(p(z)‖p(y))` whenever `λ(1-κ) ≥ 1`. It uses the concavity of `D_F(y, ∇F⁻¹(q_s)) - λ KL(q_s‖p(y))` along the straight segment `q_s` in the simplex, which is the relative smoothness `Ψ'' ≤ β⁻¹ H''` of the written proof.

[CR43Energy.lean](CR43Energy.lean) proves `κ(1+β) ≤ 1` for `β = 2123/2500` from rational bounds on `√43`. It also proves the three-point and increment identities, inequality (3) through the tilted test point `q* ∝ w e^{-βb}`, and the energy step (4). [CR43Scalar.lean](CR43Scalar.lean) states the pointwise inequality `ScalarIneq` and derives inequality (5) from it, through the chord bounds for the kinetic cubic and the positive square, the unimodality of their chord functions, and `E_c W ≤ 1`. [CR43Tail.lean](CR43Tail.lean) proves that the velocity oscillations are eventually at most `L = 443/200`, by the triple-angle inequality `κ tanh(3B/4) < tanh(B/4)` for `B ≥ L` and an iterated bound. [CR43Main.lean](CR43Main.lean) runs the energy argument: the energy decreases on the tail, so the centered velocities vanish, the intermediate marginals tend to `c`, and continuity of the inverse gradient gives convergence of the log iterates. Its theorem `cross_ratio_43_converges_of_scalar` is the convergence theorem with `ScalarIneq` as its only extra hypothesis.

## The interval certificate

[Checker.lean](Checker.lean) is a port of `verify_cross_ratio_43.py` to Lean definitions that the kernel can evaluate (structural recursion only). It adds explicit guards for every precondition used by the soundness proof: series arguments within `±7`, and a positive denominator. Compiled evaluation reproduces the Python cell counts of all four charts. The adaptive subdivision is split by a plan tree: [certificate/CertData.lean](certificate/CertData.lean) holds the plan tree and the deferred cells of each chart, and the 66 modules `certificate/Chunk*.lean` prove `cover … 80 cell = true` for 8,449 deferred cells by `decide +kernel`, at most 40 cell evaluations each. [CR43Certificate.lean](CR43Certificate.lean) checks by `decide +kernel` that each plan tree splits the root cell into exactly the deferred cells, and assembles the chunk theorems.

The soundness proof shows that each checker operation encloses its real counterpart, in [CR43Interval.lean](CR43Interval.lean). It also proves:

- the Taylor loop and the four doublings enclose `exp`, `E1(t) = (eᵗ-1)/t` and `E2(t) = (eᵗ-1-t)/t²`, with the tail bound from `Real.exp_bound`, and these functions are increasing because they are integrals of increasing functions of `t` ([CR43Series.lean](CR43Series.lean));
- the curvature fallback is sound: for a function with second derivative at most `m`, the secant defect is at most `m(x-a)(b-x)(b-a)/2`, and the defect of `E1` is bounded by integrating that of `e^{sT}` ([CR43Secant.lean](CR43Secant.lean));
- `scalarLower ≥ 0` gives the scalar inequality at every point of a cell ([CR43Cell.lean](CR43Cell.lean), [CR43Lower.lean](CR43Lower.lean));
- the cover, the plan tree and the four charts of the root cell cover every `(a, b, T)` in the domain of `ScalarIneq` ([CR43Cover.lean](CR43Cover.lean)).

No `native_decide` is used anywhere.

## Checking

From the repository root,

    bash code/general/cross_ratio_43_convergence/check_lean.sh

compiles all modules, checks the certificate modules with at most nine concurrent Lean processes under a resident-memory watchdog, and prints the axioms of the final theorem. Regenerate the certificate modules with `python3 code/general/cross_ratio_43_convergence/gen_plan.py 40 lean/general/cross_ratio_43_convergence/certificate 3500` and the assembly module with `python3 code/general/cross_ratio_43_convergence/gen_top.py lean/general/cross_ratio_43_convergence/certificate lean/general/cross_ratio_43_convergence/CR43Certificate.lean`.

## Run record

All runs used Lean 4.35.0 with the repository's Mathlib project, on 2026-12-04 (UTC).

| Step | Record |
| --- | --- |
| Generic modules, analytic and soundness modules, `Checker`, `CertData` | Clean rebuild from an empty build directory, 06:58–07:02, one process at a time: 26 modules, 215 s in total, peak 3.8 GB; no errors |
| 66 certificate modules | 05:25–08:40:50, at most nine concurrent processes under a 20 GB resident-memory watchdog: all passed, 92,094 s of Lean time in total, at most 2.25 GB per process. The chunk sources and `CertData.lean` are byte-identical to the files in [certificate/](certificate) |
| `CR43Certificate.lean` | 08:43, 25 s, peak 5.1 GB. Output: `'BDRS.CR43.cross_ratio_43_bdrs_converges' depends on axioms: [propext, Classical.choice, Quot.sound]` |

No module contains `sorry`, `admit`, a new `axiom`, or `native_decide`.
