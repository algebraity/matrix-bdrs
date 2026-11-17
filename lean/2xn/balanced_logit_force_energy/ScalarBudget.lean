import CompactMinimum

namespace BDRS.BalancedForce
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

theorem chartObjective_pos {a H G : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H)
    (hf : Feasible a H G) : 0<chartObjective a H G := by
  have hweak:=chartObjective_nonneg ha ha1 hH hf
  by_contra hbad
  have hz : chartObjective a H G=0 :=by linarith
  have hlocalG : IsLocalMin (chartObjective a H) G := by
    filter_upwards [feasible_G_nhds hf] with g hg
    rw [hz]
    exact chartObjective_nonneg ha ha1 hH hg
  have hdG:=hlocalG.hasDerivAt_eq_zero (chartObjective_G_derivative ha1 hf)
  have hC : stationary a H G=0 :=by linarith
  have hG : 0<G := by
    by_contra hh
    have he:=stationary_exterior_left ha ha1 hH hf (le_of_not_gt hh)
    linarith
  have hGH : G<H := by
    by_contra hh
    have he:=stationary_exterior_right ha ha1 hH hf (le_of_not_gt hh)
    linarith
  have hdH:=objective_H_positive_at_stationary ha ha1 hH hf hG hGH hC
  have hlocalH : IsLocalMin (fun h=>chartObjective a h G) H := by
    filter_upwards [feasible_H_nhds hf,Ioi_mem_nhds hH] with h hfh hh
    rw [hz]
    exact chartObjective_nonneg ha ha1 hh hfh
  have he:=hlocalH.hasDerivAt_eq_zero (chartObjective_H_derivative ha ha1 hf)
  linarith

theorem objective_pos {a H G Y : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) : 0<objective a H G Y := by
  rw [objective_eq_chart ha1 hm]
  exact chartObjective_pos ha ha1 hH (feasible_of_mean ha1 hm)

theorem scalar_budget_strict {a H G Y : ℝ} (ha : 0<a) (ha1 : a<1)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) (hH : H≠0) :
    G*(-H)+J a |H|+((-H)^2-(G-Y)^2)/2<0 := by
  rcases lt_or_gt_of_ne hH with hn|hp
  · have hm' : logistic (-H)=a*logistic (-G)+(1-a)*logistic (-Y) := by
      simp only [logistic_neg]
      linarith
    have hh:=objective_pos ha ha1 (by linarith : 0< -H) hm'
    unfold objective at hh
    rw [abs_of_neg hn]
    nlinarith
  · have hh:=objective_pos ha ha1 hp hm
    unfold objective at hh
    rw [abs_of_pos hp]
    nlinarith

theorem scalar_budget {a H G Y : ℝ} (ha : 0<a) (ha1 : a<1)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) :
    G*(-H)+J a |H|+((-H)^2-(G-Y)^2)/2≤0 := by
  by_cases hH : H=0
  · rw [hH]
    simp only [neg_zero,abs_zero,J_zero,mul_zero,zero_pow,zero_add,sub_zero]
    nlinarith [sq_nonneg (G-Y)]
  · exact (scalar_budget_strict ha ha1 hm hH).le

theorem displacement_budget_strict {a G v d : ℝ} (ha : 0<a) (ha1 : a<1)
    (hm : logistic (-d)=a*logistic G+(1-a)*logistic (G-v)) (hd : d≠0) :
    G*d+J a |d|+(d^2-v^2)/2<0 := by
  have hh:=scalar_budget_strict ha ha1 hm (neg_ne_zero.2 hd)
  simpa only [neg_neg,abs_neg,sub_sub_cancel] using hh

theorem displacement_budget {a G v d : ℝ} (ha : 0<a) (ha1 : a<1)
    (hm : logistic (-d)=a*logistic G+(1-a)*logistic (G-v)) :
    G*d+J a |d|+(d^2-v^2)/2≤0 := by
  have hh:=scalar_budget ha ha1 hm
  simpa only [neg_neg,abs_neg,sub_sub_cancel] using hh

#print axioms chartObjective_pos
#print axioms objective_pos
#print axioms scalar_budget_strict
#print axioms displacement_budget_strict
#print axioms displacement_budget
end
end BDRS.BalancedForce
