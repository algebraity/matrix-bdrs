import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic

namespace BDRS.PairedColumnSynchronization
open Set
noncomputable section
set_option maxHeartbeats 400000

def pairKappa (a : ℝ) : ℝ := |a-1|/(a+1)

def halfLog (a t : ℝ) : ℝ :=
  Real.log (1+a*Real.exp t)-Real.log (a+Real.exp t)

def halfLogDenominator (a t : ℝ) : ℝ :=
  a*(Real.exp t+Real.exp (-t))+a^2+1

def halfLogDerivative (a t : ℝ) : ℝ := (a^2-1)/halfLogDenominator a t

lemma pairKappa_nonneg {a : ℝ} (ha : 0<a) : 0≤pairKappa a :=
  div_nonneg (abs_nonneg _) (by linarith)

lemma halfLog_zero (a : ℝ) : halfLog a 0=0 := by
  simp [halfLog,add_comm]

lemma halfLogDenominator_pos {a : ℝ} (ha : 0<a) (t : ℝ) :
    0<halfLogDenominator a t := by
  unfold halfLogDenominator
  positivity

lemma halfLogDenominator_factor (a t : ℝ) :
    halfLogDenominator a t=
      ((1+a*Real.exp t)*(a+Real.exp t))/Real.exp t := by
  have hx : 0<Real.exp t := Real.exp_pos t
  unfold halfLogDenominator
  rw [Real.exp_neg]
  field_simp [ne_of_gt hx]
  ring

lemma hasDerivAt_halfLog {a : ℝ} (ha : 0<a) (t : ℝ) :
    HasDerivAt (halfLog a) (halfLogDerivative a t) t := by
  have hx : 0<Real.exp t := Real.exp_pos t
  have hA : 0<1+a*Real.exp t := by positivity
  have hB : 0<a+Real.exp t := add_pos ha hx
  have hN := ((hasDerivAt_const t (1 : ℝ)).add
    ((Real.hasDerivAt_exp t).const_mul a)).log (ne_of_gt hA)
  have hD := ((hasDerivAt_const t a).add
    (Real.hasDerivAt_exp t)).log (ne_of_gt hB)
  have hraw : HasDerivAt (halfLog a)
      (a*Real.exp t/(1+a*Real.exp t)-Real.exp t/(a+Real.exp t)) t := by
    convert hN.sub hD using 1 <;> try rfl
    change a*Real.exp t/(1+a*Real.exp t)-Real.exp t/(a+Real.exp t)=
      (0+a*Real.exp t)/(1+a*Real.exp t)-(0+Real.exp t)/(a+Real.exp t)
    ring
  have heq : a*Real.exp t/(1+a*Real.exp t)-Real.exp t/(a+Real.exp t)=
      halfLogDerivative a t := by
    unfold halfLogDerivative
    rw [halfLogDenominator_factor a]
    field_simp [ne_of_gt hx,ne_of_gt hA,ne_of_gt hB]
    ring
  rw [heq] at hraw
  exact hraw

lemma halfLogDenominator_lower {a : ℝ} (ha : 0<a) (t : ℝ) :
    (a+1)^2≤halfLogDenominator a t := by
  have hx : 0<Real.exp t := Real.exp_pos t
  have hsum : 2≤Real.exp t+Real.exp (-t) := by
    rw [Real.exp_neg]
    have heq : Real.exp t+(Real.exp t)⁻¹=((Real.exp t)^2+1)/Real.exp t := by
      field_simp [ne_of_gt hx]
    rw [heq]
    apply (le_div_iff₀ hx).2
    nlinarith [sq_nonneg (Real.exp t-1)]
  have hm := mul_le_mul_of_nonneg_left hsum ha.le
  unfold halfLogDenominator
  nlinarith

lemma abs_halfLog_derivative_le {a : ℝ} (ha : 0<a) (t : ℝ) :
    |halfLogDerivative a t|≤pairKappa a := by
  have hp : 0<a+1 := by linarith
  rw [halfLogDerivative,abs_div,abs_of_pos (halfLogDenominator_pos ha t)]
  calc
    |a^2-1|/halfLogDenominator a t≤|a^2-1|/(a+1)^2 :=
      div_le_div_of_nonneg_left (abs_nonneg _) (sq_pos_of_pos hp)
        (halfLogDenominator_lower ha t)
    _ =pairKappa a := by
      have hfactor : a^2-1=(a-1)*(a+1) := by ring
      rw [hfactor,abs_mul,abs_of_pos hp]
      unfold pairKappa
      field_simp [ne_of_gt hp]

