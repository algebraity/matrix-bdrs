import ClosedBallRoot
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

namespace BDRS.FiniteNewton
open scoped BigOperators Matrix
noncomputable section
variable {H : Type*} [Fintype H] [DecidableEq H]

def matVec (C : H → H → ℝ) (x : H → ℝ) (i : H) : ℝ := ∑ j, C i j*x j
def defect (C J : H → H → ℝ) (i h : H) : ℝ :=
  (if i=h then 1 else 0)-∑ j, C i j*J j h

lemma dot_bound (a v : H → ℝ) : |∑ j, a j*v j| ≤ (∑ j, |a j|)*‖v‖ := by
  calc
    |∑ j, a j*v j| ≤ ∑ j, |a j*v j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, |a j| *‖v‖ := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left
        (by simpa only [Real.norm_eq_abs] using norm_le_pi_norm v j) (abs_nonneg _)
    _ = (∑ j, |a j|)*‖v‖ := by rw [Finset.sum_mul]

lemma matVec_norm_bound {C : H → H → ℝ} {N : ℝ}
    (hN : 0 ≤ N) (hC : ∀ i, ∑ j, |C i j| ≤ N) (x : H → ℝ) :
    ‖matVec C x‖ ≤ N*‖x‖ := by
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg hN (norm_nonneg _))).2
  intro i
  exact (dot_bound (C i) x).trans (mul_le_mul_of_nonneg_right (hC i) (norm_nonneg _))

lemma defect_dot_identity (C J : H → H → ℝ) (v : H → ℝ) (i : H) :
    (∑ h, defect C J i h*v h) = v i-matVec C (matVec J v) i := by
  unfold defect matVec
  simp_rw [sub_mul, Finset.sum_mul]
  rw [Finset.sum_sub_distrib]
  simp only [ite_mul, one_mul, zero_mul]
  have hi : (∑ h, if i=h then v h else 0) = v i := by simp [eq_comm]
  rw [hi]
  congr 1
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro h _
  ring

lemma defect_difference (C J J₀ : H → H → ℝ) (i h : H) :
    defect C J i h = defect C J₀ i h-∑ j, C i j*(J j h-J₀ j h) := by
  unfold defect
  simp_rw [mul_sub, Finset.sum_sub_distrib]
  ring

theorem defect_row_bound {C J J₀ : H → H → ℝ} {N S e : ℝ}
    (hN : 0 ≤ N) (he : 0 ≤ e)
    (hC : ∀ i, ∑ j, |C i j| ≤ N) (hS : ∀ i, ∑ h, |defect C J₀ i h| ≤ S)
    (hJ : ∀ j h, |J j h-J₀ j h| ≤ e) (i : H) :
    (∑ h, |defect C J i h|) ≤ S+(Fintype.card H : ℝ)*e*N := by
  have hp : ∀ h, |defect C J i h| ≤ |defect C J₀ i h|+(∑ j, |C i j|)*e := by
    intro h
    rw [defect_difference C J J₀]
    calc
      |defect C J₀ i h-∑ j, C i j*(J j h-J₀ j h)| ≤
          |defect C J₀ i h|+|∑ j, C i j*(J j h-J₀ j h)| := abs_sub _ _
      _ ≤ |defect C J₀ i h|+∑ j, |C i j*(J j h-J₀ j h)| :=
        add_le_add le_rfl (Finset.abs_sum_le_sum_abs _ _)
      _ ≤ |defect C J₀ i h|+∑ j, |C i j| *e := by
        apply add_le_add le_rfl
        apply Finset.sum_le_sum
        intro j _
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hJ j h) (abs_nonneg _)
      _ = |defect C J₀ i h|+(∑ j, |C i j|)*e := by rw [Finset.sum_mul]
  calc
    (∑ h, |defect C J i h|) ≤ ∑ h, (|defect C J₀ i h|+(∑ j, |C i j|)*e) :=
      Finset.sum_le_sum (fun h _ => hp h)
    _ = (∑ h, |defect C J₀ i h|)+(Fintype.card H : ℝ)*((∑ j, |C i j|)*e) := by
      simp [Finset.sum_add_distrib]
    _ ≤ S+(Fintype.card H : ℝ)*e*N := by
      have hcard : (0:ℝ) ≤ Fintype.card H := by positivity
      have hm := mul_le_mul_of_nonneg_left (hC i) (mul_nonneg hcard he)
      nlinarith [hS i]

/-- A small center defect already proves the preconditioner nonsingular.
No large exact inverse packet is needed. -/
theorem matVec_injective_of_defect {C J : H → H → ℝ} {S : ℝ}
    (hS : 0 ≤ S) (hS1 : S < 1) (hdef : ∀ i, ∑ h, |defect C J i h| ≤ S) :
    Function.Injective (matVec C) := by
  have hker : ∀ v : H → ℝ, matVec C (matVec J v) = 0 → v = 0 := by
    intro v hv
    have hnorm : ‖v‖ ≤ S*‖v‖ := by
      apply (pi_norm_le_iff_of_nonneg (mul_nonneg hS (norm_nonneg _))).2
      intro i
      have he : (∑ h, defect C J i h*v h) = v i := by
        rw [defect_dot_identity, hv]
        simp
      rw [← he]
      exact (dot_bound (defect C J i) v).trans
        (mul_le_mul_of_nonneg_right (hdef i) (norm_nonneg _))
    have hz : ‖v‖ = 0 := by nlinarith [norm_nonneg v]
    exact norm_eq_zero.mp hz
  have hCJ : Function.Injective (Matrix.mulVec ((Matrix.of C * Matrix.of J))) := by
    intro x y hxy
    have he : matVec C (matVec J (x-y)) = 0 := by
      change (Matrix.of C).mulVec ((Matrix.of J).mulVec (x-y)) = 0
      rw [Matrix.mulVec_mulVec]
      rw [Matrix.mulVec_sub, hxy, sub_self]
    exact sub_eq_zero.mp (hker (x-y) he)
  have hu := (Matrix.mulVec_injective_iff_isUnit).mp hCJ
  have hd := (Matrix.isUnit_iff_isUnit_det ((Matrix.of C * Matrix.of J))).mp hu
  rw [Matrix.det_mul] at hd
  have hc : IsUnit (Matrix.of C).det := isUnit_iff_ne_zero.mpr
    ((mul_ne_zero_iff.mp (isUnit_iff_ne_zero.mp hd)).1)
  have huc := (Matrix.isUnit_iff_isUnit_det (Matrix.of C)).mpr hc
  exact Matrix.mulVec_injective_iff_isUnit.mpr huc

#print axioms defect_row_bound
#print axioms matVec_injective_of_defect
end
end BDRS.FiniteNewton
