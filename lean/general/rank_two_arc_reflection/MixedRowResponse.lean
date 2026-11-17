import MixedRows
import MixedArcResponse

namespace BDRS.RankTwoArc
open BDRS.GlobalArc Set
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
namespace Rows
variable (R : Rows I)

def tiltDen (z : ℝ) (i : I) : ℝ:=1+R.lambda i*z
def H (z : ℝ) : ℝ:=∑ i,R.r i/R.tiltDen z i
def Jout (z : ℝ) : ℝ:=∑ i,R.r i*(1+R.lambda i)/R.tiltDen z i
def tiltMoment (z : ℝ) (n : ℕ) : ℝ:=
  BDRS.ConditionalMoments.moment (fun i=>R.r i/(R.tiltDen z i)^2) R.lambda n
def rowTilt (z : ℝ) : ℝ:=(R.tiltMoment z 1+R.tiltMoment z 2)/R.Jout z-R.tiltMoment z 1/R.H z
def chi (z : ℝ) : ℝ:=z*(1-z)*R.rowTilt z
def response (z : ℝ) : ℝ:=Real.log (R.Jout z)-Real.log (R.H z)
def rate : ℝ:=R.lambdaMax/(1+R.lambdaMax)

lemma tiltDen_pos {z : ℝ} (hz : 0≤z) (i : I) : 0<R.tiltDen z i :=by
  dsimp [tiltDen]
  nlinarith [mul_nonneg (R.lambda_nonneg i) hz]
lemma H_pos {z : ℝ} (hz : 0≤z) : 0<R.H z :=
  Finset.sum_pos (fun i _=>div_pos (R.r_pos i) (R.tiltDen_pos hz i)) Finset.univ_nonempty
lemma Jout_pos {z : ℝ} (hz : 0≤z) : 0<R.Jout z :=
  Finset.sum_pos (fun i _=>div_pos (mul_pos (R.r_pos i) (by linarith [R.lambda_nonneg i]))
    (R.tiltDen_pos hz i)) Finset.univ_nonempty

lemma H_moments {z : ℝ} (hz : 0≤z) : R.H z=R.tiltMoment z 0+z*R.tiltMoment z 1 :=by
  unfold H tiltMoment BDRS.ConditionalMoments.moment
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [pow_zero,pow_one,mul_one]
  have hn:=ne_of_gt (R.tiltDen_pos hz i)
  dsimp [tiltDen] at hn ⊢
  field_simp [hn]
  <;>ring

lemma Jout_moments {z : ℝ} (hz : 0≤z) :
    R.Jout z=R.tiltMoment z 0+(1+z)*R.tiltMoment z 1+z*R.tiltMoment z 2 :=by
  unfold Jout tiltMoment BDRS.ConditionalMoments.moment
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [pow_zero,pow_one,mul_one]
  have hn:=ne_of_gt (R.tiltDen_pos hz i)
  dsimp [tiltDen] at hn ⊢
  field_simp [hn]
  <;>ring

