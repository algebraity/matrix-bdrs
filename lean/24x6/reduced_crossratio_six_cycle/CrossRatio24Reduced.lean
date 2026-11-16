import Counterexample24Reduced

namespace BDRS.Cycle.Witness24Reduced
open Filter
open scoped Topology BigOperators
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def ratioLower : C6 → C6 → ℝ := ![![1, (1/524288), (1/4294967296), (1/4294967296), (1/4294967296), (1/8589934592)], ![(1/8589934592), 1, (1/524288), (1/4294967296), (1/4294967296), (1/4294967296)], ![(1/4294967296), (1/8589934592), 1, (1/524288), (1/4294967296), (1/4294967296)], ![(1/4294967296), (1/4294967296), (1/8589934592), 1, (1/524288), (1/4294967296)], ![(1/4294967296), (1/4294967296), (1/4294967296), (1/8589934592), 1, (1/524288)], ![(1/524288), (1/4294967296), (1/4294967296), (1/4294967296), (1/8589934592), 1]]
def ratioUpper : C6 → C6 → ℝ := ![![1, 8589934592, 4294967296, 4294967296, 4294967296, 524288], ![524288, 1, 8589934592, 4294967296, 4294967296, 4294967296], ![4294967296, 524288, 1, 8589934592, 4294967296, 4294967296], ![4294967296, 4294967296, 524288, 1, 8589934592, 4294967296], ![4294967296, 4294967296, 4294967296, 524288, 1, 8589934592], ![8589934592, 4294967296, 4294967296, 4294967296, 524288, 1]]
lemma ratioLower_pos (j h : C6) : 0 < ratioLower j h := by
  fin_cases j <;> fin_cases h <;> norm_num [ratioLower]
lemma ratioUpper_pos (j h : C6) : 0 < ratioUpper j h := by
  fin_cases j <;> fin_cases h <;> norm_num [ratioUpper]
lemma ratio_enclosures (i : Rows) (j h : C6) :
    ratioLower j h ≤ K i j/K i h ∧ K i j/K i h ≤ ratioUpper j h := by
  fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [ratioLower,ratioUpper,K,exponent]
lemma enclosure_width (j h : C6) : ratioUpper j h/ratioLower j h ≤ (2:ℝ)^64 := by
  fin_cases j <;> fin_cases h <;> norm_num [ratioUpper,ratioLower]
lemma K_crossratio_bound (i l : Rows) (j h : C6) :
    K i j*K l h/(K i h*K l j) ≤ (2:ℝ)^64 := by
  have ha := (ratio_enclosures i j h).2
  have hb := (ratio_enclosures l j h).1
  have ha' := mul_le_mul_of_nonneg_left ha (ratioLower_pos j h).le
  have hb' := mul_le_mul_of_nonneg_left hb (ratioUpper_pos j h).le
  have hquot : (K i j/K i h)/(K l j/K l h) ≤ ratioUpper j h/ratioLower j h :=
    (div_le_div_iff₀ (div_pos (K_pos l j) (K_pos l h)) (ratioLower_pos j h)).2 (by nlinarith)
  have heq : K i j*K l h/(K i h*K l j) = (K i j/K i h)/(K l j/K l h) := by
    field_simp [ne_of_gt (K_pos i h),ne_of_gt (K_pos l j),ne_of_gt (K_pos l h)]
  rw [heq]
  exact hquot.trans (enclosure_width j h)
lemma actual_crossratio (i l : Rows) (j h : C6) :
    M i j*M l h/(M i h*M l j) = K i j*K l h/(K i h*K l j) := by
  unfold M
  field_simp [ne_of_gt (K_pos i h),ne_of_gt (K_pos l j),ne_of_gt (Q_pos 1 j),ne_of_gt (Q_pos 1 h)]
  <;> ring
lemma all_crossratios_le (i l : Rows) (j h : C6) :
    M i j*M l h/(M i h*M l j) ≤ (2:ℝ)^64 := by
  rw [actual_crossratio]
  exact K_crossratio_bound i l j h
lemma crossratio_attained : M 16 3*M 14 1/(M 16 1*M 14 3) = (2:ℝ)^64 := by
  rw [actual_crossratio]
  norm_num [K,exponent]

theorem counterexample_with_crossratio_bound :
    (∀ i j, 0 < M i j) ∧ (∀ i, 0 < r i) ∧ (∀ j, 0 < c j) ∧
    (∀ j, 0 < initialV j) ∧ (∑ i, r i = 1) ∧ (∑ j, c j = 1) ∧
    (∀ i l j h, M i j*M l h/(M i h*M l j) ≤ (2:ℝ)^64) ∧
    (∃ i l j h, M i j*M l h/(M i h*M l j) = (2:ℝ)^64) ∧
    ¬ ∃ L : Rows → C6 → ℝ,
      Tendsto (fun n => ((bdrsStep r c)^[n] (M,initialV)).1) atTop (𝓝 L) := by
  exact ⟨positive_matrix_counterexample.1,r_pos,c_pos,
    fun j => div_pos (Q_pos 1 j) (Q_pos 0 j),row_mass,column_mass,
    all_crossratios_le,⟨16,14,3,1,crossratio_attained⟩,original_matrix_not_convergent⟩
#print axioms counterexample_with_crossratio_bound
end
end BDRS.Cycle.Witness24Reduced
