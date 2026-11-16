import CombinedConvergence
import DominantRowFamily

namespace BDRS.ColumnDominantFamily
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ColumnOverlap
open Filter
open scoped Topology BigOperators
noncomputable section
abbrev C3 := Fin 3
abbrev K (L : ℝ) := BDRS.DominantRowFamily.M L
abbrev spread (L : ℝ) := BDRS.DominantRowFamily.spread L

def c (L : ℝ) : C3 → ℝ := ![1/L^4,1/L^4,(L^4-2)/L^4]
def lower (L : ℝ) : C3 → C3 → ℝ := ![![1,1/L,1],![1/L,1,1],![1/L,1/L,1]]
def upper (L : ℝ) : C3 → C3 → ℝ := ![![1,L,L],![L,1,L],![1,1,1]]

lemma K_pos {L : ℝ} (hL : 3 ≤ L) : ∀ i j, 0 < K L i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [K,BDRS.DominantRowFamily.M] <;> linarith
lemma c_pos {L : ℝ} (hL : 3 ≤ L) : ∀ j, 0 < c L j := by
  have hLp : 0 < L := by linarith
  have hsq : 9 ≤ L^2 := by nlinarith
  have hn : 0 < L^4-2 := by nlinarith [sq_nonneg (L^2-9)]
  have hd : 0 < L^4 := pow_pos hLp 4
  intro j
  fin_cases j <;> norm_num [c] <;> positivity
lemma c_sum {L : ℝ} (hL : 3 ≤ L) : ∑ j, c L j = 1 := by
  have hn : L ≠ 0 := by linarith
  norm_num [c,Fin.sum_univ_succ]
  field_simp [hn]
  <;> ring
lemma spread_pos {L : ℝ} (hL : 3 ≤ L) : ∀ i l, 0 < spread L i l := by
  have hp : 0 < L := by linarith
  intro i l
  fin_cases i <;> fin_cases l <;> norm_num [spread,BDRS.DominantRowFamily.spread] <;> positivity
lemma cross_bound {L : ℝ} (hL : 3 ≤ L) :
    ∀ l i j h, K L l j*K L i h ≤ spread L l i*K L i j*K L l h := by
  have hp : 0 < L := by linarith
  have h1 : 1 ≤ L := by linarith
  have h2 : L ≤ L^2 := by nlinarith
  have h3 : L^2 ≤ L^3 := by nlinarith [mul_le_mul_of_nonneg_left h2 hp.le]
  have h4 : L^3 ≤ L^4 := by nlinarith [mul_le_mul_of_nonneg_left h3 hp.le]
  intro l i j h
  fin_cases l <;> fin_cases i <;> fin_cases j <;> fin_cases h <;>
    norm_num [K,spread,BDRS.DominantRowFamily.M,BDRS.DominantRowFamily.spread,abs_of_pos hp] <;> nlinarith
lemma lower_pos {L : ℝ} (hL : 3 ≤ L) : ∀ j h, 0 < lower L j h := by
  have hp : 0 < L := by linarith
  intro j h
  fin_cases j <;> fin_cases h <;> norm_num [lower] <;> positivity
lemma upper_pos {L : ℝ} (hL : 3 ≤ L) : ∀ j h, 0 < upper L j h := by
  have hp : 0 < L := by linarith
  intro j h
  fin_cases j <;> fin_cases h <;> norm_num [upper] <;> positivity
lemma lower_bound {L : ℝ} (hL : 3 ≤ L) : ∀ i j h, lower L j h*K L i h ≤ K L i j := by
  have hp : 0 < L := by linarith
  have hn : L ≠ 0 := ne_of_gt hp
  have hinv : L⁻¹ ≤ 1 := (inv_le_one₀ hp).2 (by linarith)
  intro i j h
  fin_cases i <;> fin_cases j <;> fin_cases h <;>
    norm_num [K,BDRS.DominantRowFamily.M,lower,one_div,inv_mul_cancel₀ hn,mul_inv_cancel₀ hn,
      inv_le_one₀ hp] <;> nlinarith
