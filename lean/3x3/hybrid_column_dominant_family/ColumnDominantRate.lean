import ColumnDominantData

namespace BDRS.HybridOverlap.ColumnDominant
open BDRS.ColumnOverlap BDRS.PosteriorOverlap BDRS.SharpStochastic
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

lemma column_den_zero {L T : ℝ} (hL : 4 ≤ L) (hT : 0 < T) :
    (∑ j, c T j*(upper L j 0/lower L j 0)^2) = (1+L^4+T*L^2)/(T+2) := by
  have hn : L ≠ 0 := by linarith
  have ht : T+2 ≠ 0 := by linarith
  norm_num [c,upper,lower,Fin.sum_univ_succ]
  field_simp [hn,ht]
  <;> ring

lemma column_den_one {L T : ℝ} (hL : 4 ≤ L) (hT : 0 < T) :
    (∑ j, c T j*(upper L j 1/lower L j 1)^2) = (1+L^4+T*L^2)/(T+2) := by
  have hn : L ≠ 0 := by linarith
  have ht : T+2 ≠ 0 := by linarith
  norm_num [c,upper,lower,Fin.sum_univ_succ]
  field_simp [hn,ht]
  <;> ring

lemma column_den_two {L T : ℝ} (hL : 4 ≤ L) (hT : 0 < T) :
    (∑ j, c T j*(upper L j 2/lower L j 2)^2) = (T+2*L^2)/(T+2) := by
  have hn : L ≠ 0 := by linarith
  have ht : T+2 ≠ 0 := by linarith
  norm_num [c,upper,lower,Fin.sum_univ_succ]
  field_simp [hn,ht]
  <;> ring

lemma column_overlap {L T : ℝ} (hL : 4 ≤ L) (hT : 0 < T) :
    (∑ j, columnWeight (c T) (lower L) (upper L) j) =
      2/(1+L^4+T*L^2)+T/(T+2*L^2) := by
  have hn : T+2 ≠ 0 := by linarith
  have ha : 0 < 1+L^4+T*L^2 := by positivity
  have hb : 0 < T+2*L^2 := by positivity
  norm_num only [Fin.sum_univ_succ]
  change c T 0/(∑ j, c T j*(upper L j 0/lower L j 0)^2)+
    (c T 1/(∑ j, c T j*(upper L j 1/lower L j 1)^2)+
      (c T 2/(∑ j, c T j*(upper L j 2/lower L j 2)^2)+0)) = _
  rw [column_den_zero hL hT,column_den_one hL hT,column_den_two hL hT]
  norm_num [c]
  field_simp [hn,ne_of_gt ha,ne_of_gt hb]
  <;> ring

lemma column_complement_lt {L T : ℝ} (hL : 4 ≤ L) (hT : 0 < T) :
    1-(∑ j, columnWeight (c T) (lower L) (upper L) j) < 2*L^2/(T+2*L^2) := by
  rw [column_overlap hL hT]
  have ha : 0 < 1+L^4+T*L^2 := by positivity
  have hb : 0 < T+2*L^2 := by positivity
  have he : 1-(2/(1+L^4+T*L^2)+T/(T+2*L^2)) =
      2*L^2/(T+2*L^2)-2/(1+L^4+T*L^2) := by
    field_simp [ne_of_gt ha,ne_of_gt hb]
    <;> ring
  rw [he]
  linarith [div_pos (by norm_num : (0:ℝ)<2) ha]

lemma boundary_upper {L T : ℝ} (hL : 4 ≤ L) (hT : threshold L ≤ T) :
    sharpRate L*(2*L^2/(T+2*L^2)) ≤ 1/3 := by
  have ht : 0 < T := (threshold_pos hL).trans_le hT
  have hLp : 0 < L+1 := by linarith
  have hd : 0 < T+2*L^2 := by positivity
  have hTcross : 4*L^2*(L-2) ≤ T*(L+1) := (div_le_iff₀ hLp).1 hT
  have he : sharpRate L*(2*L^2/(T+2*L^2)) =
      (2*L^2*(L-1))/((L+1)*(T+2*L^2)) := by
    unfold sharpRate
    field_simp [ne_of_gt hLp,ne_of_gt hd]
    <;> ring
  rw [he]
  apply (div_le_iff₀ (mul_pos hLp hd)).2
  nlinarith

/-- The conservative certificate succeeds for every row-marginal vector. -/
theorem hybrid_rate_lt {L T : ℝ} (hL : 4 ≤ L) (hT : threshold L ≤ T) (r : Fin 3 → ℝ) :
    hybridRate r (c T) (spread L) (lower L) (upper L) L < 1/3 := by
  have ht : 0 < T := (threshold_pos hL).trans_le hT
  have hg : 1 ≤ L := by linarith
  have hc := c_pos ht
  have hcolsum := columnWeight_sum_le_one hc (lower_pos hL)
    (lower_le_upper (K_pos hL) (K_lower hL) (K_upper hL))
  have hchi : 0 < sharpRate L := div_pos (by linarith) (by linarith)
  have hmin : hybridRate r (c T) (spread L) (lower L) (upper L) L ≤
      sharpRate L*(1-∑ j, columnWeight (c T) (lower L) (upper L) j) := by
    unfold hybridRate
    exact mul_le_mul (min_le_left _ _) (min_le_right _ _)
      (factorRate_nonneg hg hcolsum) hchi.le
  have hstrict := mul_lt_mul_of_pos_left (column_complement_lt hL ht) hchi
  exact hmin.trans_lt (hstrict.trans_le (boundary_upper hL hT))

#print axioms column_overlap
#print axioms hybrid_rate_lt
end
end BDRS.HybridOverlap.ColumnDominant
