import BalancedDerivative
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Algebra.Order.Star.Real

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def balancedGramFactor (P : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) : Matrix I J ℝ :=
  fun i j => P i j/(Real.sqrt (r i)*Real.sqrt (c j))

def balancedGram (P : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) : Matrix J J ℝ :=
  Matrix.conjTranspose (balancedGramFactor P r c)*balancedGramFactor P r c

theorem balancedGram_posSemidef (P : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) :
    (balancedGram P r c).PosSemidef :=
  Matrix.posSemidef_conjTranspose_mul_self _

/-- The actual reversible Jacobian is similar, by the POSITIVE column weights,
to a symmetric positive semidefinite Gram matrix. -/
theorem balancedGram_similarity {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (j h : J) :
    balancedGram P r c j h=
      Real.sqrt (c j)*balancedJacobian P r c j h/Real.sqrt (c h) := by
  classical
  unfold balancedGram
  rw [Matrix.mul_apply]
  simp only [Matrix.conjTranspose_apply,star_trivial]
  unfold balancedGramFactor balancedJacobian
  rw [Finset.mul_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  have hsri := Real.sq_sqrt (hr i).le
  have hscj := Real.sq_sqrt (hc j).le
  field_simp [ne_of_gt (hr i),ne_of_gt (hc j),
    ne_of_gt (Real.sqrt_pos.2 (hr i)),ne_of_gt (Real.sqrt_pos.2 (hc j)),
    ne_of_gt (Real.sqrt_pos.2 (hc h))]
  <;> ring_nf
  <;> simp only [hsri,hscj]
  <;> ring

theorem balancedGram_root_fixed {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) (j : J) :
    ∑ h,balancedGram P r c j h*Real.sqrt (c h)=Real.sqrt (c j) := by
  have heq : ∀ h,balancedGram P r c j h*Real.sqrt (c h)=
      Real.sqrt (c j)*balancedJacobian P r c j h := by
    intro h
    rw [balancedGram_similarity hr hc]
    field_simp [ne_of_gt (Real.sqrt_pos.2 (hc h))]
  simp_rw [heq]
  rw [←Finset.mul_sum,balancedJacobian_row_sum hr hc hrow hcol,mul_one]

theorem balancedGram_operator_positive [DecidableEq J]
    (P : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) :
    (balancedGram P r c).toEuclideanLin.IsPositive :=
  Matrix.isPositive_toEuclideanLin_iff.2 (balancedGram_posSemidef P r c)

#print axioms balancedGram_similarity
#print axioms balancedGram_root_fixed
#print axioms balancedGram_operator_positive
end
end BDRS.RankTwoNeighborhood
