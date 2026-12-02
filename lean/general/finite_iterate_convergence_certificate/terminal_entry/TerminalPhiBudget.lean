import TerminalBasePolynomial

namespace BDRS.CalibrationTerminal
open Set
noncomputable section
set_option maxHeartbeats 500000

def phi (U : ℝ) : ℝ := baseScalar U (1/U)
def phiH (U : ℝ) : ℝ :=
  120*U^8+240*U^7+1248*U^6+2016*U^5+3228*U^4+2664*U^3+2220*U^2+888*U+444
def phiG (U : ℝ) : ℝ :=
  120*U^8-84*U^7+276*U^6+72*U^5+636*U^4+72*U^3+276*U^2-84*U+120

lemma phi_polynomial {U : ℝ} (hU : 0<U) :
    phi U=baseNumerator (1/U^3) (2/(U*(U+1)))/
      baseDenominator (1/U^3) (2/(U*(U+1))) := by
  have hUp : 0<U+1 := by linarith
  have ha : 0<1/U^3 := by positivity
  have hb : 0<2/(U*(U+1)) := by positivity
  have h1 : (1/U)/U^2=1/U^3 := by field_simp <;> ring
  have h2 : 2*(1/U+1)/(U+1)^2=2/(U*(U+1)) := by field_simp <;> ring
  unfold phi baseScalar
  rw [h1,h2]
  exact base_ratio_polynomial ha hb

lemma phi_denominator_scale {U : ℝ} (hU : 0<U) :
    baseDenominator (1/U^3) (2/(U*(U+1)))*(U^6*(U+1)^2)=phiH U := by
  have hUp : U+1≠0 := ne_of_gt (by linarith : 0<U+1)
  unfold baseDenominator phiH
  field_simp
  <;> ring

lemma phi_numerator_scale {U : ℝ} (hU : 0<U) :
    U*phiH U-baseNumerator (1/U^3) (2/(U*(U+1)))*(U^6*(U+1)^2)=
      (U-1)*phiG U := by
  have hUp : U+1≠0 := ne_of_gt (by linarith : 0<U+1)
  unfold baseNumerator phiH phiG
  field_simp
  <;> ring

lemma phiH_pos {U : ℝ} (hU : 0≤U) : 0<phiH U := by
  unfold phiH
  positivity

lemma phi_positive_gap (U : ℝ) :
    10*phiG U-phiH U=(U-1)*
      (1080*U^7+1512*U^5+3132*U^3+540*U+1188*U*(U+1))+216*U^5+756 := by
  unfold phiG phiH
  ring

lemma phi_gap {U : ℝ} (hU : 0<U) : U-phi U=(U-1)*phiG U/phiH U := by
  have hD := baseDenominator_pos (by positivity : 0≤1/U^3)
    (by positivity : 0≤2/(U*(U+1)))
  have hH := phiH_pos hU.le
  have hs : 0<U^6*(U+1)^2 := by positivity
  have hds := phi_denominator_scale hU
  have hns := phi_numerator_scale hU
  rw [phi_polynomial hU]
  apply (eq_div_iff (ne_of_gt hH)).2
  rw [←hds]
  field_simp
  nlinarith [hns]

/-- GLOBAL positive reference interval budget; no numerical fit is used. -/
theorem phi_interval_budget {U : ℝ} (hU : 1≤U) :
    1≤phi U ∧ phi U≤1+(9:ℝ)/10*(U-1) := by
  have hu : 0<U := by linarith
  have hH := phiH_pos hu.le
  have hg : phiH U≤10*phiG U := by
    have hp : 0≤(U-1)*
        (1080*U^7+1512*U^5+3132*U^3+540*U+1188*U*(U+1))+216*U^5+756 := by positivity
    rw [←phi_positive_gap U] at hp
    linarith
  have ha : 1/U^3≤1 := by
    have hc : 1≤U^3 := one_le_pow₀ hU
    exact (div_le_one (by positivity)).2 hc
  have hD := baseDenominator_pos (by positivity : 0≤1/U^3)
    (by positivity : 0≤2/(U*(U+1)))
  constructor
  · rw [phi_polynomial hu]
    apply (le_div_iff₀ hD).2
    have hh := base_numerator_difference (1/U^3) (2/(U*(U+1)))
    have hp : 0≤324*(1-1/U^3)*(1+1/U^3+2/(U*(U+1))) := by positivity
    nlinarith
  · have hgap := phi_gap hu
    have hmul := mul_le_mul_of_nonneg_left hg (sub_nonneg.2 hU)
    have hid := (eq_div_iff (ne_of_gt hH)).1 hgap
    nlinarith

#print axioms phi_interval_budget
end
end BDRS.CalibrationTerminal
