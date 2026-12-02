import WeightedFiniteSums

namespace BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

/-- Weak two-point log concavity also permits the endpoint b=0. -/
lemma log_reciprocal_row_lower {b p : ℝ} (hb : 0 ≤ b) (hp : 0 < p) :
    Real.log (1 + b) - (1 / (1 + b)) * Real.log p ≤ Real.log (b + 1 / p) := by
  have hS : 0 < 1 + b := by linarith
  have hnum : 0 < 1 + b * p := by nlinarith [mul_nonneg hb hp.le]
  have hweights : 1 / (1 + b) + b / (1 + b) = 1 := by
    field_simp [ne_of_gt hS]
  have hconc := strictConcaveOn_log_Ioi.concaveOn.2
    (show (1 : ℝ) ∈ Set.Ioi 0 by norm_num)
    (show p ∈ Set.Ioi 0 from hp)
    (one_div_pos.2 hS).le (div_nonneg hb hS.le) hweights
  have havg : (1 / (1 + b)) * 1 + (b / (1 + b)) * p =
      (1 + b * p) / (1 + b) := by ring
  simp only [smul_eq_mul, Real.log_one, mul_zero, zero_add] at hconc
  rw [havg, Real.log_div (ne_of_gt hnum) (ne_of_gt hS)] at hconc
  have hrow : b + 1 / p = (1 + b * p) / p := by
    field_simp [ne_of_gt hp]
    ring
  rw [hrow, Real.log_div (ne_of_gt hnum) (ne_of_gt hp)]
  have hid : (b / (1 + b)) * Real.log p +
      (1 / (1 + b)) * Real.log p = Real.log p := by
    rw [← add_mul, add_comm (b / (1 + b)), hweights, one_mul]
  linarith

lemma mean_log_reciprocal_row_lower {c p : I → ℝ} {b : ℝ}
    (hc : ∀ i, 0 < c i) (hcs : ∑ i, c i = 1) (hb : 0 ≤ b)
    (hp : ∀ i, 0 < p i) (hps : mean c p = 1) :
    Real.log (1 + b) ≤ mean c (fun i => Real.log (b + 1 / p i)) := by
  have hlog : mean c (fun i => Real.log (p i)) ≤ 0 := by
    simpa only [hps, Real.log_one] using log_mean_le hc hcs hp
  have hm := mean_mono (fun i => (hc i).le) (fun i => log_reciprocal_row_lower hb (hp i))
  rw [mean_sub, mean_const hcs, mean_const_mul] at hm
  have hS : 0 < 1 + b := by linarith
  have hprod := mul_nonpos_of_nonneg_of_nonpos (one_div_pos.2 hS).le hlog
  linarith

/-- A lower bound on the actual delayed trace for arbitrary positive velocity ratios. -/
theorem storage_lower {c p R : I → ℝ} {b : ℝ}
    (hc : ∀ i, 0 < c i) (hcs : ∑ i, c i = 1) (hb : 0 ≤ b)
    (hp : ∀ i, 0 < p i) (hps : mean c p = 1) (hR : ∀ i, 0 < R i) :
    Real.log (1 + b) ≤
      Real.log (mean c (fun i => R i * (b + 1 / p i))) -
        mean c (fun i => Real.log (R i)) := by
  have hr (i : I) : 0 < b + 1 / p i :=
    add_pos_of_nonneg_of_pos hb (one_div_pos.2 (hp i))
  have hj := log_mean_le hc hcs (fun i => mul_pos (hR i) (hr i))
  have he : mean c (fun i => Real.log (R i * (b + 1 / p i))) =
      mean c (fun i => Real.log (R i)) + mean c (fun i => Real.log (b + 1 / p i)) := by
    calc
      _ = mean c (fun i => Real.log (R i) + Real.log (b + 1 / p i)) :=
        mean_congr (fun i => Real.log_mul (ne_of_gt (hR i)) (ne_of_gt (hr i)))
      _ = _ := mean_add _ _ _
  rw [he] at hj
  have hlower := mean_log_reciprocal_row_lower hc hcs hb hp hps
  linarith

#print axioms log_reciprocal_row_lower
#print axioms mean_log_reciprocal_row_lower
#print axioms storage_lower
end
end BDRS.WeightedDiagonalDominant
