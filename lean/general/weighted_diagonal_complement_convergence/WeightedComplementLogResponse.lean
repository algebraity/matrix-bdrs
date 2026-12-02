import WeightedComplementLowCluster
import ComplementSynchronization

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.SymmetricComplement
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]
noncomputable section
set_option maxHeartbeats 600000

def logGap (q : I → ℝ) (i j : I) : ℝ := Real.log (q i/q j)

lemma logGap_nonneg_iff {q : I → ℝ} (hq : ∀ j,0<q j) (i j : I) :
    0≤logGap q i j ↔ q j≤q i := by
  rw [logGap,Real.log_nonneg_iff (div_pos (hq i) (hq j)),le_div_iff₀ (hq j)]
  simp

lemma logGap_pos_iff {q : I → ℝ} (hq : ∀ j,0<q j) (i j : I) :
    0<logGap q i j ↔ q j<q i := by
  rw [logGap,Real.log_pos_iff (div_pos (hq i) (hq j)).le,lt_div_iff₀ (hq j)]
  simp

lemma logGap_swap {q : I → ℝ} (hq : ∀ j,0<q j) (i j : I) :
    logGap q j i= -logGap q i j := by
  unfold logGap
  rw [Real.log_div (ne_of_gt (hq j)) (ne_of_gt (hq i)),
    Real.log_div (ne_of_gt (hq i)) (ne_of_gt (hq j))]
  ring

lemma logGap_abs_swap {q : I → ℝ} (hq : ∀ j,0<q j) (i j : I) :
    |logGap q i j|=|logGap q j i| := by rw [logGap_swap hq,abs_neg]

lemma logGap_zero_iff {q : I → ℝ} (hq : ∀ j,0<q j) (i j : I) :
    logGap q i j=0 ↔ q i=q j := by
  constructor
  · intro h
    have hji := (logGap_nonneg_iff hq i j).1 (by rw [h])
    have hij := (logGap_nonneg_iff hq j i).1 (by rw [logGap_swap hq,h]; norm_num)
    exact le_antisymm hij hji
  · intro h
    simp [logGap,h,ne_of_gt (hq j)]

lemma ordinary_logGap_pos_iff {c z : I → ℝ} {a : ℝ} (ha0 : 0<a)
    (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hz : ∀ j,0<z j) (i j : I) :
    0<logGap (ordinary c a z) i j ↔ 0<logGap z i j := by
  rw [logGap_pos_iff (ordinary_pos hc ha hz),logGap_pos_iff hz,
    ordinary_lt_iff hc ha ha0 hz]

lemma ordinary_logGap_nonneg_iff {c z : I → ℝ} {a : ℝ} (ha0 : 0<a)
    (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hz : ∀ j,0<z j) (i j : I) :
    0≤logGap (ordinary c a z) i j ↔ 0≤logGap z i j := by
  rw [logGap_nonneg_iff (ordinary_pos hc ha hz),logGap_nonneg_iff hz,
    ordinary_le_iff hc ha ha0 hz]

lemma ordinary_logGap_bound_of_le {c z : I → ℝ} {a : ℝ} (ha0 : 0<a)
    (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hz : ∀ j,0<z j) (i j : I) (hcard : 3≤Fintype.card I) (horder : z j≤z i) :
    |logGap (ordinary c a z) i j|≤phi (|logGap z i j|) := by
  have hzlog := (logGap_nonneg_iff hz i j).2 horder
  have hSlog := (ordinary_logGap_nonneg_iff ha0 hc ha hz i j).2 hzlog
  rw [abs_of_nonneg hSlog,abs_of_nonneg hzlog,phi_eq_log_envelope]
  have hR : 0<z i/z j := div_pos (hz i) (hz j)
  change Real.log (ordinary c a z i/ordinary c a z j)≤Real.log (envelope (Real.exp (Real.log (z i/z j))))
  rw [Real.exp_log hR]
  exact Real.log_le_log (div_pos (ordinary_pos hc ha hz i) (ordinary_pos hc ha hz j))
    (ordinary_ratio_envelope hc ha ha0 hcard hz i j horder)