lemma abs_halfLog_sub_le {a : ℝ} (ha : 0<a) (s t : ℝ) :
    |halfLog a t-halfLog a s|≤pairKappa a*|t-s| := by
  have hh := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
    (f:=halfLog a) (f':=halfLogDerivative a) (s:=Set.univ) (x:=s) (y:=t)
    (fun u _=>(hasDerivAt_halfLog ha u).hasDerivWithinAt)
    (fun u _=>by simpa only [Real.norm_eq_abs] using abs_halfLog_derivative_le ha u)
    (convex_univ : Convex ℝ (Set.univ : Set ℝ)) (Set.mem_univ s) (Set.mem_univ t)
  simpa only [Real.norm_eq_abs] using hh

theorem abs_halfLog_le {a : ℝ} (ha : 0<a) (t : ℝ) :
    |halfLog a t|≤pairKappa a*|t| := by
  simpa only [halfLog_zero,sub_zero] using abs_halfLog_sub_le ha 0 t

lemma halfLog_log {a R : ℝ} (ha : 0<a) (hR : 0<R) :
    halfLog a (Real.log R)=Real.log ((1+a*R)/(a+R)) := by
  unfold halfLog
  rw [Real.exp_log hR,Real.log_div (by positivity) (ne_of_gt (add_pos ha hR))]

/-- Adding the SAME nonnegative background damps an absolute log ratio.
Neither half response is assumed increasing. -/
theorem log_ratio_common_add_bound {X Y w : ℝ} (hX : 0<X) (hY : 0<Y)
    (hw : 0≤w) :
    |Real.log ((X+w)/(Y+w))|≤|Real.log (X/Y)| := by
  have hXw : 0<X+w := add_pos_of_pos_of_nonneg hX hw
  have hYw : 0<Y+w := add_pos_of_pos_of_nonneg hY hw
  have hraw : 0<X/Y := div_pos hX hY
  have hnew : 0<(X+w)/(Y+w) := div_pos hXw hYw
  rcases le_total X Y with hXY|hYX
  · have hratio : X/Y≤(X+w)/(Y+w) := by
      apply (div_le_div_iff₀ hY hYw).2
      nlinarith [mul_le_mul_of_nonneg_right hXY hw]
    have hraw1 : X/Y≤1 := (div_le_one₀ hY).2 hXY
    have hnew1 : (X+w)/(Y+w)≤1 := (div_le_one₀ hYw).2 (by linarith)
    have hlograw : Real.log (X/Y)≤0 := by
      simpa only [Real.log_one] using Real.log_le_log hraw hraw1
    have hlognew : Real.log ((X+w)/(Y+w))≤0 := by
      simpa only [Real.log_one] using Real.log_le_log hnew hnew1
    have hlog := Real.log_le_log hraw hratio
    rw [abs_of_nonpos hlognew,abs_of_nonpos hlograw]
    linarith
  · have hratio : (X+w)/(Y+w)≤X/Y := by
      apply (div_le_div_iff₀ hYw hY).2
      nlinarith [mul_le_mul_of_nonneg_right hYX hw]
    have hraw1 : 1≤X/Y := (one_le_div₀ hY).2 hYX
    have hnew1 : 1≤(X+w)/(Y+w) := (one_le_div₀ hYw).2 (by linarith)
    have hlograw : 0≤Real.log (X/Y) := Real.log_nonneg hraw1
    have hlognew : 0≤Real.log ((X+w)/(Y+w)) := Real.log_nonneg hnew1
    have hlog := Real.log_le_log hnew hratio
    rw [abs_of_nonneg hlognew,abs_of_nonneg hlograw]
    exact hlog

#print axioms hasDerivAt_halfLog
#print axioms abs_halfLog_derivative_le
#print axioms abs_halfLog_sub_le
#print axioms abs_halfLog_le
#print axioms halfLog_log
#print axioms log_ratio_common_add_bound
end
end BDRS.PairedColumnSynchronization
