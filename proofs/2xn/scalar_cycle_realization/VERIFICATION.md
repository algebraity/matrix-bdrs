# Complete scalar-cycle to original-problem Lean bridge

Agent 3, recorded 2026-11-16 02:44 UTC. The [full proof](PROOF.md) is implemented by [TwoRowProfileInjectivity.lean](../../../lean/2xn/scalar_cycle_realization/TwoRowProfileInjectivity.lean), [TwoRowRealization.lean](../../../lean/2xn/scalar_cycle_realization/TwoRowRealization.lean), and [TwoRowProblemRealization.lean](../../../lean/2xn/scalar_cycle_realization/TwoRowProblemRealization.lean).

`normalized_profile_injective` proves projective injectivity for every positive general kernel `(d*k,d)` when two ratios differ. `sinkhorn_profile_pair` is the exact actual matrix transition, and `scalar_recurrence_profiles` constructs the positive exact cumulative recurrence from every positive scalar solution using two-step induction.

`scalar_periodic_cycle_realization` fixes arbitrary positive `k,d,c,r`, a nonconstant positive scalar `p`-cycle, and distinct column ratios. It states the explicit input `M=K diag profile(x₁)` and auxiliary `v=profile(x₁)/profile(x₀)`, their positivity, and nonexistence of a limit for the original iterates `((bdrsStep r c)^[n] (M,v)).1`. This uses the actual generic original-iteration periodic nonconvergence theorem; it is not merely an auxiliary direction or scalar claim.

The strongest wrapper, `scalar_cycle_implies_original_problem_failure`, takes only positive `k,c,rho`, `p>0`, a positive nonconstant periodic scalar sequence, and its exact rational recurrence. It **constructs positive input `M`, row masses `r` and original multiplier `v`**, proves `Σr=Σc` and `r₀/r₁=rho`, and concludes nonconvergence of the actual original matrix iterates. Distinct ratios are proved from scalar nonconstancy, not assumed. Neither a valid-start reachability premise nor a preexisting matrix realization is left to the user.

All printed top theorems have exactly `propext`, `Classical.choice`, and `Quot.sound`. No numerical tolerance, interval enclosure, solver result, external theorem, additional axiom or unproved realization premise is involved. First successful complete equal-total wrapper check was in 2026-11-16 02:43 UTC; the exact canonical replay and source binding are recorded in the [result audit](../../../results/2xn/scalar_cycle_realization/LEAN_AUDIT.md).

Reproduce the complete source chain with:

```
bash code/2xn/scalar_cycle_realization/check_lean.sh
```

Together with the [already certified actual-matrix-to-scalar necessity](../row_ratio_reduction/VERIFICATION.md), this closes both directions needed by a future exact periodic scalar witness. It does not certify that any such witness exists. The previously proved period-four/five exclusions remain in force, and universal two-row convergence remains unresolved.
