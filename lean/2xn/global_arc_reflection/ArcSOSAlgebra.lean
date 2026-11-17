import Mathlib.Tactic

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 0

/-- Actual density residual after a common probability mean has been matched. -/
def residual (e d D u : ℝ) : ℝ := 1+d*u-D*(1+e*u)^2

/-- The lag affine subtraction, cleared of every denominator. -/
theorem lag_subtraction_cleared (e d D m u : ℝ) :
    (D*(d-e)^2)*(u*(u-m))-
      (((-m*(D*(d-e)^2)-(1+d*m)*D*(2*e-d))*u+
           (1+d*m)*(1-D))*(1+d*u))=
        -(1+d*m)*residual e d D u := by
  unfold residual
  ring

/-- The corresponding current subtraction uses the same quadratic residual. -/
theorem current_subtraction_cleared (e d D m u : ℝ) :
    (e*(e-d))*(u*(u-m))-
      (((-m*(e*(e-d))+(1+e*m)*(e+D*e-d))*u-
           (1+e*m)*(1-D))*(1+e*u))=
        (1+e*m)*residual e d D u := by
  unfold residual
  ring

theorem lag_subtraction {e d D m u : ℝ} (hD : D≠0)
    (hde : d-e≠0) (hdu : 1+d*u≠0) :
    u*(u-m)/(1+d*u)-
      ((-m+(-(1+d*m)/(D*(d-e)^2))*D*(2*e-d))*u-
        (-(1+d*m)/(D*(d-e)^2))*(1-D))=
      (-(1+d*m)/(D*(d-e)^2))*residual e d D u/(1+d*u) := by
  unfold residual
  field_simp [hD,hde,hdu,show 1+u*d≠0 by simpa [mul_comm] using hdu]
  <;> ring

theorem current_subtraction {e d D m u : ℝ} (he : e≠0)
    (hed : e-d≠0) (heu : 1+e*u≠0) :
    u*(u-m)/(1+e*u)-
      ((-m+((1+e*m)/(e*(e-d)))*(e+D*e-d))*u-
        ((1+e*m)/(e*(e-d)))*(1-D))=
      ((1+e*m)/(e*(e-d)))*residual e d D u/(1+e*u) := by
  unfold residual
  field_simp [he,hed,heu,show 1+u*e≠0 by simpa [mul_comm] using heu]
  <;> ring

#print axioms lag_subtraction_cleared
#print axioms current_subtraction_cleared
#print axioms lag_subtraction
#print axioms current_subtraction
end
end BDRS.GlobalArc
