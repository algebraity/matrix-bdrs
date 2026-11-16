import HybridConvergence

namespace BDRS.HybridOverlap.Example3
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ColumnOverlap BDRS.SharpStochastic Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0

def K : Fin 3 → Fin 3 → ℝ := ![![1,1,1],![5,1,1],![1,5,1]]
def r : Fin 3 → ℝ := fun _ => 1/3
def c : Fin 3 → ℝ := ![1/62,1/62,60/62]
def spread : Fin 3 → Fin 3 → ℝ := ![![1,5,5],![5,1,25],![5,25,1]]
def lower : Fin 3 → Fin 3 → ℝ := ![![1,1/5,1],![1/5,1,1],![1/5,1/5,1]]
def upper : Fin 3 → Fin 3 → ℝ := ![![1,5,5],![5,1,5],![1,1,1]]

lemma K_det : Matrix.det (Matrix.of K) = 16 := by
  have hof (i j : Fin 3) : (Matrix.of K) i j = K i j := rfl
  rw [Matrix.det_fin_three]
  simp only [hof]
  norm_num [K]

lemma K_pos : ∀ i j, 0 < K i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [K]
lemma r_pos : ∀ i, 0 < r i := by intro i; norm_num [r]
lemma c_pos : ∀ j, 0 < c j := by intro j; fin_cases j <;> norm_num [c]
lemma mass_equal : (∑ i, r i) = ∑ j, c j := by norm_num [r,c,Fin.sum_univ_succ]
lemma spread_pos : ∀ l i, 0 < spread l i := by
  intro l i
  fin_cases l <;> fin_cases i <;> norm_num [spread]
lemma row_cross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h := by
  intro l i j h
  fin_cases l <;> fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,spread]
lemma lower_pos : ∀ j h, 0 < lower j h := by
  intro j h
  fin_cases j <;> fin_cases h <;> norm_num [lower]
lemma upper_pos : ∀ j h, 0 < upper j h := by
  intro j h
  fin_cases j <;> fin_cases h <;> norm_num [upper]
lemma K_lower : ∀ i j h, lower j h*K i h ≤ K i j := by
  intro i j h
  fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,lower]
lemma K_upper : ∀ i j h, K i j ≤ upper j h*K i h := by
  intro i j h
  fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,upper]
lemma global_cross : ∀ i l j h, K i j*K l h ≤ (5:ℝ)^2*K l j*K i h := by
  intro i l j h
  fin_cases i <;> fin_cases l <;> fin_cases j <;> fin_cases h <;> norm_num [K]

lemma row_overlap : (∑ i, overlapWeight r spread i) = (53:ℝ)/341 := by
  norm_num [overlapWeight,r,spread,Fin.sum_univ_succ]
lemma column_overlap : (∑ j, columnWeight c lower upper j) = (6389:ℝ)/11693 := by
  norm_num [columnWeight,c,lower,upper,Fin.sum_univ_succ]

lemma hybrid_rate : hybridRate r c spread lower upper 5 = (3536:ℝ)/11693 := by
  unfold hybridRate factorRate
  rw [row_overlap,column_overlap]
  norm_num [sharpRate]

/-- This exact full-rank example passes the mixed-factor test while both old product tests fail. -/
theorem strict_improvement :
    hybridRate r c spread lower upper 5 < 1/3 ∧
    1/3 < combinedRate r c spread lower upper ∧ 1/3 < (sharpRate 5)^2 := by
  rw [hybrid_rate]
  unfold combinedRate
  rw [row_overlap,column_overlap]
  norm_num [sharpRate]

/-- Every positive initialization of this fixed physical matrix converges to its balanced scaling. -/
theorem every_original_start_converges {v : Fin 3 → ℝ} (hv : ∀ j, 0 < v j) :
    ∃ a : Fin 3 → ℝ, ∃ b : Fin 3 → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i, ∑ j, a i*K i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K i j*b j = c j) := by
  exact hybrid_overlap_bdrs_converges (g := 5) 0 K_pos r_pos c_pos mass_equal hv
    spread_pos row_cross lower_pos upper_pos K_lower K_upper (by norm_num) global_cross
    strict_improvement.1

#print axioms strict_improvement
#print axioms every_original_start_converges
end
end BDRS.HybridOverlap.Example3
