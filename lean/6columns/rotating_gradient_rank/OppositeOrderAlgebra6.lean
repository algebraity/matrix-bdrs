import PrimitiveAlgebra6

namespace BDRS.PrimitiveSix
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
def contrasts (h : C → ℝ) : Fin 3 → ℝ := ![h 0-h 3,h 4-h 1,h 2-h 5]

lemma input_half (h : C → ℝ) : input (half h)=half (input h) := by
  funext j
  fin_cases j <;> rfl
lemma half_sum (h : C → ℝ) : (∑ j, half h j)=∑ j, h j := by
  norm_num [half,Fin.sum_univ_succ]
  ring
lemma contrasts_half (h : C → ℝ) (j : Fin 3) : contrasts (half h) j= -contrasts h j := by
  fin_cases j <;> norm_num [contrasts,half] <;> ring

lemma positive_fraction_mono {a b c d : ℝ} (hc : 0 ≤ c) (hb : 0 < b) (hd : 0 < d)
    (hac : a≤c) (hdb : d≤b) : a/b^2≤c/d^2 := by
  have hsq : d^2≤b^2 := by
    have hh := mul_nonneg (sub_nonneg.mpr hdb) (add_nonneg hd.le hb.le)
    nlinarith
  exact (div_le_div_of_nonneg_right hac (sq_nonneg b)).trans
    (div_le_div_of_nonneg_left hc (sq_pos_of_pos hd) hsq)

lemma pair_products_nonnegative {h : C → ℝ} (hh : ∀ j, 0 < h j)
    (hA : 0≤h 0-h 3) (hB : 0≤h 4-h 1) (hC : 0≤h 2-h 5) :
    0≤(h 0-h 3)*(input h 0-input h 3) ∧
    0≤(h 1-h 4)*(input h 1-input h 4) ∧
    0≤(h 2-h 5)*(input h 2-input h 5) := by
  have h03 : h 3≤h 0 := by linarith
  have h14 : h 1≤h 4 := by linarith
  have h52 : h 5≤h 2 := by linarith
  have hf0 := positive_fraction_mono (hh 2).le (hh 4) (hh 1) h52 h14
  have hf1 := positive_fraction_mono (hh 0).le (hh 2) (hh 5) h03 h52
  have hf2 := positive_fraction_mono (hh 4).le (hh 0) (hh 3) h14 h03
  refine ⟨?_,?_,?_⟩
  · change 0≤(h 0-h 3)*(h 2/(h 1)^2-h 5/(h 4)^2)
    exact mul_nonneg hA (sub_nonneg.mpr hf0)
  · change 0≤(h 1-h 4)*(h 3/(h 2)^2-h 0/(h 5)^2)
    exact mul_nonneg_of_nonpos_of_nonpos (by linarith) (sub_nonpos.mpr hf1)
  · change 0≤(h 2-h 5)*(h 4/(h 3)^2-h 1/(h 0)^2)
    exact mul_nonneg hC (sub_nonneg.mpr hf2)

/-- Common positive scalar gauges cannot distinguish a positive vector
from its opposite-coordinate permutation when the gradient values agree. -/
lemma halfturn_of_scaled_values_equal {h : C → ℝ} {lam mu : ℝ}
    (hh : ∀ j, 0 < h j) (hlam : 0 < lam) (hmu : 0 < mu)
    (hv : ∀ j, h j/lam=half h j/mu) : half h=h := by
  have he (j : C) : mu*h j=lam*half h j := by
    have hd := (div_eq_div_iff (ne_of_gt hlam) (ne_of_gt hmu)).mp (hv j)
    nlinarith
  have hsum : mu*(∑ j, h j)=lam*(∑ j, half h j) := by
    rw [Finset.mul_sum,Finset.mul_sum]
    exact Finset.sum_congr rfl (fun j _ => he j)
  rw [half_sum] at hsum
  have hmass : 0 < ∑ j, h j := Finset.sum_pos (fun j _ => hh j) Finset.univ_nonempty
  have hscale : mu=lam := mul_right_cancel₀ (ne_of_gt hmass) hsum
  funext j
  have hj := he j
  rw [hscale] at hj
  exact (mul_left_cancel₀ (ne_of_gt hlam) hj).symm

#print axioms pair_products_nonnegative
#print axioms halfturn_of_scaled_values_equal
end
end BDRS.PrimitiveSix
