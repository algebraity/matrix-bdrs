import EndpointCovarianceCalculus

namespace BDRS.GlobalArc
open scoped Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

lemma endpointNumerator_self (w : ℝ) : P.endpointNumerator w w=0 :=by
  unfold endpointNumerator Correlation.derivativeNumerator
  ring

lemma endpointNumerator_nonpos {w0 w : ℝ} (hw : w≤w0) : P.endpointNumerator w0 w≤0 :=by
  rcases lt_or_eq_of_le hw with hlt|he
  · have hs : Real.exp (w-w0)<1 := (Real.exp_lt_one_iff).2 (sub_neg.2 hlt)
    have hh:=P.endpointNumerator_sign w0 w
    by_contra hbad
    have hpos : 0<P.endpointNumerator w0 w :=lt_of_not_ge hbad
    have hp:=mul_neg_of_neg_of_pos (by linarith : Real.exp (w-w0)-1<0) hpos
    linarith
  · rw [he,P.endpointNumerator_self]

lemma endpointNumerator_nonneg {w0 w : ℝ} (hw : w0≤w) : 0≤P.endpointNumerator w0 w :=by
  rcases lt_or_eq_of_le hw with hlt|he
  · have hs : 1<Real.exp (w-w0) := (Real.one_lt_exp_iff).2 (sub_pos.2 hlt)
    have hh:=P.endpointNumerator_sign w0 w
    by_contra hbad
    have hneg : P.endpointNumerator w0 w<0 :=lt_of_not_ge hbad
    have hp:=mul_neg_of_pos_of_neg (by linarith : 0<Real.exp (w-w0)-1) hneg
    linarith
  · rw [←he,P.endpointNumerator_self]

lemma correlationSquared_continuous (w0 : ℝ) : Continuous (P.correlationSquared w0) :=
  continuous_iff_continuousAt.2 (fun w=>(P.correlationSquared_derivative w0 w).continuousAt)

lemma correlationSquared_monotone_left (w0 : ℝ) :
    MonotoneOn (P.correlationSquared w0) (Set.Iic w0) :=by
  apply monotoneOn_of_deriv_nonneg (convex_Iic w0) (P.correlationSquared_continuous w0).continuousOn
    (fun w _=>(P.correlationSquared_derivative w0 w).differentiableAt.differentiableWithinAt)
  intro w hw
  have hle : w≤w0 :=le_of_lt (by simpa using hw)
  rw [(P.correlationSquared_derivative w0 w).deriv]
  apply div_nonneg
  · exact mul_nonneg_of_nonpos_of_nonpos (by linarith [P.endpointCov_pos w0 w])
      (P.endpointNumerator_nonpos hle)
  · exact (mul_pos (P.varianceW_pos w0) (sq_pos_of_pos (P.varianceW_pos w))).le

lemma correlationSquared_antitone_right (w0 : ℝ) :
    AntitoneOn (P.correlationSquared w0) (Set.Ici w0) :=by
  apply antitoneOn_of_deriv_nonpos (convex_Ici w0) (P.correlationSquared_continuous w0).continuousOn
    (fun w _=>(P.correlationSquared_derivative w0 w).differentiableAt.differentiableWithinAt)
  intro w hw
  have hle : w0≤w :=le_of_lt (by simpa using hw)
  rw [(P.correlationSquared_derivative w0 w).deriv]
  apply div_nonpos_of_nonpos_of_nonneg
  · exact mul_nonpos_of_nonpos_of_nonneg (by linarith [P.endpointCov_pos w0 w])
      (P.endpointNumerator_nonneg hle)
  · exact (mul_pos (P.varianceW_pos w0) (sq_pos_of_pos (P.varianceW_pos w))).le

theorem correlation_between (w0 y z : ℝ) (hz : z∈Set.uIcc w0 y) :
    P.correlation w0 y≤P.correlation w0 z :=by
  have hs : P.correlationSquared w0 y≤P.correlationSquared w0 z :=by
    rcases le_total w0 y with hy|hy
    · rw [Set.uIcc_of_le hy] at hz
      exact P.correlationSquared_antitone_right w0 hz.1 hy hz.2
    · rw [Set.uIcc_of_ge hy] at hz
      exact P.correlationSquared_monotone_left w0 hy hz.2 hz.1
  rw [P.correlationSquared_eq_square,P.correlationSquared_eq_square] at hs
  exact (sq_le_sq₀ (P.correlation_pos w0 y).le (P.correlation_pos w0 z).le).1 hs

#print axioms correlationSquared_monotone_left
#print axioms correlationSquared_antitone_right
#print axioms correlation_between
end Model
end
end BDRS.GlobalArc
