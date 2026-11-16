import GroupedConvergence
import RankOne

namespace BDRS.GroupedColumns
open BDRS.Cycle Filter
open scoped Topology BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Positive proportional-column representation with one or two nonempty classes. -/
def HasAtMostTwoColumnDirections (M : I → J → ℝ) : Prop :=
  (∃ p : I → ℝ, ∃ b : J → ℝ,
    (∀ i, 0 < p i) ∧ (∀ j, 0 < b j) ∧ M = rankOneMatrix p b) ∨
  (∃ B : I → Fin 2 → ℝ, ∃ g : J → Fin 2, ∃ a : J → ℝ,
    (∀ i t, 0 < B i t) ∧ Function.Surjective g ∧ (∀ j, 0 < a j) ∧ M = groupedMatrix B g a)

/-- Every positive matrix with at most two proportional column classes converges for all positive starts. -/
theorem convergence_of_at_most_two_column_directions {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hdir : HasAtMostTwoColumnDirections M)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j) :
    ∃ p : I → ℝ, ∃ b : J → ℝ,
      (∀ i, 0 < p i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1)
        atTop (𝓝 (fun i j => p i*M i j*b j)) ∧
      (∀ i, ∑ j, p i*M i j*b j = r i) ∧
      (∀ j, ∑ i, p i*M i j*b j = c j) := by
  rcases hdir with ⟨p,b,hp,hb,hM⟩ | ⟨B,g,a,hB,hg,ha,hM⟩
  · rw [hM]
    exact rankOne_bdrs_converges hp hb hr hc hmass hv
  · rw [hM]
    exact grouped_bdrs_converges hB hg ha hr hc hmass hv

#print axioms convergence_of_at_most_two_column_directions
end
end BDRS.GroupedColumns
