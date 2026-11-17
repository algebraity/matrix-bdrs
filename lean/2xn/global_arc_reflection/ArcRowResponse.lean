import ArcDifferentiation

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 0

/-- Actual endpoint row parameters; the final original client supplies their values. -/
structure RowParameters where
  low : ℝ
  width : ℝ
  rho : ℝ
  low_pos : 0<low
  width_pos : 0<width
  rho_pos : 0<rho

namespace RowParameters
variable (R : RowParameters)

def a : ℝ := R.low*(1+R.rho)
def U (m : ℝ) : ℝ := R.a+R.width*m
def phi (m : ℝ) : ℝ := R.width*R.rho/R.U m
def response (m : ℝ) : ℝ := Real.log (1+R.phi m)
def Dmax : ℝ := (R.a+R.width)*(R.a+(1+R.rho)*R.width)
def numeratorGap : ℝ := R.a*(R.a+R.rho*R.width)
def rate : ℝ := 1-R.numeratorGap/R.Dmax

lemma a_pos : 0<R.a := mul_pos R.low_pos (by linarith [R.rho_pos])
lemma U_pos {m : ℝ} (hm : 0≤m) : 0<R.U m :=
  add_pos_of_pos_of_nonneg R.a_pos (mul_nonneg R.width_pos.le hm)
lemma phi_pos {m : ℝ} (hm : 0≤m) : 0<R.phi m :=
  div_pos (mul_pos R.width_pos R.rho_pos) (R.U_pos hm)

lemma phi_derivative {m : ℝ} (hm : 0≤m) :
    HasDerivAt R.phi (-(R.width^2*R.rho)/(R.U m)^2) m := by
  have hh:=(hasDerivAt_const m (R.width*R.rho)).div
    (((hasDerivAt_id m).const_mul R.width).const_add R.a) (ne_of_gt (R.U_pos hm))
  convert hh using 1
  · rfl
  · simp only [id_eq,zero_mul,one_mul,zero_sub]
    dsimp [U]
    ring

lemma response_derivative {m : ℝ} (hm : 0≤m) :
    HasDerivAt R.response
      (-(R.rho*R.width^2)/(R.U m*(R.U m+R.rho*R.width))) m := by
  have hh:=((R.phi_derivative hm).const_add 1).log
    (ne_of_gt (show 0<1+R.phi m by linarith [R.phi_pos hm]))
  convert hh using 1
  · rfl
  · dsimp [phi]
    have hu:=R.U_pos hm
    have hv : 0<R.U m+R.rho*R.width :=
      add_pos hu (mul_pos R.rho_pos R.width_pos)
    field_simp [ne_of_gt hu,ne_of_gt hv]
    <;>ring

lemma Dmax_pos : 0<R.Dmax := by
  exact mul_pos (add_pos R.a_pos R.width_pos)
    (add_pos R.a_pos (mul_pos (by linarith [R.rho_pos]) R.width_pos))

lemma numeratorGap_pos : 0<R.numeratorGap :=
  mul_pos R.a_pos (add_pos R.a_pos (mul_pos R.rho_pos R.width_pos))

lemma numeratorGap_lt_Dmax : R.numeratorGap<R.Dmax := by
  have ha:=R.a_pos
  have hd:=R.width_pos
  have hr:=R.rho_pos
  have hp : 0<2*R.a*R.width+(1+R.rho)*R.width^2 := by positivity
  dsimp [numeratorGap,Dmax] at *
  nlinarith

lemma rate_bounds : 0<R.rate ∧ R.rate<1 := by
  have h0:=div_pos R.numeratorGap_pos R.Dmax_pos
  have h1: R.numeratorGap/R.Dmax<1 :=
    (div_lt_one R.Dmax_pos).2 R.numeratorGap_lt_Dmax
  dsimp [rate]
  constructor <;>linarith

/-- A positive uniform denominator gap drives the global Hilbert rate. -/
lemma denominator_gap (m : ℝ) :
    R.U m*(R.U m+R.rho*R.width)-R.rho*R.width^2*m*(1-m)=
      R.numeratorGap+2*R.a*R.width*m+(1+R.rho)*R.width^2*m^2 := by
  unfold U numeratorGap
  ring

#print axioms response_derivative
#print axioms rate_bounds
#print axioms denominator_gap
end RowParameters
end
end BDRS.GlobalArc