lemma ordinary_logGap_bound {c z : I → ℝ} {a : ℝ} (ha0 : 0<a)
    (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hz : ∀ j,0<z j) (i j : I) (hcard : 3≤Fintype.card I) :
    |logGap (ordinary c a z) i j|≤phi (|logGap z i j|) := by
  rcases le_total (z j) (z i) with h|h
  · exact ordinary_logGap_bound_of_le ha0 hc ha hz i j hcard h
  · calc
      |logGap (ordinary c a z) i j|=|logGap (ordinary c a z) j i| :=
        logGap_abs_swap (ordinary_pos hc ha hz) i j
      _ ≤phi (|logGap z j i|) := ordinary_logGap_bound_of_le ha0 hc ha hz j i hcard h
      _ =phi (|logGap z i j|) := congrArg phi (logGap_abs_swap hz j i)

/-- The gain is DERIVED from the SAME actual physical pair response. -/
lemma actual_pair_gain {c z : I → ℝ} {a : ℝ} (ha0 : 0<a)
    (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hz : ∀ j,0<z j) (i j : I)
    (hcard : 3≤Fintype.card I) (hsmall : |logGap z i j|≤sectorWidth) :
    ∃ l : ℝ,0≤l ∧ l≤tubeR ∧ logGap (ordinary c a z) i j=l*logGap z i j := by
  have hbound : |logGap (ordinary c a z) i j|≤tubeR*|logGap z i j| := by
    exact (ordinary_logGap_bound ha0 hc ha hz i j hcard).trans
      (phi_sector (abs_nonneg _) hsmall)
  by_cases hb : logGap z i j=0
  · have hsame := (logGap_zero_iff hz i j).1 hb
    have hsameS := ordinary_eq_of_eq hc ha hz hsame
    have hzero := (logGap_zero_iff (ordinary_pos hc ha hz) i j).2 hsameS
    exact ⟨0,le_refl _,tubeR_pos.le,by rw [hzero]; ring⟩
  · refine ⟨logGap (ordinary c a z) i j/logGap z i j,?_,?_,?_⟩
    · rcases lt_or_gt_of_ne hb with hneg|hpos
      · have hd : logGap (ordinary c a z) i j≤0 := by
          by_contra hn
          have hp := (ordinary_logGap_pos_iff ha0 hc ha hz i j).1 (lt_of_not_ge hn)
          linarith
        exact div_nonneg_of_nonpos hd hneg.le
      · exact div_nonneg ((ordinary_logGap_nonneg_iff ha0 hc ha hz i j).2 hpos.le) hpos.le
    · have hquot : |logGap (ordinary c a z) i j/logGap z i j|≤tubeR := by
        rw [abs_div]
        exact (div_le_iff₀ (abs_pos.2 hb)).2 hbound
      exact (le_abs_self _).trans hquot
    · field_simp

lemma produced_low_gap {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hx : ∀ i,0<x i) {t i j : I}
    (hti : t≠i) (htj : t≠j) (hij : i≠j)
    (hmaxi : ordinary c a x i≤ordinary c a x t)
    (hmaxj : ordinary c a x j≤ordinary c a x t) :
    |logGap (ordinary c a x) i j|≤lowGap := by
  have hxi := (ordinary_le_iff hc ha ha0 hx i t).1 hmaxi
  have hxj := (ordinary_le_iff hc ha ha0 hx j t).1 hmaxj
  have hmain : ∀ k l : I,t≠k → t≠l → k≠l → x k≤x t → x l≤x k →
      |logGap (ordinary c a x) k l|≤lowGap := by
    intro k l htk htl hkl hkt hlk
    have hnon : 0≤logGap (ordinary c a x) k l :=
      (ordinary_logGap_nonneg_iff ha0 hc ha hx k l).2 ((logGap_nonneg_iff hx k l).2 hlk)
    rw [abs_of_nonneg hnon]
    exact Real.log_le_log (div_pos (ordinary_pos hc ha hx k) (ordinary_pos hc ha hx l))
      (ordinary_low_ratio hc ha ha0 hx htk htl hkl hkt hlk)
  rcases le_total (x j) (x i) with h|h
  · exact hmain i j hti htj hij hxi h
  · rw [logGap_abs_swap (ordinary_pos hc ha hx) i j]
    exact hmain j i htj hti hij.symm hxj h

#print axioms ordinary_logGap_bound
#print axioms actual_pair_gain
#print axioms produced_low_gap
end
end BDRS.WeightedDiagonalComplement
