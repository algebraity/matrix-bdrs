import ComparisonAlgebra
import SoftplusPotential
import BudgetCalculus

namespace BDRS.BalancedForce
noncomputable section
set_option maxHeartbeats 0

lemma logistic_log {x : ℝ} (hx : 0<x) : logistic (Real.log x)=x/(1+x) := by
  unfold logistic
  rw [Real.exp_log hx]

lemma logisticSlope_log {x : ℝ} (hx : 0<x) :
    logisticSlope (Real.log x)=x/(1+x)^2 := by
  unfold logisticSlope
  rw [logistic_log hx]
  field_simp [ne_of_gt (show 0<1+x by linarith)]
  <;>ring

lemma ell_comparisonX (a H : ℝ) : ell a H=Real.log (comparisonX a (Real.exp H)) := rfl

lemma second_probability_comparison {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    secondProbability a H (ell a H)=
      comparisonY a (Real.exp H)/(1+comparisonY a (Real.exp H)) := by
  let R:=Real.exp H
  let x:=comparisonX a R
  let y:=comparisonY a R
  have hR : 1<R :=by dsimp [R];simpa using Real.exp_lt_exp.2 hH
  have hx : 0<x :=lt_trans zero_lt_one (comparisonX_bounds ha ha1 hR).1
  have hy : 0<y :=lt_trans (lt_trans zero_lt_one hR) (comparisonY_gt ha hR)
  change (logistic H-a*logistic (Real.log x))/(1-a)=y/(1+y)
  rw [logistic_log hx]
  unfold logistic
  change (R/(1+R)-a*(x/(1+x)))/(1-a)=y/(1+y)
  field_simp [ne_of_gt (sub_pos.2 ha1),ne_of_gt (show 0<1+R by linarith),
    ne_of_gt (show 0<1+x by linarith),ne_of_gt (show 0<1+y by linarith)]
  <;>dsimp [x,y,comparisonX,comparisonY]
  <;>ring

lemma feasible_comparison {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    Feasible a H (ell a H) := by
  have hR : 1<Real.exp H :=by simpa using Real.exp_lt_exp.2 hH
  have hy : 0<comparisonY a (Real.exp H) :=
    lt_trans (lt_trans zero_lt_one hR) (comparisonY_gt ha hR)
  unfold Feasible
  rw [second_probability_comparison ha ha1 hH]
  exact ⟨div_pos hy (by linarith),(div_lt_one (by linarith)).2 (by linarith)⟩

lemma second_comparison {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    secondLogit a H (ell a H)=Real.log (comparisonY a (Real.exp H)) := by
  have hR : 1<Real.exp H :=by simpa using Real.exp_lt_exp.2 hH
  have hy : 0<comparisonY a (Real.exp H) :=
    lt_trans (lt_trans zero_lt_one hR) (comparisonY_gt ha hR)
  unfold secondLogit
  rw [second_probability_comparison ha ha1 hH,←logistic_log hy,logit_logistic]

lemma inverseSlope_comparison {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    inverseSlope a H (ell a H)=comparisonA a (Real.exp H)/comparisonZ a (Real.exp H) := by
  let R:=Real.exp H
  let x:=comparisonX a R
  let y:=comparisonY a R
  have hR : 1<R :=by dsimp [R];simpa using Real.exp_lt_exp.2 hH
  have hx : 0<x :=lt_trans zero_lt_one (comparisonX_bounds ha ha1 hR).1
  have hy : 0<y :=lt_trans (lt_trans zero_lt_one hR) (comparisonY_gt ha hR)
  unfold inverseSlope
  rw [second_comparison ha ha1 hH,ell_comparisonX]
  change a*logisticSlope (Real.log x)/((1-a)*logisticSlope (Real.log y))=
    (a*(R+1)^2/(4*(1-a)))/(y/x)
  rw [logisticSlope_log hx,logisticSlope_log hy]
  field_simp [ne_of_gt (sub_pos.2 ha1),ne_of_gt hx,ne_of_gt hy,
    ne_of_gt (show 0<1+x by linarith),ne_of_gt (show 0<1+y by linarith)]
  <;>dsimp [x,y,comparisonX,comparisonY]
  <;>ring

lemma separation_comparison {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    separation a H (ell a H)=Real.log (comparisonZ a (Real.exp H)) := by
  have hR : 1<Real.exp H :=by simpa using Real.exp_lt_exp.2 hH
  have hx : 0<comparisonX a (Real.exp H) :=lt_trans zero_lt_one (comparisonX_bounds ha ha1 hR).1
  have hy : 0<comparisonY a (Real.exp H) :=
    lt_trans (lt_trans zero_lt_one hR) (comparisonY_gt ha hR)
  unfold separation
  rw [second_comparison ha ha1 hH,ell_comparisonX]
  exact (Real.log_div (ne_of_gt hy) (ne_of_gt hx)).symm

lemma stationary_comparison_neg {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    stationary a H (ell a H)<0 := by
  have hR : 1<Real.exp H :=by simpa using Real.exp_lt_exp.2 hH
  have hh:=comparison_log_budget ha ha1 hR
  rw [Real.log_exp] at hh
  unfold stationary
  rw [separation_comparison ha ha1 hH,inverseSlope_comparison ha ha1 hH]
  nlinarith

#print axioms second_probability_comparison
#print axioms feasible_comparison
#print axioms inverseSlope_comparison
#print axioms stationary_comparison_neg
end
end BDRS.BalancedForce
