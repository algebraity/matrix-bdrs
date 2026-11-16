import GroupedRowsOriginal
import RankOne

namespace BDRS.GroupedRows
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def HasAtMostTwoRowDirections (M : I → J → ℝ) : Prop :=
  (∃ a : I → ℝ, ∃ b : J → ℝ, (∀ i, 0<a i) ∧ (∀ j, 0<b j) ∧ M=BDRS.GroupedColumns.rankOneMatrix a b) ∨
  (∃ N : Fin 2 → J → ℝ, ∃ g : I → Fin 2, ∃ a : I → ℝ,
    (∀ l j, 0<N l j) ∧ Function.Surjective g ∧ (∀ i, 0<a i) ∧ M=groupedMatrix N g a)

lemma rankOne_projective_cycle_constant {T : Type*} (e : T ≃ T) (t0 : T)
    {a r : I → ℝ} {b c : J → ℝ} {q : T → J → ℝ} {lam : T → ℝ}
    (ha : ∀ i, 0<a i) (hb : ∀ j, 0<b j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    (hq : ∀ t j, 0<q t j) (hlam : ∀ t, 0<lam t)
    (hS : ∀ t j, sinkhorn (BDRS.GroupedColumns.rankOneMatrix a b) r c
      (fun j => (q t j)^2/q (e.symm t) j) j=lam t*q (e t) j) :
    ∀ t, ∃ alpha : ℝ, 0<alpha ∧ ∀ j, q t j=alpha*q t0 j := by
  let j0 : J := Classical.arbitrary J
  have hratio : ∀ t j, q t j/q t j0=(c j/b j)/(c j0/b j0) := by
    intro t j
    have hz : ∀ j, 0<(q (e.symm t) j)^2/q (e.symm (e.symm t)) j :=
      fun j => div_pos (sq_pos_of_pos (hq (e.symm t) j)) (hq (e.symm (e.symm t)) j)
    have h := BDRS.GroupedColumns.rankOne_sinkhorn_ratio ha hb hr hc hz j j0
    rw [hS,hS] at h
    simp only [Equiv.apply_symm_apply] at h
    simpa only [mul_div_mul_left _ _ (ne_of_gt (hlam (e.symm t)))] using h
  intro t
  refine ⟨q t j0/q t0 j0,div_pos (hq t j0) (hq t0 j0),?_⟩
  intro j
  have hcross := (div_eq_div_iff (ne_of_gt (hq t j0)) (ne_of_gt (hq t0 j0))).1
    ((hratio t j).trans (hratio t0 j).symm)
  rw [div_mul_eq_mul_div]
  apply (eq_div_iff (ne_of_gt (hq t0 j0))).2
  convert hcross using 1 <;> ring

/-- Any positive matrix with at most two proportional row classes excludes projective period four. -/
theorem no_four_cycle_of_two_row_directions {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hstructure : HasAtMostTwoRowDirections M) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    {q : Fin 4 → J → ℝ} {lam : Fin 4 → ℝ}
    (hq : ∀ t j, 0<q t j) (hlam : ∀ t, 0<lam t)
    (hS : ∀ t j, sinkhorn M r c (fun j => (q t j)^2/q (t-1) j) j=lam t*q (t+1) j) :
    ∀ t, ∃ alpha : ℝ, 0<alpha ∧ ∀ j, q t j=alpha*q 0 j := by
  rcases hstructure with ⟨a,b,ha,hb,hM⟩ | ⟨N,g,a,hN,hg,ha,hM⟩
  · rw [hM] at hS
    exact rankOne_projective_cycle_constant BDRS.TwoRow.nextFour 0 ha hb hr hc hq hlam hS
  · apply BDRS.TwoRow.no_projective_four_cycle hN (groupMass_pos hg hr) hc hq hlam
    intro t j
    have h := hS t j
    rw [hM,sinkhorn_grouped hN ha (fun j => div_pos (sq_pos_of_pos (hq t j)) (hq (t-1) j))] at h
    exact h

/-- Any positive matrix with at most two proportional row classes excludes projective period five. -/
theorem no_five_cycle_of_two_row_directions {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hstructure : HasAtMostTwoRowDirections M) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    {q : Fin 5 → J → ℝ} {lam : Fin 5 → ℝ}
    (hq : ∀ t j, 0<q t j) (hlam : ∀ t, 0<lam t)
    (hS : ∀ t j, sinkhorn M r c (fun j => (q t j)^2/q (t-1) j) j=lam t*q (t+1) j) :
    ∀ t, ∃ alpha : ℝ, 0<alpha ∧ ∀ j, q t j=alpha*q 0 j := by
  rcases hstructure with ⟨a,b,ha,hb,hM⟩ | ⟨N,g,a,hN,hg,ha,hM⟩
  · rw [hM] at hS
    exact rankOne_projective_cycle_constant BDRS.TwoRow.nextFive 0 ha hb hr hc hq hlam hS
  · apply BDRS.TwoRow.no_projective_five_cycle hN (groupMass_pos hg hr) hc hq hlam
    intro t j
    have h := hS t j
    rw [hM,sinkhorn_grouped hN ha (fun j => div_pos (sq_pos_of_pos (hq t j)) (hq (t-1) j))] at h
    exact h

#print axioms no_four_cycle_of_two_row_directions
#print axioms no_five_cycle_of_two_row_directions
end
end BDRS.GroupedRows
