import SourceMoments24

namespace BDRS.TwoMomentSix
open scoped Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def alternatingRow (b : ℝ) (s : Fin 2) (j : C6) : ℝ := if j.val%2=s.val then 1 else b
lemma two_seed_alternating (b : ℝ) (s : Fin 2) (j : C6) :
    twoSeed b ((j.val:Fin 2)-s)=alternatingRow b s j := by
  fin_cases s <;> fin_cases j <;> norm_num [twoSeed,alternatingRow]
lemma alternating_pos {b : ℝ} (hb : 0 < b) (s : Fin 2) (j : C6) : 0 < alternatingRow b s j := by
  unfold alternatingRow
  split_ifs <;> positivity
lemma alternating_period_two (b : ℝ) (s : Fin 2) (j : C6) :
    alternatingRow b s (j+2)=alternatingRow b s j := by
  fin_cases s <;> fin_cases j <;> norm_num [alternatingRow]

theorem alternating_separated {b d : ℝ} (hb : 1 < b) (hd : 1 < d)
    (s t : Fin 2) (hne : b≠d ∨ s≠t) : ∃ j : C6,
    alternatingRow b s j*alternatingRow d t 0≠alternatingRow b s 0*alternatingRow d t j := by
  refine ⟨1,?_⟩
  have hprod : 1 < b*d := by nlinarith
  fin_cases s <;> fin_cases t <;> norm_num [alternatingRow] at *
  all_goals first | exact hne | exact fun hh => hne hh.symm | nlinarith

lemma alternating_not_constant {b : ℝ} (hb : 1 < b) (s : Fin 2) : ∃ j : C6,
    alternatingRow b s j≠alternatingRow b s 0 := by
  refine ⟨1,?_⟩
  fin_cases s <;> norm_num [alternatingRow] <;> linarith

/-- A non-period-two row cannot be proportional to a positive period-two row. -/
theorem nonperiodic_separated {a b : C6 → ℝ} (hb0 : 0 < b 0)
    (hfail : ∃ j, a (j+2)≠a j) (hper : ∀ j, b (j+2)=b j) :
    ∃ j, a j*b 0≠a 0*b j := by
  by_contra hh
  push_neg at hh
  obtain ⟨j,hj⟩ := hfail
  have h1 := hh (j+2)
  have h2 := hh j
  rw [hper] at h1
  exact hj (mul_right_cancel₀ (ne_of_gt hb0) (h1.trans h2.symm))

lemma separated_symmetric {a b : C6 → ℝ} (hsep : ∃ j, a j*b 0≠a 0*b j) :
    ∃ j, b j*a 0≠b 0*a j := by
  obtain ⟨j,hj⟩ := hsep
  refine ⟨j,?_⟩
  intro hh
  apply hj
  nlinarith

lemma alternating_low_ratio {b : ℝ} (hb : 1 < b) (hbup : b < 3/2)
    (s : Fin 2) (j h : C6) :
    1/4 ≤ alternatingRow b s j/alternatingRow b s h ∧
    alternatingRow b s j/alternatingRow b s h ≤ 4 := by
  have hjlo : 1 ≤ alternatingRow b s j := by unfold alternatingRow; split_ifs <;> linarith
  have hjhi : alternatingRow b s j < 3/2 := by unfold alternatingRow; split_ifs <;> linarith
  have hhlo : 1 ≤ alternatingRow b s h := by unfold alternatingRow; split_ifs <;> linarith
  have hhhi : alternatingRow b s h < 3/2 := by unfold alternatingRow; split_ifs <;> linarith
  have hpos := alternating_pos (by linarith : 0 < b) s h
  constructor
  · apply (le_div_iff₀ hpos).2
    linarith
  · apply (div_le_iff₀ hpos).2
    linarith

#print axioms alternating_separated
#print axioms nonperiodic_separated
end
end BDRS.TwoMomentSix
