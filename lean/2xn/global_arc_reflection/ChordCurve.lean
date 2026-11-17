import ChordTP2Moments
import CorrelationDiagonal

namespace BDRS.GlobalArc
open Set
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def columnLog (w : ℝ) (j : J) : ℝ :=Real.log (P.L (Real.exp w-1) j)
def centeredLog (w : ℝ) (j : J) : ℝ :=P.columnLog w j-average P.c (P.columnLog w)
def columnCurve (q : ℝ) (j : J) : ℝ :=P.centeredLog (P.arcIso.symm q) j
def unitTangent (q : ℝ) (j : J) : ℝ :=
  (P.endpointCell (P.arcIso.symm q) j-P.endpointMean (P.arcIso.symm q))/P.speed (P.arcIso.symm q)
def tangentKernel (q r : ℝ) : ℝ :=∑ j,P.c j*P.unitTangent q j*P.unitTangent r j

lemma columnLog_derivative (w : ℝ) (j : J) :
    HasDerivAt (fun u=>P.columnLog u j) (P.endpointCell w j) w :=by
  have hd:=((((Real.hasDerivAt_exp w).sub_const 1).const_mul (P.beta j)).const_add 1).log
    (ne_of_gt (P.L_pos (P.exp_domain w) j))
  convert hd using 1
  · rfl
  · unfold endpointCell u L
    ring

lemma centeredLog_derivative (w : ℝ) (j : J) :
    HasDerivAt (fun u=>P.centeredLog u j)
      (P.endpointCell w j-P.endpointMean w) w :=by
  have hsum : HasDerivAt (fun u=>average P.c (P.columnLog u))
      (P.endpointMean w) w :=by
    exact HasDerivAt.fun_sum (fun i _=>(P.columnLog_derivative w i).const_mul (P.c i))
  exact (P.columnLog_derivative w j).sub hsum

lemma columnCurve_derivative (q : ℝ) (j : J) :
    HasDerivAt (fun r=>P.columnCurve r j) (P.unitTangent q j) q :=by
  have hh:=(P.centeredLog_derivative (P.arcIso.symm q) j).comp q (P.arcIso_inverse_derivative q)
  convert hh using 1
  · rfl
  · unfold unitTangent
    ring

lemma columnCurve_continuous (j : J) : Continuous (fun q=>P.columnCurve q j) :=
  continuous_iff_continuousAt.2 (fun q=>(P.columnCurve_derivative q j).continuousAt)

lemma unitTangent_continuous (j : J) : Continuous (fun q=>P.unitTangent q j) :=by
  have hc : Continuous (fun w=>P.endpointCell w j) :=
    continuous_iff_continuousAt.2 (fun w=>(P.endpointCell_derivative w j).continuousAt)
  have hp : Continuous P.endpointMean :=
    continuous_iff_continuousAt.2 (fun w=>(P.endpointMean_derivative w).continuousAt)
  exact ((hc.comp P.arcIso.symm.continuous).sub (hp.comp P.arcIso.symm.continuous)).div
    (P.speed_continuous.comp P.arcIso.symm.continuous) (fun q=>ne_of_gt (P.speed_pos _))

