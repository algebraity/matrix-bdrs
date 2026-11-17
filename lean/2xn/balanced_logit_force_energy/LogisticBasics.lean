import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

def logistic (t : ℝ) : ℝ := Real.exp t/(1+Real.exp t)
def logit (p : ℝ) : ℝ := Real.log p-Real.log (1-p)
def logisticSlope (t : ℝ) : ℝ := logistic t*(1-logistic t)

lemma logistic_bounds (t : ℝ) : 0<logistic t ∧ logistic t<1 := by
  have hp:=Real.exp_pos t
  have hd : 0<1+Real.exp t := by linarith
  exact ⟨div_pos hp hd,(div_lt_one hd).2 (by linarith)⟩

lemma logistic_complement (t : ℝ) : 1-logistic t=1/(1+Real.exp t) := by
  unfold logistic
  field_simp [ne_of_gt (show 0<1+Real.exp t by positivity)]
  <;>ring

lemma logistic_derivative (t : ℝ) :
    HasDerivAt logistic (logisticSlope t) t := by
  have hd : 1+Real.exp t≠0 := ne_of_gt (by positivity)
  have hh:=(Real.hasDerivAt_exp t).div
    ((Real.hasDerivAt_exp t).const_add 1) hd
  convert hh using 1
  · rfl
  · unfold logisticSlope logistic
    field_simp [hd]
    <;>ring

lemma logisticSlope_pos (t : ℝ) : 0<logisticSlope t :=
  mul_pos (logistic_bounds t).1 (sub_pos.2 (logistic_bounds t).2)

lemma logistic_strictMono : StrictMono logistic :=
  strictMono_of_hasDerivAt_pos logistic_derivative logisticSlope_pos

lemma logistic_continuous : Continuous logistic :=
  continuous_iff_continuousAt.2 (fun t=>(logistic_derivative t).continuousAt)

lemma logit_derivative {p : ℝ} (hp : 0<p) (hp1 : p<1) :
    HasDerivAt logit (1/(p*(1-p))) p := by
  have hh:=(Real.hasDerivAt_log (ne_of_gt hp)).sub
    (((hasDerivAt_const p (1:ℝ)).sub (hasDerivAt_id p)).log
      (ne_of_gt (sub_pos.2 hp1)))
  convert hh using 1
  · rfl
  · dsimp only [Pi.sub_apply,id_eq]
    field_simp [ne_of_gt hp,ne_of_gt (sub_pos.2 hp1)]
    <;>ring

lemma logit_logistic (t : ℝ) : logit (logistic t)=t := by
  have hb:=logistic_bounds t
  have hr : logistic t/(1-logistic t)=Real.exp t := by
    rw [logistic_complement]
    unfold logistic
    field_simp [ne_of_gt (show 0<1+Real.exp t by positivity)]
  unfold logit
  rw [←Real.log_div (ne_of_gt hb.1) (ne_of_gt (sub_pos.2 hb.2)),hr,Real.log_exp]

lemma exp_logit {p : ℝ} (hp : 0<p) (hp1 : p<1) :
    Real.exp (logit p)=p/(1-p) := by
  unfold logit
  rw [Real.exp_sub,Real.exp_log hp,Real.exp_log (sub_pos.2 hp1)]

lemma logistic_logit {p : ℝ} (hp : 0<p) (hp1 : p<1) : logistic (logit p)=p := by
  unfold logistic
  rw [exp_logit hp hp1]
  field_simp [ne_of_gt (sub_pos.2 hp1)]
  <;>ring

lemma logistic_neg (t : ℝ) : logistic (-t)=1-logistic t := by
  unfold logistic
  rw [Real.exp_neg]
  field_simp [ne_of_gt (Real.exp_pos t),
    ne_of_gt (show 0<1+Real.exp t by positivity)]
  <;>ring

lemma logit_complement {p : ℝ} : logit (1-p) = -logit p := by
  unfold logit
  have hh : 1-(1-p)=p := by ring
  rw [hh]
  ring

lemma logisticSlope_derivative (t : ℝ) :
    HasDerivAt logisticSlope (logisticSlope t*(1-2*logistic t)) t := by
  have hh:=(logistic_derivative t).mul
    ((hasDerivAt_const t (1:ℝ)).sub (logistic_derivative t))
  convert hh using 1
  · rfl
  · dsimp only [Pi.sub_apply]
    ring

lemma logisticSlope_continuous : Continuous logisticSlope :=
  continuous_iff_continuousAt.2 (fun t=>(logisticSlope_derivative t).continuousAt)

lemma logistic_half : logistic 0=1/2 := by norm_num [logistic]

lemma logisticSlope_derivative_neg {t : ℝ} (ht : 0<t) :
    logisticSlope t*(1-2*logistic t)<0 := by
  have hh:=logistic_strictMono ht
  rw [logistic_half] at hh
  exact mul_neg_of_pos_of_neg (logisticSlope_pos t) (by linarith)

lemma logisticSlope_strictAnti : StrictAntiOn logisticSlope (Set.Ioi 0) := by
  apply strictAntiOn_of_deriv_neg (convex_Ioi (0:ℝ))
    logisticSlope_continuous.continuousOn
  intro t ht
  rw [(logisticSlope_derivative t).deriv]
  exact logisticSlope_derivative_neg (by simpa using ht)

#print axioms logistic_derivative
#print axioms logit_logistic
#print axioms logistic_logit
#print axioms logisticSlope_strictAnti
end
end BDRS.BalancedForce
