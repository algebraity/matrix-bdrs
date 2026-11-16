import Mathlib.Tactic

namespace BDRS.TwoRow.NoSix
noncomputable section
set_option maxHeartbeats 0

def R1 (a b c e x : ℝ) : ℝ := c*e*(x+2*b)-b*x*(a+2*e)
def R2 (a b c e x : ℝ) : ℝ := b*e*(x*(2*c-2*a-e)+b*c)

lemma affine_positive {A B lo hi t : ℝ} (hlt : lo≤t) (hthi : t≤hi)
    (hlo : 0<A*lo+B) (hhi : 0<A*hi+B) : 0<A*t+B := by
  by_cases hA : 0≤A
  · have hh := mul_le_mul_of_nonneg_left hlt hA
    linarith
  · have hh := mul_le_mul_of_nonpos_left hthi (le_of_not_ge hA)
    linarith

/-- Both affine coefficient pieces are positive on the full permitted d-interval. -/
theorem affine_pieces_positive {a b c d e : ℝ}
    (ha : 0<a) (hab : a<b) (hbe : b<e) (hec : e<c) (hcd : c≤d)
    (hbd : b*d<c*e) : 0<R1 a b c e d ∧ 0<R2 a b c e d := by
  have hb : 0<b := ha.trans hab
  have he : 0<e := hb.trans hbe
  have hc : 0<c := he.trans hec
  have hba : 0<b-a := sub_pos.2 hab
  have hca : 0<c-a := sub_pos.2 (hab.trans (hbe.trans hec))
  have hce : 0<c-e := sub_pos.2 hec
  have hceab : 0<c*e-a*b := sub_pos.2
    ((mul_lt_mul_of_pos_right (hab.trans (hbe.trans hec)) hb).trans
      (mul_lt_mul_of_pos_left hbe hc))
  let U : ℝ := c*e/b
  have hdU : d≤U := ((lt_div_iff₀ hb).2 (by simpa only [mul_comm] using hbd)).le
  have hR1c : 0<R1 a b c e c := by
    have hid : R1 a b c e c=c*(c*e-a*b) := by unfold R1; ring
    rw [hid]
    exact mul_pos hc hceab
  have hR1U : 0<R1 a b c e U := by
    have hid : R1 a b c e U=(c*e/b)*(e*(c-e)+(e-b)^2+b*(b-a)) := by
      dsimp only [R1,U]
      field_simp [ne_of_gt hb]
      <;> ring
    rw [hid]
    positivity
  have hR2c : 0<R2 a b c e c := by
    have hid : R2 a b c e c=b*c*e*((b-a)+(c-a)+(c-e)) := by unfold R2; ring
    rw [hid]
    positivity
  have hR2U : 0<R2 a b c e U := by
    have hid : R2 a b c e U=c*e*(2*e*(c-e)+(e-a)^2+(b-a)*(b+a)) := by
      dsimp only [R2,U]
      field_simp [ne_of_gt hb]
      <;> ring
    rw [hid]
    positivity
  constructor
  · have hl : 0<(c*e-b*(a+2*e))*c+2*b*c*e := by
      convert hR1c using 1 <;> unfold R1 <;> ring
    have hu : 0<(c*e-b*(a+2*e))*U+2*b*c*e := by
      convert hR1U using 1 <;> unfold R1 <;> ring
    have hh := affine_positive hcd hdU hl hu
    convert hh using 1 <;> unfold R1 <;> ring
  · have hl : 0<(b*e*(2*c-2*a-e))*c+b^2*c*e := by
      convert hR2c using 1 <;> unfold R2 <;> ring
    have hu : 0<(b*e*(2*c-2*a-e))*U+b^2*c*e := by
      convert hR2U using 1 <;> unfold R2 <;> ring
    have hh := affine_positive hcd hdU hl hu
    convert hh using 1 <;> unfold R2 <;> ring

#print axioms affine_pieces_positive
end
end BDRS.TwoRow.NoSix
