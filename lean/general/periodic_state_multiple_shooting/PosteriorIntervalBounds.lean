import ShootingModel

namespace BDRS.Shooting
open scoped BigOperators
noncomputable section

lemma ratio_enclosure {x xl xu y yl yu : ℝ}
    (hxl : 0 ≤ xl) (hl : xl ≤ x) (hu : x ≤ xu)
    (hyl : 0 < yl) (hylx : yl ≤ y) (hyu : y ≤ yu) :
    xl/yu ≤ x/y ∧ x/y ≤ xu/yl := by
  have hx : 0 ≤ x := hxl.trans hl
  have hy : 0 < y := hyl.trans_le hylx
  exact ⟨div_le_div₀ hx hl hy hyu, div_le_div₀ (hx.trans hu) hu hyl hylx⟩

lemma rounded_ratio_enclosure {n d L k : ℝ} (hd : 0 < d) (hL : 0 < L)
    (herr : |L*n-k*d| ≤ d) : (k-1)/L ≤ n/d ∧ n/d ≤ (k+1)/L := by
  obtain ⟨hl, hu⟩ := abs_le.mp herr
  constructor
  · apply (div_le_div_iff₀ hL hd).2
    nlinarith
  · apply (div_le_div_iff₀ hd hL).2
    nlinarith

lemma centered_interval_abs {x k s Q : ℝ} (hQ : 0 < Q)
    (hl : (k-s)/Q ≤ x) (hu : x ≤ (k+s)/Q) : |x-k/Q| ≤ s/Q := by
  rw [sub_div] at hl
  rw [add_div] at hu
  exact abs_le.mpr ⟨by linarith, by linarith⟩

lemma rounded_probability_bound {p k s L Q : ℝ}
    (hL : 0 < L) (hQ : 0 < Q)
    (hp : (k-1)/L ≤ p ∧ p ≤ (k+1)/L)
    (hl : Q*(k-1) ≥ L*(s-1)) (hu : Q*(k+1) ≤ L*(s+1)) :
    (s-1)/Q ≤ p ∧ p ≤ (s+1)/Q := by
  constructor
  · exact ((div_le_div_iff₀ hQ hL).2 (by nlinarith)).trans hp.1
  · exact hp.2.trans ((div_le_div_iff₀ hL hQ).2 (by nlinarith))

lemma mass_column_enclosure {I : Type*} [Fintype I]
    (rn pp p : I → ℝ) {R L S : ℝ}
    (hR : 0 < R) (hL : 0 < L) (hn : ∀ i, 0 ≤ rn i)
    (hs : ∑ i, rn i = R) (hS : ∑ i, rn i*pp i = S)
    (hp : ∀ i, (pp i-1)/L ≤ p i ∧ p i ≤ (pp i+1)/L) :
    (S-R)/(R*L) ≤ (∑ i, (rn i/R)*p i) ∧
      (∑ i, (rn i/R)*p i) ≤ (S+R)/(R*L) := by
  have hlo : (∑ i, (rn i/R)*((pp i-1)/L)) = (S-R)/(R*L) := by
    simp_rw [div_mul_div_comm, mul_sub, mul_one]
    rw [← Finset.sum_div, Finset.sum_sub_distrib, hS, hs]
  have hup : (∑ i, (rn i/R)*((pp i+1)/L)) = (S+R)/(R*L) := by
    simp_rw [div_mul_div_comm, mul_add, mul_one]
    rw [← Finset.sum_div, Finset.sum_add_distrib, hS, hs]
  constructor
  · rw [← hlo]
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hp i).1 (div_nonneg (hn i) hR.le))
  · rw [← hup]
    exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hp i).2 (div_nonneg (hn i) hR.le))

lemma column_weight_enclosure {n R L S k p H : ℝ}
    (hn : 0 ≤ n) (hR : 0 < R) (hL : 0 < L) (hS : R < S) (hk : 1 ≤ k)
    (hp : (k-1)/L ≤ p ∧ p ≤ (k+1)/L)
    (hH : (S-R)/(R*L) ≤ H ∧ H ≤ (S+R)/(R*L)) :
    n*(k-1)/(S+R) ≤ (n/R)*p/H ∧ (n/R)*p/H ≤ n*(k+1)/(S-R) := by
  have hl0 : 0 ≤ (n/R)*((k-1)/L) := by positivity
  have hHlo : 0 < (S-R)/(R*L) := by positivity
  have he := ratio_enclosure hl0
    (mul_le_mul_of_nonneg_left hp.1 (div_nonneg hn hR.le))
    (mul_le_mul_of_nonneg_left hp.2 (div_nonneg hn hR.le)) hHlo hH.1 hH.2
  have hl : ((n/R)*((k-1)/L))/((S+R)/(R*L)) = n*(k-1)/(S+R) := by
    field_simp [ne_of_gt hR, ne_of_gt hL, ne_of_gt (by linarith : 0 < S+R)]
  have hu : ((n/R)*((k+1)/L))/((S-R)/(R*L)) = n*(k+1)/(S-R) := by
    field_simp [ne_of_gt hR, ne_of_gt hL, ne_of_gt (sub_pos.mpr hS)]
  exact ⟨hl ▸ he.1, hu ▸ he.2⟩