lemma tangentKernel_correlation (q r : ℝ) :
    P.tangentKernel q r=P.correlation (P.arcIso.symm q) (P.arcIso.symm r) :=by
  unfold tangentKernel unitTangent correlation endpointCov
  rw [covariance_centered P.mass,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j _
  change P.c j*((P.endpointCell (P.arcIso.symm q) j-P.endpointMean (P.arcIso.symm q))/
      P.speed (P.arcIso.symm q))*
      ((P.endpointCell (P.arcIso.symm r) j-P.endpointMean (P.arcIso.symm r))/P.speed (P.arcIso.symm r))=_
  field_simp [ne_of_gt (P.speed_pos (P.arcIso.symm q)),ne_of_gt (P.speed_pos (P.arcIso.symm r))]
  rfl

lemma tangentKernel_pos (q r : ℝ) : 0<P.tangentKernel q r :=by
  rw [P.tangentKernel_correlation]
  exact P.correlation_pos _ _

lemma tangentKernel_le_one (q r : ℝ) : P.tangentKernel q r≤1 :=by
  rw [P.tangentKernel_correlation]
  exact P.correlation_le_one _ _

lemma tangentKernel_self (q : ℝ) : P.tangentKernel q q=1 :=by
  rw [P.tangentKernel_correlation,P.correlation_self]

lemma tangentKernel_symm (q r : ℝ) : P.tangentKernel q r=P.tangentKernel r q :=by
  unfold tangentKernel
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma tangentKernel_continuous : Continuous (fun p : ℝ × ℝ=>P.tangentKernel p.1 p.2) :=by
  apply continuous_finset_sum
  intro j _
  exact (continuous_const.mul ((P.unitTangent_continuous j).comp continuous_fst)).mul
    ((P.unitTangent_continuous j).comp continuous_snd)

theorem tangentKernel_tp2 {q1 q2 r1 r2 : ℝ} (hq : q1≤q2) (hr : r1≤r2) :
    P.tangentKernel q1 r2*P.tangentKernel q2 r1≤P.tangentKernel q1 r1*P.tangentKernel q2 r2 :=by
  simp_rw [P.tangentKernel_correlation]
  exact P.correlation_tp2 (P.arcIso.symm.monotone hq) (P.arcIso.symm.monotone hr)

lemma tangentKernel_between (base y z : ℝ) (hz : z∈uIcc base y) :
    P.tangentKernel base y≤P.tangentKernel base z :=by
  have hz' : P.arcIso.symm z∈uIcc (P.arcIso.symm base) (P.arcIso.symm y) :=by
    rcases le_total base y with hy|hy
    · rw [uIcc_of_le hy] at hz
      rw [uIcc_of_le (P.arcIso.symm.monotone hy)]
      exact ⟨P.arcIso.symm.monotone hz.1,P.arcIso.symm.monotone hz.2⟩
    · rw [uIcc_of_ge hy] at hz
      rw [uIcc_of_ge (P.arcIso.symm.monotone hy)]
      exact ⟨P.arcIso.symm.monotone hz.1,P.arcIso.symm.monotone hz.2⟩
  rw [P.tangentKernel_correlation,P.tangentKernel_correlation]
  exact P.correlation_between _ _ _ hz'

lemma columnCurve_endpoint_difference (q : ℝ) :
    P.columnCurve q P.oneIndex-P.columnCurve q P.zeroIndex=P.arcIso.symm q :=by
  unfold columnCurve centeredLog columnLog
  simp only [P.L_one,P.L_zero,Real.log_one]
  have he : 1+(Real.exp (P.arcIso.symm q)-1)=Real.exp (P.arcIso.symm q) :=by ring
  rw [he,Real.log_exp]
  ring

theorem columnCurve_injective : Function.Injective P.columnCurve :=by
  intro q r heq
  have hone:=congrFun heq P.oneIndex
  have hzero:=congrFun heq P.zeroIndex
  apply P.arcIso.symm.injective
  rw [←P.columnCurve_endpoint_difference q,←P.columnCurve_endpoint_difference r,hone,hzero]

lemma actual_lag_kernel_bound (q r : ℝ) :
    -deriv (P.reflection q) r≤P.tangentKernel (P.reflection q r) r :=by
  rw [P.tangentKernel_correlation]
  exact P.reflection_lag_correlation q r

lemma actual_diagonal_kernel_bound (R : RowParameters) (q : ℝ) :
    P.arcSlope R q*P.tangentKernel q (P.arcDiagonal R q)≤R.correlationRate :=by
  rw [P.tangentKernel_correlation]
  have hi : P.arcIso.symm (P.arcDiagonal R q)=P.diagonalW R (P.arcIso.symm q) :=
    P.arcIso.symm_apply_apply _
  rw [hi]
  exact P.arcSlope_correlation_bound R q

#print axioms columnCurve_derivative
#print axioms tangentKernel_correlation
#print axioms tangentKernel_tp2
#print axioms columnCurve_injective
#print axioms actual_diagonal_kernel_bound
end Model
end
end BDRS.GlobalArc
