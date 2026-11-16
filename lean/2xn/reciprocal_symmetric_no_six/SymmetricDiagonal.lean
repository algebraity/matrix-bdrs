import ReciprocalResponse
import CurrentMonotonicity
import TwoRowReciprocal

namespace BDRS.TwoRow.Reciprocal
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

theorem symmetric_fixed_one {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c) :
    scalarMap k c 1 1 1=1 := by
  have hp := scalarMap_pos hk hc (by norm_num : (0:ℝ)<1)
    (by norm_num : (0:ℝ)<1) (by norm_num : (0:ℝ)<1)
  have hh := reciprocal_update hk hc hs (by norm_num : (0:ℝ)<1)
    (by norm_num : (0:ℝ)<1) hp (rfl : scalarMap k c 1 1 1=scalarMap k c 1 1 1)
  norm_num only [div_one] at hh
  have heq := (eq_div_iff (ne_of_gt hp)).mp hh
  nlinarith

lemma symmetric_diagonal_squeeze {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c) :
    (∀ x,0<x → x<1 → x<scalarMap k c 1 x x ∧ scalarMap k c 1 x x≤1) ∧
      (∀ x,1<x → 1≤scalarMap k c 1 x x ∧ scalarMap k c 1 x x<x) := by
  obtain ⟨s,hsp,hfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hc (by norm_num : (0:ℝ)<1)
  have hfix1 := symmetric_fixed_one hk hc hs
  have hs1 : s=1 := by
    rcases lt_trichotomy s 1 with h | h | h
    · have hh := (habove 1 h).2
      rw [hfix1] at hh
      linarith
    · exact h
    · have hh := (hbelow 1 (by norm_num) h).1
      rw [hfix1] at hh
      linarith
  subst s
  exact ⟨hbelow,habove⟩

theorem symmetric_strict_diagonal_squeeze {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c)
    (hn : ∃ j,k j≠1) :
    (∀ x,0<x → x<1 → x<scalarMap k c 1 x x ∧ scalarMap k c 1 x x<1) ∧
      (∀ x,1<x → 1<scalarMap k c 1 x x ∧ scalarMap k c 1 x x<x) := by
  obtain ⟨hbelow,habove⟩ := symmetric_diagonal_squeeze hk hc hs
  have hlo : ∀ x,0<x → x<1 → scalarMap k c 1 x x<1 := by
    intro x hx hx1
    have hh := scalarMap_square_below_one hk hc hs hn hx hx1
    have hm := scalarMap_previous_antitone hk hc (by norm_num : (0:ℝ)<1) hx
      (sq_pos_of_pos hx) (by nlinarith : x^2≤x)
    exact hm.trans_lt hh
  constructor
  · intro x hx hx1
    exact ⟨(hbelow x hx hx1).1,hlo x hx hx1⟩
  · intro x hx1
    have hx : 0<x := by linarith
    have hz := scalarMap_pos hk hc (by norm_num : (0:ℝ)<1) hx hx
    have hh := hlo (1/x) (one_div_pos.mpr hx) ((div_lt_one hx).mpr hx1)
    have hr := reciprocal_update hk hc hs hx hx hz
      (rfl : scalarMap k c 1 x x=scalarMap k c 1 x x)
    rw [hr] at hh
    have hh' := (div_lt_one hz).mp hh
    exact ⟨hh',(habove x hx1).2⟩

#print axioms symmetric_fixed_one
#print axioms symmetric_strict_diagonal_squeeze
end
end BDRS.TwoRow.Reciprocal
