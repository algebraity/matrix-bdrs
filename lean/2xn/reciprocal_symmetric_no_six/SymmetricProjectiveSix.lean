import SymmetricNoSix
import TwoRowCycles

namespace BDRS.TwoRow.Reciprocal
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.TwoRow
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def nextSymmetricSix : Fin 6 ≃ Fin 6 where
  toFun t := t+1
  invFun t := t-1
  left_inv t := by fin_cases t <;> decide
  right_inv t := by fin_cases t <;> decide

/-- Actual positive two-row projective six-profiles are constant in the stated physical symmetry class. -/
theorem no_projective_six_cycle_of_reciprocal_symmetry
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c : J → ℝ}
    {q : Fin 6 → J → ℝ} {lam : Fin 6 → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hbalanced : r 0=r 1) (hsym : SymmetricMeasure (fun j => K 0 j/K 1 j) c)
    (hq : ∀ t j,0<q t j) (hlam : ∀ t,0<lam t)
    (hS : ∀ t j,sinkhorn K r c (fun j => (q t j)^2/q (t-1) j) j=lam t*q (t+1) j) :
    ∀ t,∃ alpha : ℝ,0<alpha ∧ ∀ j,q t j=alpha*q 0 j := by
  have hS' : ∀ t j,sinkhorn K r c (fun j => (q t j)^2/q (nextSymmetricSix.symm t) j) j=
      lam t*q (nextSymmetricSix t) j := hS
  obtain ⟨x,s,hx,hs,himage,hrec,_⟩ :=
    scalar_cycle_of_arbitrary_positive_two_row_matrix nextSymmetricSix hK hr hc hq hlam hS'
  have hratio : r 0/r 1=1 := by rw [hbalanced,div_self (ne_of_gt (hr 1))]
  simp only [hratio] at hrec
  have hrec' : ∀ t,scalarMap (fun j => K 0 j/K 1 j) c 1 (x t) (x (t-1))=x (t+1) := hrec
  have hall := positive_six_word_constant (fun j => div_pos (hK 0 j) (hK 1 j)) hc hsym hx hrec'
  intro t
  refine ⟨s t/s 0,div_pos (hs t) (hs 0),?_⟩
  intro j
  rw [himage,himage,hall]
  field_simp [ne_of_gt (hs 0)]

#print axioms no_projective_six_cycle_of_reciprocal_symmetry
end
end BDRS.TwoRow.Reciprocal
