import Counterexample24

namespace BDRS.Cycle.Witness24
open scoped BigOperators
noncomputable section
def ratioOne : Fin 6 → ℝ := ![2048,4096,256,1/32,4,256]
def ratioTwo : Fin 6 → ℝ := ![16384,262144,32768,1/4,1/256,32]

lemma phase_ratio_one (n : Fin 6) : A n.val 0 1=ratioOne n*A n.val 0 0 := by
  fin_cases n <;> unfold A explicitState <;> norm_num [K,exponent,Q,q,ratioOne] <;> ring

lemma phase_ratio_two (n : Fin 6) : A n.val 0 2=ratioTwo n*A n.val 0 0 := by
  fin_cases n <;> unfold A explicitState <;> norm_num [K,exponent,Q,q,ratioTwo] <;> ring

/-- The frozen original24 witness has six distinct actual matrix phases. -/
theorem six_phases_injective : Function.Injective (fun n : Fin 6 => A n.val) := by
  intro n m h
  have h0 := congrFun (congrFun h 0) 0
  have h1 := congrFun (congrFun h 0) 1
  have h2 := congrFun (congrFun h 0) 2
  dsimp only at h0 h1 h2
  have hp := ne_of_gt (A_entry_pos m.val 0 0)
  have hr1 : ratioOne n=ratioOne m := by
    apply mul_right_cancel₀ hp
    calc
      ratioOne n*A m.val 0 0=ratioOne n*A n.val 0 0 := by rw [h0]
      _ = A n.val 0 1 := (phase_ratio_one n).symm
      _ = A m.val 0 1 := h1
      _ = ratioOne m*A m.val 0 0 := phase_ratio_one m
  have hr2 : ratioTwo n=ratioTwo m := by
    apply mul_right_cancel₀ hp
    calc
      ratioTwo n*A m.val 0 0=ratioTwo n*A n.val 0 0 := by rw [h0]
      _ = A n.val 0 2 := (phase_ratio_two n).symm
      _ = A m.val 0 2 := h2
      _ = ratioTwo m*A m.val 0 0 := phase_ratio_two m
  have hboth : ratioOne n=ratioOne m ∧ ratioTwo n=ratioTwo m := ⟨hr1,hr2⟩
  fin_cases n <;> fin_cases m
  all_goals first | rfl | (norm_num [ratioOne,ratioTwo] at hboth)

#print axioms six_phases_injective
end
end BDRS.Cycle.Witness24