lemma column_weight_rounding_bound {n R L S k p H q Q slack : ℝ}
    (hn : 0 ≤ n) (hR : 0 < R) (hL : 0 < L) (hS : R < S) (hk : 1 ≤ k)
    (hQ : 0 < Q) (hp : (k-1)/L ≤ p ∧ p ≤ (k+1)/L)
    (hH : (S-R)/(R*L) ≤ H ∧ H ≤ (S+R)/(R*L))
    (hl : Q*n*(k-1) ≥ (q-slack)*(S+R))
    (hu : Q*n*(k+1) ≤ (q+slack)*(S-R)) :
    |(n/R)*p/H-q/Q| ≤ slack/Q := by
  have hh := column_weight_enclosure hn hR hL hS hk hp hH
  apply centered_interval_abs hQ
  · have hcmp : (q-slack)/Q ≤ n*(k-1)/(S+R) :=
      (div_le_div_iff₀ hQ (by linarith : 0 < S+R)).2 (by nlinarith)
    exact hcmp.trans hh.1
  · have hcmp : n*(k+1)/(S-R) ≤ (q+slack)/Q :=
      (div_le_div_iff₀ (sub_pos.mpr hS) hQ).2 (by nlinarith)
    exact hh.2.trans hcmp

lemma common_ratio_enclosure {a b Sa Sb R B : ℝ}
    (hR : 0 < R) (hB : 0 < B) (hSa : R < Sa) (hSb : R < Sb)
    (ha : (Sa-R)/B ≤ a ∧ a ≤ (Sa+R)/B)
    (hb : (Sb-R)/B ≤ b ∧ b ≤ (Sb+R)/B) :
    (Sa-R)/(Sb+R) ≤ a/b ∧ a/b ≤ (Sa+R)/(Sb-R) := by
  have he := ratio_enclosure (by positivity : 0 ≤ (Sa-R)/B) ha.1 ha.2
    (by positivity : 0 < (Sb-R)/B) hb.1 hb.2
  have hl : ((Sa-R)/B)/((Sb+R)/B) = (Sa-R)/(Sb+R) := by
    field_simp [ne_of_gt hB, ne_of_gt (by linarith : 0 < Sb+R)]
  have hu : ((Sa+R)/B)/((Sb-R)/B) = (Sa+R)/(Sb-R) := by
    field_simp [ne_of_gt hB, ne_of_gt (sub_pos.mpr hSb)]
  exact ⟨hl ▸ he.1, hu ▸ he.2⟩

lemma calibration_rounding_bound {a b Sa Sb R B Tn Td decimal : ℝ}
    (hR : 0 < R) (hB : 0 < B) (hSa : R < Sa) (hSb : R < Sb)
    (hTn : 0 < Tn) (hTd : 0 < Td) (hd : 0 < decimal)
    (ha : (Sa-R)/B ≤ a ∧ a ≤ (Sa+R)/B)
    (hb : (Sb-R)/B ≤ b ∧ b ≤ (Sb+R)/B)
    (hl : Tn*(Sa-R)*decimal ≥ Td*(Sb+R)*(decimal-1))
    (hu : Tn*(Sa+R)*decimal ≤ Td*(Sb-R)*(decimal+1)) :
    |(Tn/Td)*(a/b)-1| ≤ 1/decimal := by
  have hh := common_ratio_enclosure hR hB hSa hSb ha hb
  have hlo : (decimal-1)/decimal ≤ (Tn/Td)*((Sa-R)/(Sb+R)) := by
    apply (div_le_iff₀ hd).2
    have he : ((Tn/Td)*((Sa-R)/(Sb+R)))*decimal =
        (Tn*(Sa-R)*decimal)/(Td*(Sb+R)) := by
      field_simp [ne_of_gt hTd, ne_of_gt (by linarith : 0 < Sb+R)]
    rw [he]
    apply (le_div_iff₀ (mul_pos hTd (by linarith : 0 < Sb+R))).2
    nlinarith
  have hup : (Tn/Td)*((Sa+R)/(Sb-R)) ≤ (decimal+1)/decimal := by
    apply (le_div_iff₀ hd).2
    have he : ((Tn/Td)*((Sa+R)/(Sb-R)))*decimal =
        (Tn*(Sa+R)*decimal)/(Td*(Sb-R)) := by
      field_simp [ne_of_gt hTd, ne_of_gt (sub_pos.mpr hSb)]
    rw [he]
    apply (div_le_iff₀ (mul_pos hTd (sub_pos.mpr hSb))).2
    nlinarith
  have hlow := hlo.trans (mul_le_mul_of_nonneg_left hh.1 (div_pos hTn hTd).le)
  have hupp := (mul_le_mul_of_nonneg_left hh.2 (div_pos hTn hTd).le).trans hup
  rw [sub_div, div_self (ne_of_gt hd)] at hlow
  rw [add_div, div_self (ne_of_gt hd)] at hupp
  exact abs_le.mpr ⟨by linarith, by linarith⟩

end
end BDRS.Shooting