lemma upper_bound {L : ℝ} (hL : 3 ≤ L) : ∀ i j h, K L i j ≤ upper L j h*K L i h := by
  have hp : 0 < L := by linarith
  have h2 : L ≤ L^2 := by nlinarith
  intro i j h
  fin_cases i <;> fin_cases j <;> fin_cases h <;>
    norm_num [K,BDRS.DominantRowFamily.M,upper] <;> nlinarith
lemma third_weight {L : ℝ} (hL : 3 ≤ L) :
    columnWeight (c L) (lower L) (upper L) 2 = (L^4-2)/(L^4+2*L^2-2) := by
  have hn : L ≠ 0 := by linarith
  have hsq : 9 ≤ L^2 := by nlinarith
  have hd : L^4+2*L^2-2 ≠ 0 := by nlinarith [sq_nonneg (L^2-9)]
  norm_num [columnWeight,c,lower,upper,Fin.sum_univ_succ]
  field_simp [hn,hd]
  <;> ring
lemma column_overlap_above_two_thirds {L : ℝ} (hL : 3 ≤ L) :
    (2/3:ℝ) < ∑ h, columnWeight (c L) (lower L) (upper L) h := by
  have hsq : 9 ≤ L^2 := by nlinarith
  have hd : 0 < L^4+2*L^2-2 := by nlinarith [sq_nonneg (L^2-9)]
  have hthird : (2/3:ℝ) < columnWeight (c L) (lower L) (upper L) 2 := by
    rw [third_weight hL]
    apply (lt_div_iff₀ hd).2
    have hh : 0 ≤ (L^2-9)*(L^2+5) := mul_nonneg (by linarith) (by nlinarith)
    nlinarith
  exact hthird.trans_le (Finset.single_le_sum
    (fun h _ => (columnWeight_pos (c_pos hL) (lower_pos hL) (upper_pos hL) h).le) (Finset.mem_univ 2))
lemma rate_less_third {L : ℝ} (hL : 3 ≤ L) {r : C3 → ℝ} (hr : ∀ i, 0 < r i) :
    combinedRate r (c L) (spread L) (lower L) (upper L) < 1/3 := by
  have hrnonneg : 0 ≤ ∑ i, overlapWeight r (spread L) i := by
    apply Finset.sum_nonneg
    intro i _
    apply (div_pos (hr i) _).le
    exact Finset.sum_pos (fun l _ => mul_pos (hr l) (spread_pos hL l i)) Finset.univ_nonempty
  have hccomp : 0 ≤ 1-∑ h, columnWeight (c L) (lower L) (upper L) h := sub_nonneg.2
    (columnWeight_sum_le_one (c_pos hL) (lower_pos hL) (lower_le_upper (K_pos hL) (lower_bound hL) (upper_bound hL)))
  have htheta := column_overlap_above_two_thirds hL
  unfold combinedRate
  nlinarith

/-- Every positive row marginal is allowed in this full-rank, unbounded-crossratio column-dominant family. -/
theorem family_converges {L : ℝ} (hL : 3 ≤ L) (r v : C3 → ℝ)
    (hr : ∀ i, 0 < r i) (hrmass : ∑ i, r i = 1) (hv : ∀ j, 0 < v j) :
    ∃ a b : C3 → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r (c L))^[n] (K L,v)).1)
        atTop (𝓝 (fun i j => a i*K L i j*b j)) ∧
      (∀ i, ∑ j, a i*K L i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K L i j*b j = c L j) := by
  exact combined_overlap_bdrs_converges 2 (K_pos hL) hr (c_pos hL)
    (hrmass.trans (c_sum hL).symm) hv (spread_pos hL) (cross_bound hL)
    (lower_pos hL) (upper_pos hL) (lower_bound hL) (upper_bound hL) (rate_less_third hL hr)

lemma determinant_nonzero {L : ℝ} (hL : 3 ≤ L) : Matrix.det (K L) ≠ 0 := by
  rw [BDRS.DominantRowFamily.determinant]
  exact pow_ne_zero 2 (by linarith)
lemma crossratio_witness (L : ℝ) : K L 1 0*K L 2 1/(K L 1 1*K L 2 0) = L^2 := by
  norm_num [K,BDRS.DominantRowFamily.M]
  ring

#print axioms family_converges
end
end BDRS.ColumnDominantFamily
