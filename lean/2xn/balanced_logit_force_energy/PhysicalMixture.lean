import PhysicalForce
import ScalarBudget

namespace BDRS.BalancedForce
open BDRS.TwoRow BDRS.TwoRow.Bernoulli
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

def logOutput (k c : I → ℝ) (t u : ℝ) : ℝ :=
  Real.log (scalarMap k c 1 (Real.exp t) (Real.exp u))
def displacement (k c : I → ℝ) (t u : ℝ) : ℝ := logOutput k c t u-t

lemma logistic_eq_fraction {v a b : ℝ} (ha : 0<a) (hb : 0<b)
    (he : Real.exp v=a/b) : logistic v=a/(a+b) := by
  have hm:Real.exp v*b=a :=(eq_div_iff (ne_of_gt hb)).1 he
  unfold logistic
  apply (div_eq_div_iff (ne_of_gt (show 0<1+Real.exp v by positivity))
    (ne_of_gt (add_pos ha hb))).2
  nlinarith

lemma logistic_force {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) : logistic (force k c t)=probability k c (Real.exp t) := by
  obtain ⟨hp,hp1⟩:=probability_bounds hk hc hcs (Real.exp_pos t)
  exact logistic_logit hp hp1

lemma exp_force {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) :
    Real.exp (force k c t)=probability k c (Real.exp t)/(1-probability k c (Real.exp t)) := by
  obtain ⟨hp,hp1⟩:=probability_bounds hk hc hcs (Real.exp_pos t)
  exact exp_logit hp hp1

lemma logistic_force_shift {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t u : ℝ) :
    logistic (force k c t-(t-u))=
      tiltedProbability (probability k c (Real.exp t)) (Real.exp t) (Real.exp u) := by
  let p:=probability k c (Real.exp t)
  obtain ⟨hp,hp1⟩:=probability_bounds hk hc hcs (Real.exp_pos t)
  have he : Real.exp (force k c t-(t-u))=
      (p*Real.exp u)/((1-p)*Real.exp t) := by
    rw [Real.exp_sub,exp_force hk hc hcs t,Real.exp_sub]
    change (p/(1-p))/(Real.exp t/Real.exp u)=(p*Real.exp u)/((1-p)*Real.exp t)
    field_simp [ne_of_gt (sub_pos.2 hp1),ne_of_gt (Real.exp_pos t),ne_of_gt (Real.exp_pos u)]
    <;>ring
  have hh:=logistic_eq_fraction (mul_pos hp (Real.exp_pos u))
    (mul_pos (sub_pos.2 hp1) (Real.exp_pos t)) he
  simpa only [tiltedProbability,mul_comm,add_comm] using hh

lemma logistic_negative_displacement {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (t u : ℝ) : logistic (-displacement k c t u)=
      Real.exp t/(scalarMap k c 1 (Real.exp t) (Real.exp u)+Real.exp t) := by
  have hF:=scalarMap_pos hk hc (by norm_num : (0:ℝ)<1) (Real.exp_pos t) (Real.exp_pos u)
  have he : Real.exp (-displacement k c t u)=
      Real.exp t/scalarMap k c 1 (Real.exp t) (Real.exp u) := by
    unfold displacement logOutput
    rw [neg_sub,Real.exp_sub,Real.exp_log hF]
  simpa only [add_comm] using logistic_eq_fraction (Real.exp_pos t) hF he

theorem actual_displacement_mixture {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t u : ℝ) :
    logistic (-displacement k c t u)=
      forceSlope k c t*logistic (force k c t)+
        (1-forceSlope k c t)*logistic (force k c t-(t-u)) := by
  rw [logistic_negative_displacement hk hc t u,logistic_force hk hc hcs t,
    logistic_force_shift hk hc hcs t u]
  unfold forceSlope
  have hh:=probability_mixture hk hc hcs (by norm_num : (0:ℝ)<1) (Real.exp_pos t) (Real.exp_pos u)
  simpa only [one_mul,sub_sub_cancel] using hh

theorem actual_displacement_budget_strict {k c : I → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hne : ∃ i j,k i≠k j) (t u : ℝ) (hd : displacement k c t u≠0) :
    force k c t*displacement k c t u+J (forceSlope k c t) |displacement k c t u|+
      ((displacement k c t u)^2-(t-u)^2)/2<0 :=
  displacement_budget_strict (forceSlope_pos hk hc hcs t) (forceSlope_lt_one hk hc hcs hne t)
    (actual_displacement_mixture hk hc hcs t u) hd

#print axioms actual_displacement_mixture
#print axioms actual_displacement_budget_strict
end
end BDRS.BalancedForce
