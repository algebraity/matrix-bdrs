import ArcRowResponse

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def inputMagnitude (w : ℝ) : ℝ := Real.exp w*P.G (Real.exp w-1)/(P.H (Real.exp w-1))^2
def diagonalW (w : ℝ) : ℝ := R.response (P.meanW w)
def diagonalSlope (w : ℝ) : ℝ :=
  R.rho*R.width^2*P.inputMagnitude w/
    (R.U (P.meanW w)*(R.U (P.meanW w)+R.rho*R.width))

lemma inputMagnitude_pos (w : ℝ) : 0<P.inputMagnitude w :=
  div_pos (mul_pos (Real.exp_pos w) (P.G_pos (P.exp_domain w)))
    (sq_pos_of_pos (P.H_pos (P.exp_domain w)))

lemma inputMagnitude_bound (w : ℝ) :
    P.inputMagnitude w≤P.meanW w*(1-P.meanW w) := by
  have hb:=P.endpoint_variance_bound (P.exp_domain w)
  have he : 1+(Real.exp w-1)=Real.exp w := by ring
  rw [he] at hb
  have hh:=div_le_div_of_nonneg_right hb (sq_nonneg (P.H (Real.exp w-1)))
  have hid : P.Q (Real.exp w-1)*(P.H (Real.exp w-1)-P.Q (Real.exp w-1))/
      (P.H (Real.exp w-1))^2=P.meanW w*(1-P.meanW w) := by
    dsimp [meanW,M]
    field_simp [ne_of_gt (P.H_pos (P.exp_domain w))]
    <;>ring
  rw [hid] at hh
  exact hh

lemma diagonalW_derivative (w : ℝ) :
    HasDerivAt (P.diagonalW R) (P.diagonalSlope R w) w := by
  have hh:=(R.response_derivative (P.meanW_bounds w).1.le).comp w (P.meanW_derivative w)
  convert hh using 1
  · rfl
  · dsimp [diagonalSlope,inputMagnitude]
    ring

lemma diagonalSlope_pos (w : ℝ) : 0<P.diagonalSlope R w := by
  have hu:=R.U_pos (P.meanW_bounds w).1.le
  exact div_pos (mul_pos (mul_pos R.rho_pos (sq_pos_of_pos R.width_pos))
    (P.inputMagnitude_pos w)) (mul_pos hu (add_pos hu (mul_pos R.rho_pos R.width_pos)))

lemma diagonalSlope_bound (w : ℝ) : P.diagonalSlope R w≤R.rate := by
  let m:=P.meanW w
  let den:=R.U m*(R.U m+R.rho*R.width)
  have hm:=P.meanW_bounds w
  have hu:=R.U_pos hm.1.le
  have hv : 0<R.U m+R.rho*R.width := add_pos hu (mul_pos R.rho_pos R.width_pos)
  have hden : 0<den := mul_pos hu hv
  have huMax : R.U m≤R.a+R.width := by
    have hh:=mul_le_mul_of_nonneg_left hm.2.le R.width_pos.le
    dsimp [RowParameters.U]
    linarith
  have hvMax : R.U m+R.rho*R.width≤R.a+(1+R.rho)*R.width := by
    nlinarith
  have hdenMax : den≤R.Dmax :=
    mul_le_mul huMax hvMax hv.le (add_pos R.a_pos R.width_pos).le
  have hinput:=mul_le_mul_of_nonneg_left (P.inputMagnitude_bound w)
    (mul_nonneg R.rho_pos.le (sq_nonneg R.width))
  have hrest : 0≤2*R.a*R.width*m+(1+R.rho)*R.width^2*m^2 := by
    have ha:=R.a_pos
    have hd:=R.width_pos
    have hr:=R.rho_pos
    have hmp : 0<m :=hm.1
    positivity
  have hid:=R.denominator_gap m
  have hnum : R.rho*R.width^2*m*(1-m)≤den-R.numeratorGap := by
    dsimp [den]
    nlinarith
  have h1:=div_le_div_of_nonneg_right hinput hden.le
  have h2:=div_le_div_of_nonneg_right hnum hden.le
  have h3:=div_le_div_of_nonneg_left R.numeratorGap_pos.le hden hdenMax
  have hdiv : (den-R.numeratorGap)/den=1-R.numeratorGap/den := by
    field_simp [ne_of_gt hden]
    <;>ring
  rw [hdiv] at h2
  change P.diagonalSlope R w≤1-R.numeratorGap/R.Dmax
  dsimp [diagonalSlope]
  change R.rho*R.width^2*P.inputMagnitude w/den≤1-R.numeratorGap/R.Dmax
  have h1' : R.rho*R.width^2*P.inputMagnitude w/den≤
      R.rho*R.width^2*m*(1-m)/den := by
    simpa only [mul_assoc] using h1
  exact h1'.trans (h2.trans (by linarith [h3]))

lemma inputMagnitude_continuous : Continuous P.inputMagnitude := by
  exact (Real.continuous_exp.mul P.G_exp_continuous).div (P.H_exp_continuous.pow 2)
    (fun w=>pow_ne_zero 2 (ne_of_gt (P.H_pos (P.exp_domain w))))

lemma diagonalW_continuous : Continuous (P.diagonalW R) :=
  continuous_iff_continuousAt.2 (fun w=>(P.diagonalW_derivative R w).continuousAt)

lemma diagonalSlope_continuous : Continuous (P.diagonalSlope R) := by
  have hu : Continuous (fun w=>R.U (P.meanW w)) := by
    dsimp [RowParameters.U]
    exact continuous_const.add (continuous_const.mul P.meanW_continuous)
  exact (continuous_const.mul P.inputMagnitude_continuous).div
    (hu.mul (hu.add continuous_const)) (fun w=>ne_of_gt
      (mul_pos (R.U_pos (P.meanW_bounds w).1.le)
        (add_pos (R.U_pos (P.meanW_bounds w).1.le) (mul_pos R.rho_pos R.width_pos))))

#print axioms inputMagnitude_bound
#print axioms diagonalW_derivative
#print axioms diagonalSlope_bound
end Model
end
end BDRS.GlobalArc
