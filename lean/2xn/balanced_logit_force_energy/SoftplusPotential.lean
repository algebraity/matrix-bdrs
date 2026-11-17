import LogisticBasics
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

namespace BDRS.BalancedForce
open scoped Interval
noncomputable section
set_option maxHeartbeats 0

def ell (a r : ℝ) : ℝ := Real.log (1-a+a*Real.exp r)
def J (a D : ℝ) : ℝ := ∫ r in (0:ℝ)..D,ell a r

lemma ell_den_pos {a : ℝ} (ha : 0<a) (ha1 : a<1) (r : ℝ) :
    0<1-a+a*Real.exp r := add_pos (sub_pos.2 ha1) (mul_pos ha (Real.exp_pos r))

lemma ell_derivative {a : ℝ} (ha : 0<a) (ha1 : a<1) (r : ℝ) :
    HasDerivAt (ell a) (logistic (logit a+r)) r := by
  have hh:=(((Real.hasDerivAt_exp r).const_mul a).const_add (1-a)).log
    (ne_of_gt (ell_den_pos ha ha1 r))
  convert hh using 1
  · rfl
  · unfold logistic
    rw [Real.exp_add,exp_logit ha ha1]
    field_simp [ne_of_gt (ell_den_pos ha ha1 r),ne_of_gt (sub_pos.2 ha1)]
    <;>ring

lemma ell_continuous {a : ℝ} (ha : 0<a) (ha1 : a<1) : Continuous (ell a) :=
  continuous_iff_continuousAt.2 (fun r=>(ell_derivative ha ha1 r).continuousAt)

lemma ell_zero (a : ℝ) : ell a 0=0 := by simp [ell]

lemma ell_pos_lt {a H : ℝ} (ha : 0<a) (ha1 : a<1) (hH : 0<H) :
    0<ell a H ∧ ell a H<H := by
  have he : 1<Real.exp H := by simpa using Real.exp_lt_exp.2 hH
  have hden : 1<1-a+a*Real.exp H := by nlinarith
  have hhi : 1-a+a*Real.exp H<Real.exp H := by nlinarith
  constructor
  · exact Real.log_pos hden
  · have hh:=Real.log_lt_log (ell_den_pos ha ha1 H) hhi
    simpa [ell] using hh

lemma ell_nonneg {a D : ℝ} (ha : 0<a) (ha1 : a<1) (hD : 0≤D) :
    0≤ell a D := by
  rcases eq_or_lt_of_le hD with h|h
  · rw [←h,ell_zero]
  · exact (ell_pos_lt ha ha1 h).1.le

lemma J_zero (a : ℝ) : J a 0=0 := by simp [J]

lemma J_derivative {a : ℝ} (ha : 0<a) (ha1 : a<1) (D : ℝ) :
    HasDerivAt (J a) (ell a D) D :=
  ((ell_continuous ha ha1).integral_hasStrictDerivAt 0 D).hasDerivAt

lemma J_continuous {a : ℝ} (ha : 0<a) (ha1 : a<1) : Continuous (J a) :=
  continuous_iff_continuousAt.2 (fun D=>(J_derivative ha ha1 D).continuousAt)

lemma J_nonneg {a D : ℝ} (ha : 0<a) (ha1 : a<1) (hD : 0≤D) :
    0≤J a D := by
  exact intervalIntegral.integral_nonneg hD
    (fun r hr=>ell_nonneg ha ha1 hr.1)

#print axioms ell_derivative
#print axioms J_derivative
#print axioms J_nonneg
end
end BDRS.BalancedForce
