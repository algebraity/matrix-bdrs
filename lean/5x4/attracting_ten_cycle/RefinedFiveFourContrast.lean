import RefinedFiveFourProbabilities

namespace BDRS.RefinedFiveFour
noncomputable section

/-- For a positive matrix the maximum of the cross-ratios lies between 2^234 and 2^235.
The lower bound is witnessed by rows five and four and columns three and two. -/
def CrossRatioBounds (M : Rows → Cols → ℝ) : Prop :=
  (∀ i k j l, M i j * M k l < (2 : ℝ)^235 * (M i l * M k j)) ∧
    (2 : ℝ)^234 * (M 4 1 * M 3 2) < M 4 2 * M 3 1

set_option maxHeartbeats 0 in
private theorem kernel_cross_upper : ∀ i k j l,
    kernelNum i j * kernelNum k l < 2^235 * (kernelNum i l * kernelNum k j) := by
  decide +kernel

private theorem kernel_cross_lower :
    2^234 * (kernelNum 4 1 * kernelNum 3 2) < kernelNum 4 2 * kernelNum 3 1 := by
  decide +kernel

theorem kernel_contrast : CrossRatioBounds K := by
  constructor
  · intro i k j l
    have hd : 0 < (kernelDen i : ℝ) * kernelDen k := by
      exact_mod_cast Nat.mul_pos (kernelDen_pos i) (kernelDen_pos k)
    simp only [K, div_mul_div_comm]
    rw [← mul_div_assoc]
    apply (div_lt_div_iff_of_pos_right hd).2
    exact_mod_cast kernel_cross_upper i k j l
  · have hd : 0 < (kernelDen 4 : ℝ) * kernelDen 3 := by
      exact_mod_cast Nat.mul_pos (kernelDen_pos 4) (kernelDen_pos 3)
    simp only [K, div_mul_div_comm]
    rw [← mul_div_assoc]
    apply (div_lt_div_iff_of_pos_right hd).2
    exact_mod_cast kernel_cross_lower

theorem kernel_column_scaling_contrast {q : Cols → ℝ} (hq : ∀ j, 0 < q j) :
    CrossRatioBounds (fun i j => K i j * q j) := by
  constructor
  · intro i k j l
    simpa only [mul_assoc, mul_left_comm, mul_comm] using
      mul_lt_mul_of_pos_right (kernel_contrast.1 i k j l) (mul_pos (hq j) (hq l))
  · simpa only [mul_assoc, mul_left_comm, mul_comm] using
      mul_lt_mul_of_pos_right kernel_contrast.2 (mul_pos (hq 1) (hq 2))

#print axioms kernel_contrast
#print axioms kernel_column_scaling_contrast
end
end BDRS.RefinedFiveFour
