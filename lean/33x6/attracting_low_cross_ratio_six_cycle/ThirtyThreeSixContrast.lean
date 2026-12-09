import ThirtyThreeSixProbabilities

namespace BDRS.ThirtyThreeSix
noncomputable section
set_option maxRecDepth 100000
set_option exponentiation.threshold 2000

/-- For a positive matrix the maximum of the cross-ratios lies between 2^47 and 2^48.
The lower bound is witnessed by rows twenty and fifteen and columns two and five. -/
def CrossRatioBounds (M : Rows → Cols → ℝ) : Prop :=
  (∀ i k j l, M i j * M k l < (2 : ℝ)^48 * (M i l * M k j)) ∧
    (2 : ℝ)^47 * (M 19 4 * M 14 1) < M 19 1 * M 14 4

/-! For each ordered column pair `(j, l)`, the rows `maxRow j l` and `minRow j l` attain the
largest and the smallest ratio `K i j / K i l`. Every cross-ratio is therefore at most the
cross-ratio of these two rows, and there are only `6 × 6` of those. -/

set_option maxHeartbeats 0 in
private theorem kernel_ratio_max : ∀ i j l,
    kernelNum i j * kernelNum (maxRow j l) l ≤ kernelNum (maxRow j l) j * kernelNum i l := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem kernel_ratio_min : ∀ k j l,
    kernelNum (minRow j l) j * kernelNum k l ≤ kernelNum k j * kernelNum (minRow j l) l := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem kernel_extreme_upper : ∀ j l,
    kernelNum (maxRow j l) j * kernelNum (minRow j l) l <
      2^48 * (kernelNum (maxRow j l) l * kernelNum (minRow j l) j) := by
  decide +kernel

private theorem kernel_cross_lower :
    2^47 * (kernelNum 19 4 * kernelNum 14 1) < kernelNum 19 1 * kernelNum 14 4 := by
  decide +kernel

private lemma cross_combine {x y p q a b c d R : ℕ} (hb : 0 < b) (hc : 0 < c)
    (hpq : 0 < p * q) (h1 : x * b ≤ a * p) (h2 : c * y ≤ q * d) (h3 : a * d < R * (b * c)) :
    x * y < R * (p * q) := by
  have hbc : 0 < b * c := Nat.mul_pos hb hc
  have hle : x * y * (b * c) ≤ (p * q) * (a * d) := by
    calc
      x * y * (b * c) = (x * b) * (c * y) := by ring
      _ ≤ (a * p) * (q * d) := Nat.mul_le_mul h1 h2
      _ = (p * q) * (a * d) := by ring
  have hlt : (p * q) * (a * d) < (p * q) * (R * (b * c)) := Nat.mul_lt_mul_of_pos_left h3 hpq
  apply Nat.lt_of_mul_lt_mul_right (a := b * c)
  calc
    x * y * (b * c) < (p * q) * (R * (b * c)) := hle.trans_lt hlt
    _ = R * (p * q) * (b * c) := by ring

private theorem kernel_cross_upper (i k : Rows) (j l : Cols) :
    kernelNum i j * kernelNum k l < 2^48 * (kernelNum i l * kernelNum k j) :=
  cross_combine (kernelNum_pos _ _) (kernelNum_pos _ _)
    (Nat.mul_pos (kernelNum_pos _ _) (kernelNum_pos _ _))
    (kernel_ratio_max i j l) (kernel_ratio_min k j l) (kernel_extreme_upper j l)

theorem kernel_contrast : CrossRatioBounds K := by
  constructor
  · intro i k j l
    have hd : 0 < (kernelDen i : ℝ) * kernelDen k := by
      exact_mod_cast Nat.mul_pos (kernelDen_pos i) (kernelDen_pos k)
    simp only [K, div_mul_div_comm]
    rw [← mul_div_assoc]
    apply (div_lt_div_iff_of_pos_right hd).2
    exact_mod_cast kernel_cross_upper i k j l
  · have hd : 0 < (kernelDen 19 : ℝ) * kernelDen 14 := by
      exact_mod_cast Nat.mul_pos (kernelDen_pos 19) (kernelDen_pos 14)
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
      mul_lt_mul_of_pos_right kernel_contrast.2 (mul_pos (hq 1) (hq 4))

#print axioms kernel_contrast
#print axioms kernel_column_scaling_contrast
end
end BDRS.ThirtyThreeSix
