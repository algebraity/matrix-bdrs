import ObjectiveCalculus
import FeasibleNeighborhoods

namespace BDRS.BalancedForce
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

lemma chart_left_to_zero {a H G : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H)
    (hf : Feasible a H G) (hG : G≤0) :
    Feasible a H 0 ∧ chartObjective a H 0≤chartObjective a H G := by
  have hf0:=feasible_between ha ha1 hf (feasible_self ha1 H) hG hH.le
  refine ⟨hf0,?_⟩
  rcases lt_or_eq_of_le hG with hlt|he
  · have hv : ∀ z∈Set.Icc G 0,Feasible a H z :=
      fun z hz=>feasible_between ha ha1 hf hf0 hz.1 hz.2
    have hm : StrictAntiOn (chartObjective a H) (Set.Icc G 0) := by
      apply strictAntiOn_of_deriv_neg (convex_Icc G 0)
      · intro z hz
        exact (chartObjective_G_derivative ha1 (hv z hz)).continuousAt.continuousWithinAt
      · intro z hz
        have hz' : z∈Set.Ioo G 0 :=by simpa using hz
        have hzc : z∈Set.Icc G 0 :=⟨hz'.1.le,hz'.2.le⟩
        rw [(chartObjective_G_derivative ha1 (hv z hzc)).deriv]
        nlinarith [stationary_exterior_left ha ha1 hH (hv z hzc) hz'.2.le]
    exact (hm ⟨le_rfl,hlt.le⟩ ⟨hlt.le,le_rfl⟩ hlt).le
  · rw [he]

lemma chart_exterior_right_positive {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH : 0<H) (hf : Feasible a H G) (hG : H≤G) : 0<chartObjective a H G := by
  have hbase : 0<chartObjective a H H := by
    unfold chartObjective
    rw [budget_self ha1]
    nlinarith [J_strict_upper ha ha1 hH]
  rcases eq_or_lt_of_le hG with he|hlt
  · rw [←he]
    exact hbase
  · have hv : ∀ z∈Set.Icc H G,Feasible a H z :=
      fun z hz=>feasible_between ha ha1 (feasible_self ha1 H) hf hz.1 hz.2
    have hm : StrictMonoOn (chartObjective a H) (Set.Icc H G) := by
      apply strictMonoOn_of_deriv_pos (convex_Icc H G)
      · intro z hz
        exact (chartObjective_G_derivative ha1 (hv z hz)).continuousAt.continuousWithinAt
      · intro z hz
        have hz' : z∈Set.Ioo H G :=by simpa using hz
        have hzc : z∈Set.Icc H G :=⟨hz'.1.le,hz'.2.le⟩
        rw [(chartObjective_G_derivative ha1 (hv z hzc)).deriv]
        nlinarith [stationary_exterior_right ha ha1 hH (hv z hzc) hz'.1.le]
    exact hbase.trans (hm ⟨le_rfl,hlt.le⟩ ⟨hlt.le,le_rfl⟩ hlt)

theorem negative_ordered_chart {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH : 0<H) (hf : Feasible a H G) (hneg : chartObjective a H G<0) :
    ∃ g,Feasible a H g ∧ 0<g ∧ g<H ∧ chartObjective a H g<0 := by
  by_cases hG : 0<G
  · by_cases hGH : G<H
    · exact ⟨G,hf,hG,hGH,hneg⟩
    · have hh:=chart_exterior_right_positive ha ha1 hH hf (le_of_not_gt hGH)
      linarith
  · obtain ⟨hf0,hval⟩:=chart_left_to_zero ha ha1 hH hf (le_of_not_gt hG)
    have hU : {g | Feasible a H g ∧ g<H}∈𝓝 (0:ℝ) := by
      filter_upwards [feasible_G_nhds hf0,Iio_mem_nhds hH] with g hg hlt
      exact ⟨hg,hlt⟩
    have hd : 2*stationary a H 0<0 := by
      nlinarith [stationary_exterior_left ha ha1 hH hf0 (le_refl 0)]
    obtain ⟨g,hg,hg0,hnew⟩:=exists_right_improves (chartObjective_G_derivative ha1 hf0) hd hU
    exact ⟨g,hg.1,hg0,hg.2,lt_of_lt_of_le hnew (hval.trans hneg.le)⟩

#print axioms chart_left_to_zero
#print axioms chart_exterior_right_positive
#print axioms negative_ordered_chart
end
end BDRS.BalancedForce
