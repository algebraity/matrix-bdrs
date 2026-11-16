import NoPeriodTwo
import Mathlib.LinearAlgebra.Matrix.Rank

namespace BDRS.PeriodicGradientRank
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators Matrix
noncomputable section
set_option maxHeartbeats 0

variable {I J T : Type*} [Fintype I] [Nonempty I]
  [Fintype J] [Nonempty J] [DecidableEq J] [Fintype T] [DecidableEq T]

def reciprocalTable (q : T → J → ℝ) : Matrix J T ℝ := fun j t => 1/q t j

def rowCoefficients (K : I → J → ℝ) (r : I → ℝ)
    (z : T → J → ℝ) : Matrix I T ℝ := fun i t => r i/rowDen K (z t) i

lemma actual_gradient_product (K : I → J → ℝ) (r : I → ℝ)
    (z : T → J → ℝ) (j : J) (t : T) :
    ((Matrix.transpose (Matrix.of K))*rowCoefficients K r z) j t = colDen K r (z t) j := rfl

/-- Arbitrary positive actual images, with independent positive phase gauges.
No permutation, recurrence or common-total premise is required. -/
theorem reciprocal_table_factorization {K : I → J → ℝ} {r : I → ℝ}
    {c : J → ℝ} {q z : T → J → ℝ} (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ t j, 0 < q t j) (hz : ∀ t j, 0 < z t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (z t) j = lam t*q t j) :
    reciprocalTable q =
      (Matrix.diagonal (fun j => 1/c j)*
        ((Matrix.transpose (Matrix.of K))*rowCoefficients K r z))*Matrix.diagonal lam := by
  ext j t
  rw [Matrix.mul_diagonal, Matrix.diagonal_mul, actual_gradient_product]
  have hD := colDen_of_sinkhorn hK hr (hz t) (hq t) (hlam t) (hS t) j
  rw [hD]
  unfold reciprocalTable
  field_simp [ne_of_gt (hc j), ne_of_gt (hlam t), ne_of_gt (hq t j)]
  <;> ring

theorem reciprocal_table_rank_le {K : I → J → ℝ} {r : I → ℝ}
    {c : J → ℝ} {q z : T → J → ℝ} (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ t j, 0 < q t j) (hz : ∀ t j, 0 < z t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (z t) j = lam t*q t j) :
    Matrix.rank (reciprocalTable q) ≤ Matrix.rank (Matrix.of K) := by
  rw [reciprocal_table_factorization lam hK hr hc hq hz hlam hS]
  calc
    _ ≤ Matrix.rank (Matrix.diagonal (fun j => 1/c j)*
          ((Matrix.transpose (Matrix.of K))*rowCoefficients K r z)) := Matrix.rank_mul_le_left _ _
    _ ≤ Matrix.rank ((Matrix.transpose (Matrix.of K))*rowCoefficients K r z) := Matrix.rank_mul_le_right _ _
    _ ≤ Matrix.rank (Matrix.transpose (Matrix.of K)) := Matrix.rank_mul_le_left _ _
    _ = Matrix.rank (Matrix.of K) := Matrix.rank_transpose _

theorem reciprocal_table_row_bound {K : I → J → ℝ} {r : I → ℝ}
    {c : J → ℝ} {q z : T → J → ℝ} (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ t j, 0 < q t j) (hz : ∀ t j, 0 < z t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (z t) j = lam t*q t j) :
    Matrix.rank (reciprocalTable q) ≤ Fintype.card I :=
  (reciprocal_table_rank_le lam hK hr hc hq hz hlam hS).trans
    (Matrix.rank_le_card_height (Matrix.of K))

/-- Every selected reciprocal minor larger than the row count vanishes exactly. -/
theorem reciprocal_minor_eq_zero {K : I → J → ℝ} {r : I → ℝ}
    {c : J → ℝ} {q z : T → J → ℝ} (lam : T → ℝ)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ t j, 0 < q t j) (hz : ∀ t j, 0 < z t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (z t) j = lam t*q t j)
    {k : ℕ} (row : Fin k → J) (time : Fin k → T) (hk : Fintype.card I < k) :
    Matrix.det ((reciprocalTable q).submatrix row time) = 0 := by
  by_contra hn
  have hfull := Matrix.rank_of_det_ne_zero hn
  have hle := (Matrix.rank_submatrix_le (reciprocalTable q) row time).trans
    (reciprocal_table_row_bound lam hK hr hc hq hz hlam hS)
  rw [hfull] at hle
  simp only [Fintype.card_fin] at hle
  omega

#print axioms reciprocal_table_factorization
#print axioms reciprocal_table_rank_le
#print axioms reciprocal_table_row_bound
#print axioms reciprocal_minor_eq_zero
end
end BDRS.PeriodicGradientRank
