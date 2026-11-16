import ModelBounds
import Mathlib.Analysis.Normed.Group.Constructions

namespace BDRS.RationalRoot
open scoped BigOperators
noncomputable section
abbrev Six := Fin 6
def matVec (C : Six → Six → ℝ) (x : Six → ℝ) (i : Six) : ℝ := ∑ j, C i j*x j
def defect (C J : Six → Six → ℝ) (i h : Six) : ℝ :=
  (if i=h then 1 else 0)-∑ j, C i j*J j h

lemma dot_bound (a v : Six → ℝ) : |∑ j, a j*v j|≤(∑ j, |a j|)*‖v‖ := by
  calc
    |∑ j, a j*v j|≤∑ j, |a j*v j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, |a j| *‖v‖ := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (by simpa only [Real.norm_eq_abs] using norm_le_pi_norm v j) (abs_nonneg _)
    _ = (∑ j, |a j|)*‖v‖ := by rw [Finset.sum_mul]

lemma matVec_norm_bound {C : Six → Six → ℝ} {N : ℝ}
    (hN : 0≤N) (hC : ∀ i, ∑ j, |C i j|≤N) (x : Six → ℝ) : ‖matVec C x‖≤N*‖x‖ := by
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg hN (norm_nonneg _))).2
  intro i
  exact (dot_bound (C i) x).trans (mul_le_mul_of_nonneg_right (hC i) (norm_nonneg _))

lemma defect_dot_identity (C J : Six → Six → ℝ) (v : Six → ℝ) (i : Six) :
    (∑ h, defect C J i h*v h)=v i-∑ j, C i j*(∑ h, J j h*v h) := by
  unfold defect
  simp_rw [sub_mul,Finset.sum_mul]
  rw [Finset.sum_sub_distrib]
  simp only [ite_mul,one_mul,zero_mul]
  have hi : (∑ h, if i=h then v h else 0)=v i := by simp [eq_comm]
  rw [hi]
  congr 1
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro h _
  ring

lemma defect_difference (C J J₀ : Six → Six → ℝ) (i h : Six) :
    defect C J i h=defect C J₀ i h-∑ j, C i j*(J j h-J₀ j h) := by
  unfold defect
  simp_rw [mul_sub,Finset.sum_sub_distrib]
  ring

/-- The infinity norm of a preconditioned Jacobian follows from finite row sums. -/
theorem defect_row_bound {C J J₀ : Six → Six → ℝ} {N S e : ℝ}
    (hN : 0≤N) (he : 0≤e)
    (hC : ∀ i, ∑ j, |C i j|≤N) (hS : ∀ i, ∑ h, |defect C J₀ i h|≤S)
    (hJ : ∀ j h, |J j h-J₀ j h|≤e) (i : Six) :
    (∑ h, |defect C J i h|)≤S+6*e*N := by
  have hp : ∀ h, |defect C J i h|≤|defect C J₀ i h|+(∑ j, |C i j|)*e := by
    intro h
    rw [defect_difference C J J₀]
    calc
      |defect C J₀ i h-∑ j, C i j*(J j h-J₀ j h)|≤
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
    (∑ h, |defect C J i h|)≤∑ h, (|defect C J₀ i h|+(∑ j, |C i j|)*e) :=
      Finset.sum_le_sum (fun h _ => hp h)
    _ = (∑ h, |defect C J₀ i h|)+6*((∑ j, |C i j|)*e) := by simp [Finset.sum_add_distrib]
    _ ≤ S+6*e*N := by nlinarith [hC i,hS i]

lemma inverse_matVec_injective {C D : Six → Six → ℝ}
    (hDC : ∀ i h, (∑ j, D i j*C j h)=(if i=h then 1 else 0)) :
    Function.Injective (matVec C) := by
  have hleft : ∀ x, matVec D (matVec C x)=x := by
    intro x
    ext i
    unfold matVec
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    have hh : ∀ h, (∑ j, D i j*(C j h*x h))=(∑ j, D i j*C j h)*x h := by
      intro h
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j _
      ring
    simp_rw [hh,hDC]
    simp
  exact Function.LeftInverse.injective hleft

#print axioms defect_row_bound
end
end BDRS.RationalRoot
