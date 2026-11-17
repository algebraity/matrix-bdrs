import ComparisonBinding
import LocalVariations

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

def objective (a H G Y : ℝ) : ℝ := (Y-G)^2+2*G*H-H^2-2*J a H
def chartObjective (a H G : ℝ) : ℝ := budget a H G-2*J a H
def objectiveHSlope (a H G : ℝ) : ℝ :=
  2*separation a H G*secondHSlope a H G+2*G-2*H-2*ell a H

lemma secondProbability_of_mean {a H G Y : ℝ} (ha1 : a<1)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) :
    secondProbability a H G=logistic Y := by
  unfold secondProbability
  apply (div_eq_iff (ne_of_gt (sub_pos.2 ha1))).2
  linarith

lemma feasible_of_mean {a H G Y : ℝ} (ha1 : a<1)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) : Feasible a H G := by
  unfold Feasible
  rw [secondProbability_of_mean ha1 hm]
  exact logistic_bounds Y

lemma second_of_mean {a H G Y : ℝ} (ha1 : a<1)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) : secondLogit a H G=Y := by
  unfold secondLogit
  rw [secondProbability_of_mean ha1 hm,logit_logistic]

lemma objective_eq_chart {a H G Y : ℝ} (ha1 : a<1)
    (hm : logistic H=a*logistic G+(1-a)*logistic Y) :
    objective a H G Y=chartObjective a H G := by
  unfold objective chartObjective budget separation
  rw [second_of_mean ha1 hm]

lemma chartObjective_G_derivative {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    HasDerivAt (chartObjective a H) (2*stationary a H G) G :=
  (budget_G_derivative ha1 hf).sub_const (2*J a H)

lemma chartObjective_H_derivative {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hf : Feasible a H G) :
    HasDerivAt (fun h=>chartObjective a h G) (objectiveHSlope a H G) H := by
  have hh:=(budget_H_derivative ha1 hf).sub ((J_derivative ha ha1 H).const_mul 2)
  convert hh using 1
  · rfl
  · unfold objectiveHSlope
    ring

lemma J_strict_upper {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    J a H<H^2/2 := by
  have hd : ∀ t,HasDerivAt (fun u : ℝ=>u^2/2-J a u) (t-ell a t) t := by
    intro t
    have hh:=(((hasDerivAt_id t).pow 2).div_const 2).sub (J_derivative ha ha1 t)
    convert hh using 1
    · rfl
    · simp only [id_eq]
      ring
  have hm : StrictMonoOn (fun u : ℝ=>u^2/2-J a u) (Set.Ici 0) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici (0:ℝ))
    · intro t _
      exact (hd t).continuousAt.continuousWithinAt
    · intro t ht
      have ht0 : 0<t :=by simpa using ht
      rw [(hd t).deriv]
      linarith [(ell_pos_lt ha ha1 ht0).2]
  have hh:=hm (by norm_num : (0:ℝ)∈Set.Ici 0) hH.le hH
  norm_num [J_zero] at hh
  linarith

lemma J_monotone_nonneg {a : ℝ} (ha : 0<a) (ha1 : a<1) :
    MonotoneOn (J a) (Set.Ici 0) := by
  have hm : StrictMonoOn (J a) (Set.Ici 0) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici (0:ℝ)) (J_continuous ha ha1).continuousOn
    intro t ht
    have ht0 : 0<t :=by simpa using ht
    rw [(J_derivative ha ha1 t).deriv]
    exact (ell_pos_lt ha ha1 ht0).1
  exact hm.monotoneOn

lemma stationary_root_above_ell {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH : 0<H) (hf : Feasible a H G) (hG : 0<G) (hGH : G<H)
    (hC : stationary a H G=0) : ell a H<G := by
  by_contra hbad
  have hle : G≤ell a H :=le_of_not_gt hbad
  have hcomp:=stationary_comparison_neg ha ha1 hH
  rcases eq_or_lt_of_le hle with he|hlt
  · rw [he] at hC
    linarith
  · have hh:=stationary_strict ha ha1 hf (feasible_comparison ha ha1 hH)
      hG (ell_pos_lt ha ha1 hH).2 hlt
    rw [hC] at hh
    linarith

lemma mixture_variance_identity {a H G : ℝ} (ha1 : a<1) (hf : Feasible a H G) :
    logisticSlope H-a*logisticSlope G-(1-a)*logisticSlope (secondLogit a H G)=
      a*(1-a)*(logistic G-logistic (secondLogit a H G))^2 := by
  have hm:=mixture_identity ha1 hf
  unfold logisticSlope
  rw [←hm]
  ring

lemma objective_H_positive_at_stationary {a H G : ℝ} (ha : 0<a) (ha1 : a<1)
    (hH : 0<H) (hf : Feasible a H G) (hG : 0<G) (hGH : G<H)
    (hC : stationary a H G=0) : 0<objectiveHSlope a H G := by
  have hy:=second_gt_H ha ha1 hf hGH
  have hdelta : 0<separation a H G :=by unfold separation;linarith
  have hgell:=stationary_root_above_ell ha ha1 hH hf hG hGH hC
  have hneq : logistic G-logistic (secondLogit a H G)≠0 :=
    sub_ne_zero.2 (ne_of_lt (logistic_strictMono (lt_trans hGH hy)))
  have hgap:=mixture_variance_identity ha1 hf
  have hgapPos : 0<a*(1-a)*(logistic G-logistic (secondLogit a H G))^2 := by positivity
  let D:=(1-a)*logisticSlope (secondLogit a H G)
  have hD : 0<D :=mul_pos (sub_pos.2 ha1) (logisticSlope_pos _)
  have hstrict : D+a*logisticSlope G<logisticSlope H :=by dsimp [D];linarith
  have hroot : separation a H G*(1+inverseSlope a H G)=H :=by
    unfold stationary at hC
    linarith
  have he : separation a H G*(D+a*logisticSlope G)=H*D := by
    calc
      separation a H G*(D+a*logisticSlope G)=
          (separation a H G*(1+inverseSlope a H G))*D := by
        unfold inverseSlope
        change separation a H G*(D+a*logisticSlope G)=
          (separation a H G*(1+a*logisticSlope G/D))*D
        field_simp [ne_of_gt hD]
        <;>ring
      _=H*D :=by rw [hroot]
  have hbig : H<separation a H G*secondHSlope a H G := by
    change H<separation a H G*(logisticSlope H/D)
    rw [←mul_div_assoc]
    apply (lt_div_iff₀ hD).2
    have hp:=mul_lt_mul_of_pos_left hstrict hdelta
    linarith
  unfold objectiveHSlope
  linarith

#print axioms J_strict_upper
#print axioms stationary_root_above_ell
#print axioms mixture_variance_identity
#print axioms objective_H_positive_at_stationary
end
end BDRS.BalancedForce
