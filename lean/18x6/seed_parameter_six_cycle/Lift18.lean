import Root18
import CovariantRowLift

namespace BDRS.RationalNewtonModel18
open BDRS.RationalRoot BDRS.RationalNewtonCertificate18 BDRS.RealRotatingSix BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section

/-- Every integer row count at least18 has a positive probability-marginal failure.
These are row subdivisions of the18-row model and can have repeated row directions. -/
theorem counterexample_for_every_m_ge_eighteen {m : ℕ} (hm : 18≤m) :
    ∃ M : Fin m → C6 → ℝ, ∃ ρ : Fin m → ℝ,
      (∀ i j, 0<M i j) ∧ (∀ i, 0<ρ i) ∧ (∀ j, 0<c j) ∧ (∀ j, 0 < initialV qdata j) ∧
      (∑ i, ρ i=1) ∧ (∑ j, c j=1) ∧
      (∀ n, ((bdrsStep ρ c)^[n+7] (M,initialV qdata)).1=((bdrsStep ρ c)^[n+1] (M,initialV qdata)).1) ∧
      Function.Injective (fun n : Fin 6 => ((bdrsStep ρ c)^[n.val+1] (M,initialV qdata)).1) ∧
      ¬ ∃ X : Fin m → C6 → ℝ,
        Tendsto (fun n => ((bdrsStep ρ c)^[n] (M,initialV qdata)).1) atTop (𝓝 X) := by
  obtain ⟨t,ht,hF⟩ := exists_model_root
  apply counterexample_in_every_larger_row_count (model_box_root_implies_counterexample t ht hF)
  rw [row_count]
  exact hm

#print axioms counterexample_for_every_m_ge_eighteen
end
end BDRS.RationalNewtonModel18
