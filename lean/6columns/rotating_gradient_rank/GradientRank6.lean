import NoPeriodTwo
import Mathlib.LinearAlgebra.Matrix.Rank

namespace BDRS.RotatingGradientRank
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators Matrix
noncomputable section
set_option maxHeartbeats 0
abbrev C := Fin 6
def reciprocalCirculant (q : C → ℝ) : Matrix C C ℝ := fun j t => 1/q (j-t)
variable {I : Type*} [Fintype I] [Nonempty I]

def rowCoefficients (K : I → C → ℝ) (r : I → ℝ) (x : C → C → ℝ) : Matrix I C ℝ :=
  fun i t => r i/rowDen K (x t) i

lemma actual_gradient_product (K : I → C → ℝ) (r : I → ℝ) (x : C → C → ℝ) (j t : C) :
    ((Matrix.transpose K)*rowCoefficients K r x) j t=colDen K r (x t) j := rfl

/-- The reciprocal circulant factors through the actual kernel's row space.
Inputs need not satisfy a recurrence; only their six actual outputs are used. -/
theorem reciprocal_circulant_factorization {K : I → C → ℝ} {r : I → ℝ}
    {c q : C → ℝ} {x : C → C → ℝ} (lam : C → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ j, 0 < q j) (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (x t) j=lam t*q (j-t)) :
    reciprocalCirculant q=
      (Matrix.diagonal (fun j => 1/c j)*((Matrix.transpose K)*rowCoefficients K r x))*
        Matrix.diagonal lam := by
  ext j t
  rw [Matrix.mul_diagonal,Matrix.diagonal_mul,actual_gradient_product]
  have hD := colDen_of_sinkhorn hK hr (hx t) (fun j => hq (j-t)) (hlam t) (hS t) j
  rw [hD]
  unfold reciprocalCirculant
  field_simp [ne_of_gt (hc j),ne_of_gt (hlam t),ne_of_gt (hq (j-t))]
  <;> ring

theorem rotating_gradient_rank_le {K : I → C → ℝ} {r : I → ℝ}
    {c q : C → ℝ} {x : C → C → ℝ} (lam : C → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ j, 0 < q j) (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (x t) j=lam t*q (j-t)) :
    Matrix.rank (reciprocalCirculant q) ≤ Matrix.rank (K : Matrix I C ℝ) := by
  rw [reciprocal_circulant_factorization lam hK hr hc hq hx hlam hS]
  calc
    _ ≤ Matrix.rank (Matrix.diagonal (fun j => 1/c j)*((Matrix.transpose K)*rowCoefficients K r x)) :=
      Matrix.rank_mul_le_left _ _
    _ ≤ Matrix.rank ((Matrix.transpose K)*rowCoefficients K r x) := Matrix.rank_mul_le_right _ _
    _ ≤ Matrix.rank (Matrix.transpose K) := Matrix.rank_mul_le_left _ _
    _ = Matrix.rank (K : Matrix I C ℝ) := Matrix.rank_transpose _

theorem rotating_gradient_row_bound {K : I → C → ℝ} {r : I → ℝ}
    {c q : C → ℝ} {x : C → C → ℝ} (lam : C → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ j, 0 < q j) (hx : ∀ t j, 0 < x t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (x t) j=lam t*q (j-t)) :
    Matrix.rank (reciprocalCirculant q) ≤ Fintype.card I :=
  (rotating_gradient_rank_le lam hK hr hc hq hx hlam hS).trans (Matrix.rank_le_card_height (K : Matrix I C ℝ))

#print axioms reciprocal_circulant_factorization
#print axioms rotating_gradient_rank_le
#print axioms rotating_gradient_row_bound
end
end BDRS.RotatingGradientRank
