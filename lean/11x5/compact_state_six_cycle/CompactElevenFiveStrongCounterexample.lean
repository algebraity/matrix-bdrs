import CompactElevenFiveStructure

namespace BDRS.CompactElevenFive
open BDRS.Cycle BDRS.ProjectiveCycle Filter
open scoped BigOperators Topology
noncomputable section

/-- The same proved root gives a full-rank input with eleven distinct row directions. -/
theorem rank_five_distinct_row_counterexample :
    ∃ M : Rows → Cols → ℝ, ∃ v : Cols → ℝ,
      (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧ Matrix.rank (Matrix.of M) = 5 ∧
      (∀ i k, i ≠ k → ¬ ∃ a : ℝ, ∀ j, M i j = a*M k j) ∧
      (∀ i, 0 < r i) ∧ (∀ j, 0 < c j) ∧ (∑ i, r i = 1) ∧ (∑ j, c j = 1) ∧
      (∀ n, ((bdrsStep r c)^[n+7] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) ∧
      Function.Injective (fun k : Times => ((bdrsStep r c)^[k.val+1] (M,v)).1) ∧
      (∀ d, 0 < d →
        (∀ n, ((bdrsStep r c)^[n+d+1] (M,v)).1 = ((bdrsStep r c)^[n+1] (M,v)).1) → 6 ≤ d) ∧
      ¬ ∃ L : Rows → Cols → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 L) := by
  obtain ⟨u, hu, hF⟩ := exists_shooting_root
  change ∀ h, |u h-1| ≤ radius at hu
  have h := distinct_normalized_state_root_realization 4 K_pos r_pos c_pos
    (phaseVector_pos hu 0) (phaseVector_pos hu (0-1))
    (phaseVector_last u 0) (phaseVector_last u (0-1)) (by norm_num : 2 ≤ 6)
    (phase_state_return hu hF) (state_current_phase_injective hu hF)
  dsimp only [phaseState] at h
  refine ⟨(fun i j => K i j*phaseVector u 0 j),
    (fun j => phaseVector u 0 j/phaseVector u (0-1) j),
    h.1, h.2.1, column_scaled_rank_five (phaseVector_pos hu 0),
    (fun i k hik => column_scaled_rows_nonproportional (phaseVector_pos hu 0) hik),
    r_pos, c_pos, r_sum, c_sum, ?_, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩
  simpa only [show ∀ n : ℕ, n+6+1 = n+7 by intro n; omega] using h.2.2.1

#print axioms rank_five_distinct_row_counterexample
end
end BDRS.CompactElevenFive
