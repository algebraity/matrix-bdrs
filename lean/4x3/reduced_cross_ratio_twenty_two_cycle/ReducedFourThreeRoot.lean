import ReducedFourThreeCenterBounds

namespace BDRS.ReducedFourThree
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000

/-- Unconditional root existence for the exact three-column shooting model. -/
theorem exists_shooting_root : ∃ u : Controls → ℝ,
    (∀ h, |u h-1| ≤ 1/100000000000000000000000000000000000000000000000000000000000000000) ∧ (∀ o, model.F u o = 0) := by
  apply BDRS.Shooting.shooting_root_of_finite_bounds model Cmat Jhat
    5000 (1/1000000) (1/100000000000000000000000000000000000000000000000000000000000000000)
    (1/100000000000000000000000000000000000000000000000000000000000000000000000000000000)
    (1/10000000000000000000000000000000000000000000000000000000000000000000000000000000000000)
    (1/1000000000000)
  · exact fun o i j => (P_pos (phase o) i j).le
  · exact fun o i => P_sum (phase o) i
  · exact fun o i => (W_pos (phase o) 2 i).le
  · exact fun o => W_sum (phase o) 2
  · exact fun o i => (W_pos (phase o) ⟨(column o).val, by omega⟩ i).le
  · exact fun o => W_sum (phase o) ⟨(column o).val, by omega⟩
  · exact fun o => (A_pos (phase o) (column o)).le
  · exact fun o => A_le_two (phase o) (column o)
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · exact C_norm
  · exact E_norm
  · exact actual_center_error
  · intro o
    simpa only [model, decimal, Nat.cast_ofNat] using A_rounding (phase o) (column o)
  · norm_num
  · norm_num [Fintype.card_fin]
  · norm_num [Fintype.card_fin]

#print axioms exists_shooting_root
end
end BDRS.ReducedFourThree
