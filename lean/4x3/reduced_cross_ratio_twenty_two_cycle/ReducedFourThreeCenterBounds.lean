import ReducedFourThreeRounding
import ReducedFourThreeDefect
import ReducedFourThreeSelectorCheck
import ShootingCenterApprox
import FiniteNewtonBounds

namespace BDRS.ReducedFourThree
open BDRS.Shooting
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000

lemma C_norm (o : Controls) : (∑ h, |Cmat o h|) ≤ 5000 := by
  have hh : (∑ h, |(Cnum o h : ℝ)|) ≤ 5000*(L96 : ℝ) := by exact_mod_cast C_integer_bound o
  unfold Cmat
  simp_rw [abs_div, abs_of_pos L96_pos]
  rw [← Finset.sum_div]
  exact (div_le_iff₀ L96_pos).2 hh

lemma E_actual (o h : Controls) : BDRS.FiniteNewton.defect Cmat Jhat o h = Ehat o h := by
  have hi : (Enum o h : ℝ) = (if o=h then (L96 : ℝ)^3 else 0)-
      ∑ j, (Cnum o j : ℝ)*(Jnum j h : ℝ) := by exact_mod_cast Enum_identity o h
  have hm : (∑ j, Cmat o j*Jhat j h) =
      (∑ j, (Cnum o j : ℝ)*(Jnum j h : ℝ))/(L96 : ℝ)^3 := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    unfold Cmat Jhat
    field_simp [ne_of_gt L96_pos]
  unfold BDRS.FiniteNewton.defect Ehat
  rw [hm, hi]
  by_cases he : o=h <;> simp only [he, ite_true, ite_false]
  · field_simp [ne_of_gt L96_pos]
  · ring

lemma E_norm (o : Controls) : (∑ h, |BDRS.FiniteNewton.defect Cmat Jhat o h|) ≤ 1/1000000 := by
  have hh : (1000000:ℝ)*(∑ h, |(Enum o h : ℝ)|) ≤ (L96 : ℝ)^3 := by
    exact_mod_cast E_integer_bound o
  simp_rw [E_actual, Ehat, abs_div, abs_of_pos (pow_pos L96_pos 3)]
  rw [← Finset.sum_div]
  apply (div_le_iff₀ (pow_pos L96_pos 3)).2
  nlinarith

lemma Jhat_center (o h : Controls) :
    equationCenter (Phat (phase o)) (What (phase o) 2)
      (What (phase o) ⟨(column o).val, by omega⟩)
      (cur (phase o)) (prev (phase o)) (next o) 1 h = Jhat o h := by
  have hh := equationCenter_integer (fun i j => (p96 (phase o) i j : ℤ))
    (fun i => (w96 (phase o) i 2 : ℤ))
    (fun i => (w96 (phase o) i ⟨(column o).val, by omega⟩ : ℤ))
    (cur (phase o)) (prev (phase o)) (next o) (L96 : ℤ) h
    (by exact_mod_cast ne_of_gt L96_pos)
  rw [← Jnum_selector_identity] at hh
  change equationCenter (fun i j => (p96 (phase o) i j : ℝ)/(L96 : ℝ))
    (fun i => (w96 (phase o) i 2 : ℝ)/(L96 : ℝ))
    (fun i => (w96 (phase o) i ⟨(column o).val, by omega⟩ : ℝ)/(L96 : ℝ))
    (cur (phase o)) (prev (phase o)) (next o) 1 h = (Jnum o h : ℝ)/(L96 : ℝ)^2
  simpa only [Int.cast_natCast] using hh

lemma actual_center_error (o h : Controls) : |model.centerJacobian o h-Jhat o h| ≤ 1/1000000000000 := by
  have hh := equationCenter_approx (delta := 1/(decimal : ℝ)) eps_nonneg
    (fun i j => (P_pos (phase o) i j).le) (P_sum (phase o))
    (fun i => (W_pos (phase o) 2 i).le) (W_sum (phase o) 2)
    (fun i => (W_pos (phase o) ⟨(column o).val, by omega⟩ i).le)
      (W_sum (phase o) ⟨(column o).val, by omega⟩)
    (P_rounding (phase o)) (W_rounding (phase o) 2)
    (W_rounding (phase o) ⟨(column o).val, by omega⟩)
    (What_bounds (phase o) 2) (What_bounds (phase o) ⟨(column o).val, by omega⟩)
    (A_rounding (phase o) (column o)) (cur (phase o)) (prev (phase o)) (next o) h
  rw [Jhat_center] at hh
  exact hh.trans (by norm_num [decimal, eps, Fintype.card_fin])

#print axioms E_norm
#print axioms actual_center_error
end
end BDRS.ReducedFourThree
