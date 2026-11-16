import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace BDRS.RationalRoot
noncomputable section

lemma denominator_bounds {D r : ℝ} (hr : 0≤r) (hr2 : r≤1/2)
    (hD : |D-1|≤r) : 1/2≤D ∧ D≤3/2 := by
  rcases abs_le.mp hD with ⟨hl,hu⟩
  constructor <;> linarith

lemma inverse_variation {D r : ℝ} (hr : 0≤r) (hr2 : r≤1/2)
    (hD : |D-1|≤r) : |1/D-1|≤2*r := by
  rcases denominator_bounds hr hr2 hD with ⟨hl,hu⟩
  have hpos : 0<D := by linarith
  have hid : 1/D-1=(1-D)/D := by field_simp <;> ring
  rw [hid,abs_div,abs_of_pos hpos,abs_sub_comm]
  apply (div_le_iff₀ hpos).2
  calc
    |D-1|≤r := hD
    _ ≤ 2*r*D := by nlinarith

lemma inverse_square_variation {D r : ℝ} (hr : 0≤r) (hr2 : r≤1/2)
    (hD : |D-1|≤r) : |1/D^2-1|≤10*r := by
  rcases denominator_bounds hr hr2 hD with ⟨hl,hu⟩
  have hpos : 0<D := by linarith
  have hsq : 1/4≤D^2 := by nlinarith
  have hid : 1/D^2-1=(1-D)*(1+D)/D^2 := by field_simp <;> ring
  rw [hid,abs_div,abs_mul,abs_of_pos (sq_pos_of_pos hpos),abs_of_pos (by linarith : 0<1+D),abs_sub_comm]
  apply (div_le_iff₀ (sq_pos_of_pos hpos)).2
  calc
    |D-1| * (1+D)≤r*(1+D) := mul_le_mul_of_nonneg_right hD (by linarith)
    _ ≤ r*(5/2) := mul_le_mul_of_nonneg_left (by linarith) hr
    _ ≤ 10*r*D^2 := by nlinarith

lemma normalized_quotient_variation {p A D r : ℝ}
    (hp : 0≤p) (hp1 : p≤1) (hr : 0≤r) (hr2 : r≤1/2)
    (hA : |A-p|≤r*p) (hD : |D-1|≤r) : |A/D-p|≤4*r := by
  rcases denominator_bounds hr hr2 hD with ⟨hl,hu⟩
  have hpos : 0<D := by linarith
  have hInv := inverse_variation hr hr2 hD
  have hterm : |(A-p)/D|≤2*r*p := by
    rw [abs_div,abs_of_pos hpos]
    apply (div_le_iff₀ hpos).2
    exact hA.trans (by nlinarith [mul_nonneg (mul_nonneg hr hp) (show 0≤2*D-1 by linarith)])
  have hid : A/D-p=(A-p)/D+p*(1/D-1) := by ring
  rw [hid]
  calc
    |(A-p)/D+p*(1/D-1)|≤|(A-p)/D|+|p*(1/D-1)| := abs_add_le _ _
    _ ≤ 2*r*p+p*(2*r) := by
      rw [abs_mul,abs_of_nonneg hp]
      exact add_le_add hterm (mul_le_mul_of_nonneg_left hInv hp)
    _ ≤ 4*r := by nlinarith

/-- Variation of the derivative a/D-A*d/D² around the normalized denominator 1. -/
lemma normalized_quotient_derivative_variation {p A D a d r : ℝ}
    (hp : 0≤p) (hp1 : p≤1) (ha : 0≤a) (hap : a≤p)
    (hd : 0≤d) (hd1 : d≤1) (hr : 0≤r) (hr2 : r≤1/2)
    (hA : |A-p|≤r*p) (hD : |D-1|≤r) :
    |(a/D-A*d/D^2)-(a-p*d)|≤16*r := by
  rcases denominator_bounds hr hr2 hD with ⟨hl,hu⟩
  have hpos : 0<D := by linarith
  have hsq : 1/4≤D^2 := by nlinarith
  have hInv := inverse_variation hr hr2 hD
  have hInv2 := inverse_square_variation hr hr2 hD
  have hterm : |(A-p)*d/D^2|≤4*r := by
    rw [abs_div,abs_mul,abs_of_nonneg hd,abs_of_pos (sq_pos_of_pos hpos)]
    apply (div_le_iff₀ (sq_pos_of_pos hpos)).2
    have haa : |A-p|≤r := hA.trans (by nlinarith)
    calc
      |A-p| * d≤r*d := mul_le_mul_of_nonneg_right haa hd
      _ ≤ r := by nlinarith
      _ ≤ 4*r*D^2 := by nlinarith
  have hid : (a/D-A*d/D^2)-(a-p*d)=
      a*(1/D-1)-(A-p)*d/D^2-p*d*(1/D^2-1) := by ring
  rw [hid]
  calc
    |a*(1/D-1)-(A-p)*d/D^2-p*d*(1/D^2-1)| ≤
        |a*(1/D-1)|+|(A-p)*d/D^2|+|p*d*(1/D^2-1)| := by
      exact (abs_sub _ _).trans (add_le_add (abs_sub _ _) le_rfl)
    _ ≤ a*(2*r)+4*r+(p*d)*(10*r) := by
      rw [abs_mul,abs_of_nonneg ha,abs_mul,abs_of_nonneg (mul_nonneg hp hd)]
      exact add_le_add (add_le_add (mul_le_mul_of_nonneg_left hInv ha) hterm)
        (mul_le_mul_of_nonneg_left hInv2 (mul_nonneg hp hd))
    _ ≤ 16*r := by
      have hpd : p*d≤1 := (mul_le_mul_of_nonneg_right hp1 hd).trans (by simpa using hd1)
      nlinarith

lemma center_quotient_derivative_bound {p a d : ℝ}
    (hp : 0≤p) (hp1 : p≤1) (ha : 0≤a) (hap : a≤p)
    (hd : 0≤d) (hd1 : d≤1) : |a-p*d|≤1 := by
  apply abs_le.mpr
  have hpd : 0≤p*d := mul_nonneg hp hd
  have hpd1 : p*d≤1 := (mul_le_mul_of_nonneg_right hp1 hd).trans (by simpa using hd1)
  constructor <;> linarith

#print axioms normalized_quotient_derivative_variation
end
end BDRS.RationalRoot
