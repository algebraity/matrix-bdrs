import PolynomialTransitions

namespace BDRS.FiniteQuery
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def prod3 (f : Fin 3 → ℝ) : ℝ := f 0*f 1*f 2

def except3 (f : Fin 3 → ℝ) (j : Fin 3) : ℝ :=
  ![f 1*f 2,f 0*f 2,f 0*f 1] j

lemma except3_mul (f : Fin 3 → ℝ) (j : Fin 3) : except3 f j*f j = prod3 f := by
  fin_cases j <;> dsimp [except3,prod3] <;> ring

lemma prod3_pos {f : Fin 3 → ℝ} (hf : ∀ j, 0 < f j) : 0 < prod3 f :=
  mul_pos (mul_pos (hf 0) (hf 1)) (hf 2)

lemma except3_pos {f : Fin 3 → ℝ} (hf : ∀ j, 0 < f j) : ∀ j, 0 < except3 f j := by
  intro j
  fin_cases j <;> dsimp [except3] <;> exact mul_pos (hf _) (hf _)

def clearedInput (prev cur : Fin 3 → ℝ) (j : Fin 3) : ℝ := (cur j)^2*except3 prev j

def clearedGradient (K : Fin 3 → Fin 3 → ℝ) (r z : Fin 3 → ℝ) (j : Fin 3) : ℝ :=
  ∑ i, r i*K i j*except3 (rowDen K z) i

lemma clearedInput_pos {prev cur : Fin 3 → ℝ} (hp : ∀ j, 0 < prev j)
    (hc : ∀ j, 0 < cur j) : ∀ j, 0 < clearedInput prev cur j :=
  fun j => mul_pos (sq_pos_of_pos (hc j)) (except3_pos hp j)

lemma clearedInput_relation (prev cur : Fin 3 → ℝ) (j : Fin 3) :
    clearedInput prev cur j*prev j = prod3 prev*(cur j)^2 := by
  dsimp [clearedInput]
  rw [mul_assoc,except3_mul]
  ring

lemma clearedGradient_identity {K : Fin 3 → Fin 3 → ℝ} {r z : Fin 3 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (j : Fin 3) :
    clearedGradient K r z j = prod3 (rowDen K z)*colDen K r z j := by
  unfold clearedGradient colDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [←except3_mul (rowDen K z) i]
  field_simp [ne_of_gt (rowDen_pos hK hz i)]

#print axioms clearedInput_relation
#print axioms clearedGradient_identity
end
end BDRS.FiniteQuery
