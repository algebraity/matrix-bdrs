import TwoRowFiveOrder

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

def nextFive : Fin 5 ≃ Fin 5 where
  toFun t := t+1
  invFun t := t-1
  left_inv t := by fin_cases t <;> decide
  right_inv t := by fin_cases t <;> decide

/-- Every actual positive two-row projective period-five orbit is constant, for all finite column counts. -/
theorem no_projective_five_cycle {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c : J → ℝ}
    {q : Fin 5 → J → ℝ} {lam : Fin 5 → ℝ}
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    (hq : ∀ t j, 0<q t j) (hlam : ∀ t, 0<lam t)
    (hS : ∀ t j, sinkhorn K r c (fun j => (q t j)^2/q (t-1) j) j=lam t*q (t+1) j) :
    ∀ t, ∃ alpha : ℝ, 0<alpha ∧ ∀ j, q t j=alpha*q 0 j := by
  have hS' : ∀ t j, sinkhorn K r c (fun j => (q t j)^2/q (nextFive.symm t) j) j=
      lam t*q (nextFive t) j := hS
  obtain ⟨x,s,hx,hs,himage,hrec,_⟩ :=
    scalar_cycle_of_arbitrary_positive_two_row_matrix nextFive hK hr hc hq hlam hS'
  have h0 := hrec 0
  have h1 := hrec 1
  have h2 := hrec 2
  have h3 := hrec 3
  have h4 := hrec 4
  norm_num [nextFive] at h0 h1 h2 h3 h4
  have hconst := scalar_five_cycle_constant (fun j => div_pos (hK 0 j) (hK 1 j)) hc
    (div_pos (hr 0) (hr 1)) (hx 0) (hx 1) (hx 2) (hx 3) (hx 4)
    h0.symm h1.symm h2.symm h3.symm h4.symm
  have hall : ∀ t, x t=x 0 := by
    intro t
    fin_cases t
    · rfl
    · exact hconst.1.symm
    · exact hconst.2.1.symm
    · exact hconst.2.2.1.symm
    · exact hconst.2.2.2.symm
  intro t
  refine ⟨s t/s 0,div_pos (hs t) (hs 0),?_⟩
  intro j
  rw [himage,himage,hall]
  field_simp [ne_of_gt (hs 0)]

#print axioms no_projective_five_cycle
end
end BDRS.TwoRow
