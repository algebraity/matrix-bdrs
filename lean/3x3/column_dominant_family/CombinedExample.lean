import CombinedConvergence

namespace BDRS.CombinedExample
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ColumnOverlap
open Filter
open scoped Topology BigOperators
noncomputable section
abbrev C3 := Fin 3

def K : C3 → C3 → ℝ := ![![1,1,1],![5,1,1],![1,5,1]]
def r (_ : C3) : ℝ := 1/3
def c : C3 → ℝ := ![1/100,1/100,98/100]
def spread : C3 → C3 → ℝ := ![![1,5,5],![5,1,25],![5,25,1]]
def lower : C3 → C3 → ℝ := ![![1,1/5,1],![1/5,1,1],![1/5,1/5,1]]
def upper : C3 → C3 → ℝ := ![![1,5,5],![5,1,5],![1,1,1]]

lemma K_pos (i j : C3) : 0 < K i j := by fin_cases i <;> fin_cases j <;> norm_num [K]
lemma r_pos (i : C3) : 0 < r i := by norm_num [r]
lemma c_pos (j : C3) : 0 < c j := by fin_cases j <;> norm_num [c]
lemma mass : (∑ i, r i) = ∑ j, c j := by norm_num [r,c,Fin.sum_univ_succ]
lemma spread_pos (i l : C3) : 0 < spread i l := by fin_cases i <;> fin_cases l <;> norm_num [spread]
lemma cross_bound (l i j h : C3) : K l j*K i h ≤ spread l i*K i j*K l h := by
  fin_cases l <;> fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,spread]
lemma lower_pos (j h : C3) : 0 < lower j h := by fin_cases j <;> fin_cases h <;> norm_num [lower]
lemma upper_pos (j h : C3) : 0 < upper j h := by fin_cases j <;> fin_cases h <;> norm_num [upper]
lemma lower_bound (i j h : C3) : lower j h*K i h ≤ K i j := by
  fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,lower]
lemma upper_bound (i j h : C3) : K i j ≤ upper j h*K i h := by
  fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,upper]
lemma row_overlap : (∑ i, overlapWeight r spread i) = 53/341 := by
  norm_num [overlapWeight,r,spread,Fin.sum_univ_succ]
lemma column_overlap : (∑ h, columnWeight c lower upper h) = 18859/28453 := by
  norm_num [columnWeight,c,lower,upper,Fin.sum_univ_succ]
lemma rate_value : combinedRate r c spread lower upper = 2763072/9702473 := by
  unfold combinedRate
  rw [row_overlap,column_overlap]
  norm_num
lemma rate_less_third : combinedRate r c spread lower upper < 1/3 := by rw [rate_value]; norm_num
lemma neither_individual_test : (∑ i, overlapWeight r spread i) < (2/3:ℝ) ∧
    (∑ h, columnWeight c lower upper h) < (2/3:ℝ) := by
  rw [row_overlap,column_overlap]
  norm_num

theorem combined_example_converges (v : C3 → ℝ) (hv : ∀ j, 0 < v j) :
    ∃ a b : C3 → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i, ∑ j, a i*K i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K i j*b j = c j) := by
  exact combined_overlap_bdrs_converges 2 K_pos r_pos c_pos mass hv spread_pos cross_bound
    lower_pos upper_pos lower_bound upper_bound rate_less_third

#print axioms combined_example_converges
end
end BDRS.CombinedExample
