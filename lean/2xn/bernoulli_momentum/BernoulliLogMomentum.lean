import BernoulliMixture
import BernoulliDegenerate

namespace BDRS.TwoRow.Bernoulli
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

/-- The fixed Bernoulli velocity function; no dissipation property is asserted. -/
def velocity (b v : ℝ) : ℝ := Real.log (1-b+b*Real.exp (-v))+b*v

def velocitySlope (b v : ℝ) : ℝ :=
  b*(1-b)*(1-Real.exp (-v))/(1-b+b*Real.exp (-v))

lemma velocity_derivative {b v : ℝ} (hb : 0 < b) (hb1 : b < 1) :
    HasDerivAt (velocity b) (velocitySlope b v) v := by
  have hp : 0 < 1-b+b*Real.exp (-v) :=
    add_pos (sub_pos.2 hb1) (mul_pos hb (Real.exp_pos _))
  have he : HasDerivAt (fun w : ℝ => Real.exp (-w)) (-Real.exp (-v)) v := by
    simpa using (hasDerivAt_id v).neg.exp
  have hd : HasDerivAt (fun w : ℝ => 1-b+b*Real.exp (-w)) (-b*Real.exp (-v)) v := by
    convert (he.const_mul b).const_add (1-b) using 1 <;> ring
  have hbder : HasDerivAt (fun w : ℝ => b*w) b v := by
    simpa using (hasDerivAt_id v).const_mul b
  have ht : HasDerivAt (velocity b)
      ((-b*Real.exp (-v))/(1-b+b*Real.exp (-v))+b) v :=
    (hd.log (ne_of_gt hp)).add hbder
  convert ht using 1
  unfold velocitySlope
  field_simp [ne_of_gt hp]
  ring

lemma velocitySlope_logs {b x y : ℝ} (hb : 0 < b) (hb1 : b < 1)
    (hx : 0 < x) (hy : 0 < y) :
    velocitySlope b (Real.log x-Real.log y) =
      b*(1-b)*(x-y)/((1-b)*x+b*y) := by
  have hd : 0 < (1-b)*x+b*y := add_pos (mul_pos (sub_pos.2 hb1) hx) (mul_pos hb hy)
  unfold velocitySlope
  rw [neg_sub,Real.exp_sub,Real.exp_log hy,Real.exp_log hx]
  field_simp [ne_of_gt hx,ne_of_gt hd]

lemma rowProbability_bounds {rho : ℝ} (hrho : 0 < rho) :
    0 < rowProbability rho ∧ rowProbability rho < 1 := by
  have hp : 0 < 1+rho := by linarith
  exact ⟨div_pos hrho hp,(div_lt_one hp).2 (by linarith)⟩

variable {J : Type*} [Fintype J] [Nonempty J]

/-- The exact nonlinear logarithmic momentum identity for every positive two-row update. -/
theorem logarithmic_momentum {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hrho : 0 < rho) (hx : 0 < x) (hy : 0 < y) :
    velocitySlope (rowProbability rho) (Real.log (scalarMap k c rho x y)-Real.log x)+
      (probability k c x-rowProbability rho) =
    fraction k c x*velocitySlope (probability k c x) (Real.log x-Real.log y) := by
  obtain ⟨ha,ha1⟩ := rowProbability_bounds hrho
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hz := scalarMap_pos hk hc hrho hx hy
  have hd : 0 < scalarMap k c rho x y+rho*x := add_pos hz (mul_pos hrho hx)
  rw [velocitySlope_logs ha ha1 hz hx,velocitySlope_logs hp hp1 hx hy]
  have hrow : rowProbability rho*(1-rowProbability rho)*(scalarMap k c rho x y-x)/
      ((1-rowProbability rho)*scalarMap k c rho x y+rowProbability rho*x) =
      rowProbability rho*(scalarMap k c rho x y-x)/(scalarMap k c rho x y+rho*x) := by
    unfold rowProbability
    field_simp [ne_of_gt (by linarith : 0 < 1+rho),ne_of_gt hd]
    ring
  rw [hrow]
  have hm := rational_momentum hk hc hcs hrho hx hy
  simpa only [mul_div_assoc,mul_assoc,mul_comm (1-probability k c x) x] using hm

#print axioms velocity_derivative
#print axioms logarithmic_momentum
end
end BDRS.TwoRow.Bernoulli