lemma H_derivative {z : ℝ} (hz : 0≤z) : HasDerivAt R.H (-R.tiltMoment z 1) z :=by
  have hh : HasDerivAt R.H (∑ i,-(R.r i*R.lambda i/(R.tiltDen z i)^2)) z :=by
    apply HasDerivAt.fun_sum
    intro i _
    have hd : HasDerivAt (fun s=>R.tiltDen s i) (R.lambda i) z :=by
      convert ((hasDerivAt_id z).const_mul (R.lambda i)).const_add 1 using 1
      <;>simp [tiltDen,mul_comm]
    convert (hasDerivAt_const z (R.r i)).div hd (ne_of_gt (R.tiltDen_pos hz i)) using 1
    ring
  convert hh using 1
  unfold tiltMoment BDRS.ConditionalMoments.moment
  rw [←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [pow_one]
  ring

lemma Jout_derivative {z : ℝ} (hz : 0≤z) :
    HasDerivAt R.Jout (-(R.tiltMoment z 1+R.tiltMoment z 2)) z :=by
  have hh : HasDerivAt R.Jout (∑ i,-(R.r i*(1+R.lambda i)*R.lambda i/(R.tiltDen z i)^2)) z :=by
    apply HasDerivAt.fun_sum
    intro i _
    have hd : HasDerivAt (fun s=>R.tiltDen s i) (R.lambda i) z :=by
      convert ((hasDerivAt_id z).const_mul (R.lambda i)).const_add 1 using 1
      <;>simp [tiltDen,mul_comm]
    convert (hasDerivAt_const z (R.r i*(1+R.lambda i))).div hd (ne_of_gt (R.tiltDen_pos hz i)) using 1
    ring
  convert hh using 1
  unfold tiltMoment BDRS.ConditionalMoments.moment
  rw [←Finset.sum_add_distrib,←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [pow_one]
  ring

lemma tiltMinor_pos {z : ℝ} (hz : 0≤z) :
    0<R.tiltMoment z 0*R.tiltMoment z 2-(R.tiltMoment z 1)^2 :=by
  have hh:=BDRS.ConditionalMoments.minor_pos (k:=R.lambda)
    (fun i=>div_pos (R.r_pos i) (sq_pos_of_pos (R.tiltDen_pos hz i)))
    ⟨R.pureA,R.pureB,by rw [R.lambda_pureA,R.lambda_pureB];exact ne_of_lt R.lambdaMax_pos⟩
  simpa only [BDRS.ConditionalMoments.minor,zero_add,tiltMoment] using hh

lemma rowTilt_identity {z : ℝ} (hz : 0≤z) :
    R.rowTilt z=(R.tiltMoment z 0*R.tiltMoment z 2-(R.tiltMoment z 1)^2)/(R.H z*R.Jout z) :=by
  unfold rowTilt
  field_simp [ne_of_gt (R.H_pos hz),ne_of_gt (R.Jout_pos hz)]
  rw [R.H_moments hz,R.Jout_moments hz]
  ring

lemma rowTilt_pos {z : ℝ} (hz : 0≤z) : 0<R.rowTilt z :=by
  rw [R.rowTilt_identity hz]
  exact div_pos (R.tiltMinor_pos hz) (mul_pos (R.H_pos hz) (R.Jout_pos hz))

lemma tiltMoment_one_nonneg {z : ℝ} (hz : 0≤z) : 0≤R.tiltMoment z 1 :=by
  apply Finset.sum_nonneg
  intro i _
  exact mul_nonneg (div_pos (R.r_pos i) (sq_pos_of_pos (R.tiltDen_pos hz i))).le
    (by simpa using R.lambda_nonneg i)

lemma rowTilt_bound {z : ℝ} (hz : 0≤z) :
    R.rowTilt z≤R.lambdaMax/(1+R.lambdaMax*z) :=by
  let cap:=R.lambdaMax/(1+R.lambdaMax*z)
  have hd : 0<1+R.lambdaMax*z :=by nlinarith [mul_nonneg R.lambdaMax_pos.le hz]
  have hu (i : I) : R.lambda i/R.tiltDen z i≤cap :=by
    apply (div_le_div_iff₀ (R.tiltDen_pos hz i) hd).2
    dsimp [tiltDen]
    nlinarith [R.lambda_le i]
  have hsum : R.tiltMoment z 1+R.tiltMoment z 2≤cap*R.Jout z :=by
    unfold tiltMoment BDRS.ConditionalMoments.moment Jout
    rw [←Finset.sum_add_distrib,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have hw : 0≤R.r i*(1+R.lambda i)/R.tiltDen z i :=
      (div_pos (mul_pos (R.r_pos i) (by linarith [R.lambda_nonneg i])) (R.tiltDen_pos hz i)).le
    have hh:=mul_le_mul_of_nonneg_left (hu i) hw
    simp only [pow_one]
    convert hh using 1 <;>ring
  have hb : (R.tiltMoment z 1+R.tiltMoment z 2)/R.Jout z≤cap :=
    (div_le_iff₀ (R.Jout_pos hz)).2 hsum
  have hn:=div_nonneg (R.tiltMoment_one_nonneg hz) (R.H_pos hz).le
  change (R.tiltMoment z 1+R.tiltMoment z 2)/R.Jout z-R.tiltMoment z 1/R.H z≤cap
  linarith

lemma rate_bounds : 0<R.rate ∧ R.rate<1 :=by
  have hL:=R.lambdaMax_pos
  constructor
  · exact div_pos hL (by linarith)
  · exact (div_lt_one (by linarith : 0<1+R.lambdaMax)).2 (by linarith)

lemma chi_pos {z : ℝ} (hz : 0<z) (hz1 : z<1) : 0<R.chi z :=
  mul_pos (mul_pos hz (sub_pos.2 hz1)) (R.rowTilt_pos hz.le)

lemma chi_bound {z : ℝ} (hz : 0<z) (hz1 : z<1) : R.chi z≤R.rate :=by
  have hd : 0<1+R.lambdaMax*z :=by nlinarith [mul_pos R.lambdaMax_pos hz]
  have hc : 0<R.lambdaMax/(1+R.lambdaMax*z) :=div_pos R.lambdaMax_pos hd
  have hh:=mul_le_mul_of_nonneg_left (R.rowTilt_bound hz.le) (mul_pos hz (sub_pos.2 hz1)).le
  have h1 : z*(1-z)*(R.lambdaMax/(1+R.lambdaMax*z))≤z*(R.lambdaMax/(1+R.lambdaMax*z)) :=by
    nlinarith [mul_pos hz hc]
  have h2 : z*(R.lambdaMax/(1+R.lambdaMax*z))≤R.rate :=by
    rw [←mul_div_assoc]
    apply (div_le_div_iff₀ hd (by linarith [R.lambdaMax_pos] : 0<1+R.lambdaMax)).2
    nlinarith [mul_pos R.lambdaMax_pos (sub_pos.2 hz1)]
  exact hh.trans (h1.trans h2)

lemma response_derivative {z : ℝ} (hz : 0<z) (hz1 : z<1) :
    HasDerivAt R.response (-(R.chi z)/(z*(1-z))) z :=by
  have hh:=((R.Jout_derivative hz.le).log (ne_of_gt (R.Jout_pos hz.le))).sub
    ((R.H_derivative hz.le).log (ne_of_gt (R.H_pos hz.le)))
  convert hh using 1
  · rfl
  · unfold chi rowTilt
    field_simp [ne_of_gt hz,ne_of_gt (sub_pos.2 hz1)]
    <;>ring

lemma response_bounds {z : ℝ} (hz : 0<z) (hz1 : z<1) :
    0<R.response z ∧ R.response z≤Real.log (1+R.lambdaMax) :=by
  have hH:=R.H_pos hz.le
  have hJ:=R.Jout_pos hz.le
  have hdiff : R.Jout z-R.H z=∑ i,R.r i*R.lambda i/R.tiltDen z i :=by
    unfold Jout H
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  have hpositive : 0<R.Jout z-R.H z :=by
    rw [hdiff]
    apply Finset.sum_pos'
    · intro i _
      exact div_nonneg (mul_nonneg (R.r_pos i).le (R.lambda_nonneg i)) (R.tiltDen_pos hz.le i).le
    · refine ⟨R.pureB,Finset.mem_univ _,?_⟩
      rw [R.lambda_pureB]
      exact div_pos (mul_pos (R.r_pos _) R.lambdaMax_pos) (R.tiltDen_pos hz.le _)
  have hbound : R.Jout z≤(1+R.lambdaMax)*R.H z :=by
    unfold Jout H
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have hh:=mul_le_mul_of_nonneg_left (R.lambda_le i) (R.r_pos i).le
    rw [←mul_div_assoc]
    exact div_le_div_of_nonneg_right (by nlinarith) (R.tiltDen_pos hz.le i).le
  have he : R.response z=Real.log (R.Jout z/R.H z) :=by
    rw [Real.log_div (ne_of_gt hJ) (ne_of_gt hH)]
    rfl
  rw [he]
  constructor
  · exact Real.log_pos ((one_lt_div hH).2 (by linarith))
  · exact Real.log_le_log (div_pos hJ hH) ((div_le_iff₀ hH).2 hbound)

def toResponse : Response where
  value:=R.response
  chi:=R.chi
  correlationRate:=R.rate
  upper:=Real.log (1+R.lambdaMax)
  correlationRate_pos:=R.rate_bounds.1
  correlationRate_lt_one:=R.rate_bounds.2
  chi_pos:=R.chi_pos
  chi_bound:=R.chi_bound
  value_bounds:=R.response_bounds
  value_derivative:=R.response_derivative

lemma den_at_mean {z : ℝ} (hz : 0≤z) (i : I) :
    R.den (R.low+R.width*z) i=R.base i*R.tiltDen z i :=by
  dsimp [den,base,tiltDen,lambda]
  have hb:=ne_of_gt (R.base_pos i)
  dsimp [base] at hb
  have hb' : R.A i+R.B i*R.low≠0 :=by simpa only [mul_comm (R.low) (R.B i)] using hb
  field_simp [hb,hb']
  <;>ring

lemma H_physical {z : ℝ} (hz : 0≤z) :
    R.H z=R.U (R.low+R.width*z)+R.low*R.V (R.low+R.width*z) :=by
  unfold H U V
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [R.den_at_mean hz]
  have hb:=ne_of_gt (R.base_pos i)
  have hd:=ne_of_gt (R.tiltDen_pos hz i)
  field_simp [hb,hd] <;> dsimp [base] <;> ring

lemma Jout_physical {z : ℝ} (hz : 0≤z) :
    R.Jout z=R.U (R.low+R.width*z)+(R.low+R.width)*R.V (R.low+R.width*z) :=by
  unfold Jout U V
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [R.den_at_mean hz]
  have hb:=ne_of_gt (R.base_pos i)
  have hd:=ne_of_gt (R.tiltDen_pos hz i)
  unfold lambda
  field_simp [hb,hd]
  dsimp [base]
  ring

/-- Literal mixed physical endpoint response; the pure rho/m response is not substituted. -/
lemma response_physical {z : ℝ} (hz : 0<z) (hz1 : z<1) :
    R.response z=Real.log ((1+(R.low+R.width)*R.phi (R.low+R.width*z))/
      (1+R.low*R.phi (R.low+R.width*z))) :=by
  have hm : 0<R.low+R.width*z :=add_pos R.low_pos (mul_pos R.width_pos hz)
  have hu:=R.U_pos hm
  have hv:=R.phi_pos hm
  have he : R.Jout z/R.H z=(1+(R.low+R.width)*R.phi (R.low+R.width*z))/
      (1+R.low*R.phi (R.low+R.width*z)) :=by
    rw [R.H_physical hz.le,R.Jout_physical hz.le]
    unfold phi
    have hden : 0<R.U (R.low+R.width*z)+R.low*R.V (R.low+R.width*z) :=
      add_pos hu (mul_pos R.low_pos (R.V_pos hm))
    field_simp [ne_of_gt hu,ne_of_gt hden]
    <;>ring
  rw [←he,Real.log_div (ne_of_gt (R.Jout_pos hz.le)) (ne_of_gt (R.H_pos hz.le))]
  rfl

#print axioms rowTilt_identity
#print axioms chi_bound
#print axioms toResponse
#print axioms response_physical
end Rows
end
end BDRS.RankTwoArc
