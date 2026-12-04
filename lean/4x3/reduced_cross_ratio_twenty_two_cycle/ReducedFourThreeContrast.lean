import ReducedFourThreeProbabilities

namespace BDRS.ReducedFourThree
noncomputable section
set_option maxRecDepth 100000
set_option exponentiation.threshold 2000

/-- For a positive matrix the maximum of the cross-ratios lies between 2^157 and 2^158.
The lower bound is witnessed by rows two and four and columns three and one. -/
def CrossRatioBounds (M : Rows → Cols → ℝ) : Prop :=
  (∀ i k j l, M i j * M k l < (2 : ℝ)^158 * (M i l * M k j)) ∧
    (2 : ℝ)^157 * (M 1 0 * M 3 2) < M 1 2 * M 3 0

set_option maxHeartbeats 0 in
private theorem kernel_cross_upper : ∀ i k j l,
    kernelNum i j * kernelNum k l < 2^158 * (kernelNum i l * kernelNum k j) := by
  decide +kernel

private theorem kernel_cross_lower :
    2^157 * (kernelNum 1 0 * kernelNum 3 2) < kernelNum 1 2 * kernelNum 3 0 := by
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
  · have hd : 0 < (kernelDen 1 : ℝ) * kernelDen 3 := by
      exact_mod_cast Nat.mul_pos (kernelDen_pos 1) (kernelDen_pos 3)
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
      mul_lt_mul_of_pos_right kernel_contrast.2 (mul_pos (hq 0) (hq 2))

#print axioms kernel_contrast
#print axioms kernel_column_scaling_contrast
end
end BDRS.ReducedFourThree
