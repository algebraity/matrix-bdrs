import TerminalBaseDerivative
import TerminalPhiBudget

namespace BDRS.CalibrationTerminal
open Set
noncomputable section
set_option maxHeartbeats 350000

lemma baseScalar_current_monotone {y : ℝ} (hy : 0<y) :
    MonotoneOn (fun x => baseScalar x y) (Ioi 0) := by
  apply monotoneOn_of_deriv_nonneg (convex_Ioi 0)
  · intro x hx
    exact (baseScalar_current_hasDerivAt hx hy).continuousAt.continuousWithinAt
  · intro x hx
    exact (baseScalar_current_hasDerivAt (interior_subset hx) hy).differentiableAt.differentiableWithinAt
  · intro x hx
    have hx0 : 0<x := interior_subset hx
    rw [(baseScalar_current_hasDerivAt hx0 hy).deriv]
    have hdiff : 2/x-1/((x+1)/2)=1/(x*((x+1)/2)) := by field_simp <;> ring
    rw [hdiff]
    have hS := baseSlope_pos (by positivity : 0≤y/x^2)
      (by positivity : 0≤2*(y+1)/(x+1)^2)
    positivity

lemma baseScalar_previous_antitone {x : ℝ} (hx : 0<x) :
    AntitoneOn (baseScalar x) (Ioi 0) := by
  apply antitoneOn_of_deriv_nonpos (convex_Ioi 0)
  · intro y hy
    exact (baseScalar_previous_hasDerivAt hx hy).continuousAt.continuousWithinAt
  · intro y hy
    exact (baseScalar_previous_hasDerivAt hx (interior_subset hy)).differentiableAt.differentiableWithinAt
  · intro y hy
    have hy0 : 0<y := interior_subset hy
    rw [(baseScalar_previous_hasDerivAt hx hy0).deriv,neg_mul]
    have hS := baseSlope_pos (by positivity : 0≤y/x^2)
      (by positivity : 0≤2*(y+1)/(x+1)^2)
    exact neg_nonpos.2 (mul_nonneg hS.le (by positivity))

lemma baseRatio_reciprocal {a b : ℝ} (ha : 0<a) (hb : 0<b) :
    baseRatio (1/a) (b/a)=1/baseRatio a b := by
  rw [base_ratio_polynomial (by positivity) (by positivity),base_ratio_polynomial ha hb,one_div_div]
  apply (div_eq_div_iff (ne_of_gt (baseDenominator_pos (by positivity) (by positivity)))
    (ne_of_gt (baseNumerator_pos ha.le hb.le))).2
  rw [←denominator_reciprocal ha,←numerator_reciprocal ha]
  ring

lemma baseScalar_reciprocal {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    baseScalar (1/x) (1/y)=1/baseScalar x y := by
  have hxp : x+1≠0 := ne_of_gt (by linarith : 0<x+1)
  have hxi : 1/x+1≠0 := ne_of_gt (by positivity : 0<1/x+1)
  have ha : (1/y)/(1/x)^2=1/(y/x^2) := by field_simp <;> ring
  have hb : 2*(1/y+1)/(1/x+1)^2=(2*(y+1)/(x+1)^2)/(y/x^2) := by
    field_simp
    <;> ring
  unfold baseScalar
  rw [ha,hb]
  exact baseRatio_reciprocal (by positivity) (by positivity)

/-- The ENTIRE physical reference rectangle, including all boundary points. -/
theorem base_reference_range {U x y : ℝ} (hU : 1≤U)
    (hx : x∈Icc (1/U) U) (hy : y∈Icc (1/U) U) :
    1/phi U≤baseScalar x y ∧ baseScalar x y≤phi U := by
  have hu : 0<U := by linarith
  have hi : 0<1/U := by positivity
  have hxp : 0<x := hi.trans_le hx.1
  have hyp : 0<y := hi.trans_le hy.1
  have hupper : baseScalar x y≤baseScalar U (1/U) :=
    ((baseScalar_current_monotone hyp) hxp hu hx.2).trans
      ((baseScalar_previous_antitone hu) hi hyp hy.1)
  have hlower : baseScalar (1/U) U≤baseScalar x y :=
    ((baseScalar_previous_antitone hi) hyp hu hy.2).trans
      ((baseScalar_current_monotone hyp) hi hxp hx.1)
  have he : baseScalar (1/U) U=1/phi U := by
    simpa only [phi,one_div_one_div] using baseScalar_reciprocal hu hi
  exact ⟨by simpa only [he] using hlower,hupper⟩

#print axioms base_reference_range
end
end BDRS.CalibrationTerminal
