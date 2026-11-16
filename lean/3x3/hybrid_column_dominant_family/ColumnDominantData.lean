import HybridConvergence

namespace BDRS.HybridOverlap.ColumnDominant
open BDRS.Cycle BDRS.ColumnOverlap BDRS.PosteriorOverlap BDRS.SharpStochastic
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def K (L : ℝ) : Fin 3 → Fin 3 → ℝ := ![![1,1,1],![L,1,1],![1,L,1]]
def c (T : ℝ) : Fin 3 → ℝ := ![1/(T+2),1/(T+2),T/(T+2)]
def spread (L : ℝ) : Fin 3 → Fin 3 → ℝ := fun _ _ => L^2
def lower (L : ℝ) : Fin 3 → Fin 3 → ℝ := ![![1,1/L,1],![1/L,1,1],![1/L,1/L,1]]
def upper (L : ℝ) : Fin 3 → Fin 3 → ℝ := ![![1,L,L],![L,1,L],![1,1,1]]
def threshold (L : ℝ) : ℝ := 4*L^2*(L-2)/(L+1)

lemma K_bounds {L : ℝ} (hL : 4 ≤ L) (i j : Fin 3) :
    1 ≤ K L i j ∧ K L i j ≤ L := by
  fin_cases i <;> fin_cases j <;> norm_num [K] <;> linarith

lemma K_pos {L : ℝ} (hL : 4 ≤ L) : ∀ i j, 0 < K L i j := by
  intro i j
  linarith [(K_bounds hL i j).1]

lemma global_cross {L : ℝ} (hL : 4 ≤ L) (i l j h : Fin 3) :
    K L i j*K L l h ≤ L^2*K L l j*K L i h := by
  have hleft : K L i j*K L l h ≤ L*L := mul_le_mul (K_bounds hL i j).2
    (K_bounds hL l h).2 (by linarith [(K_bounds hL l h).1]) (by linarith)
  have hright : 1 ≤ K L l j*K L i h := by
    have hh := mul_le_mul (K_bounds hL l j).1 (K_bounds hL i h).1
      (by norm_num : (0:ℝ) ≤ 1) (by linarith [(K_bounds hL l j).1])
    simpa only [one_mul] using hh
  have hscale := mul_le_mul_of_nonneg_left hright (sq_nonneg L)
  nlinarith

lemma row_cross {L : ℝ} (hL : 4 ≤ L) :
    ∀ l i j h, K L l j*K L i h ≤ spread L l i*K L i j*K L l h := by
  intro l i j h
  exact global_cross hL l i j h

lemma spread_pos {L : ℝ} (hL : 4 ≤ L) : ∀ l i, 0 < spread L l i := by
  intro l i
  dsimp [spread]
  exact sq_pos_of_pos (by linarith)

lemma lower_pos {L : ℝ} (hL : 4 ≤ L) : ∀ j h, 0 < lower L j h := by
  have hp : 0 < L := by linarith
  intro j h
  fin_cases j <;> fin_cases h <;> norm_num [lower] <;> positivity

lemma upper_pos {L : ℝ} (hL : 4 ≤ L) : ∀ j h, 0 < upper L j h := by
  intro j h
  fin_cases j <;> fin_cases h <;> norm_num [upper] <;> linarith

lemma K_lower {L : ℝ} (hL : 4 ≤ L) : ∀ i j h, lower L j h*K L i h ≤ K L i j := by
  have hp : 0 < L := by linarith
  have hn : L ≠ 0 := ne_of_gt hp
  have hi : 1/L ≤ 1 := (div_le_iff₀ hp).2 (by linarith)
  have hi' : 1/L ≤ L := hi.trans (by linarith)
  simp only [one_div] at hi hi'
  intro i j h
  fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,lower,hn] <;> nlinarith

lemma K_upper {L : ℝ} (hL : 4 ≤ L) : ∀ i j h, K L i j ≤ upper L j h*K L i h := by
  intro i j h
  fin_cases i <;> fin_cases j <;> fin_cases h <;> norm_num [K,upper] <;>
    nlinarith [sq_nonneg (L-1)]

lemma threshold_pos {L : ℝ} (hL : 4 ≤ L) : 0 < threshold L := by
  unfold threshold
  apply div_pos
  · exact mul_pos (mul_pos (by norm_num) (sq_pos_of_pos (by linarith))) (by linarith)
  · linarith

lemma c_pos {T : ℝ} (hT : 0 < T) : ∀ j, 0 < c T j := by
  have hd : 0 < T+2 := by linarith
  intro j
  fin_cases j <;> norm_num [c] <;> positivity

lemma c_sum {T : ℝ} (hT : 0 < T) : (∑ j, c T j) = 1 := by
  have hd : T+2 ≠ 0 := by linarith
  norm_num [c,Fin.sum_univ_succ]
  field_simp [hd]
  <;> ring

#print axioms global_cross
#print axioms K_lower
end
end BDRS.HybridOverlap.ColumnDominant
