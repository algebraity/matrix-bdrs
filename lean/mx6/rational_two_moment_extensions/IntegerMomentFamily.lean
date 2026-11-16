import IntegerOrbitModel
import FamilyRationality
import SourceInteger24

namespace BDRS.TwoMomentSix
open BDRS.Cycle BDRS.OrbitBlocksSix BDRS.RealRotatingSix
noncomputable section
set_option maxHeartbeats 0

theorem integer_moment_family {J : Type*} [Fintype J] [Nonempty J]
    (n : ℕ) (extra : Bool) (e : Rows (familyPeriod n extra) ≃ J) :
    IntegerSixCounterexample (R:=J) BDRS.Cycle.Witness24Reduced.q := by
  apply integer_counterexample_of_data
    (K:=kernel (familyPeriod n extra) (familySeed n extra))
    (r:=rowMass (familyPeriod n extra) (familyWeight n extra))
    (per:=rowPerm (familyPeriod n extra)) e
    BDRS.Cycle.Witness24Reduced.q_pos source_q_rational
  · apply rotation_injective_of_two_inequalities <;> norm_num [BDRS.Cycle.Witness24Reduced.q]
  · exact kernel_pos (family_seed_pos n extra)
  · exact rowMass_pos (family_weight_pos n extra)
  · exact family_rowMass_rational n extra
  · exact family_input_rational n extra
  · exact kernel_covariant (familyPeriod n extra) (familySeed n extra)
  · exact mass_covariant (familyPeriod n extra) (familyWeight n extra)
  · intro j
    rw [balance_identity]
    exact family_balance n extra j
  · exact family_rows_separated n extra
  · exact family_kernel_crossratio_bound n extra
  · exact ⟨attainingRowA n extra,attainingRowB n extra,4,0,family_kernel_crossratio_attained n extra⟩

/-- Every literal Fin m shape, m≥24, admits a positive integer original
input, rational probability marginals and a rational positive original start,
with all m row directions distinct, exact least tail period six,
nonconvergence and largest cross-ratio exactly2^64. -/
theorem integer_counterexample_every_m_ge_twenty_four (m : ℕ) (hm : 24 ≤ m) :
    IntegerSixCounterexample (R:=Fin m) BDRS.Cycle.Witness24Reduced.q := by
  letI : NeZero m := ⟨by omega⟩
  by_cases h24 : m=24
  · subst m
    exact source_integer_counterexample
  have h25 : 25 ≤ m := by omega
  let n := (m-25)/2
  have hrem : (m-25)%2=0 ∨ (m-25)%2=1 := by omega
  rcases hrem with h0|h1
  · have hcard : Fintype.card (Rows (familyPeriod n false))=m := by
      rw [family_card]
      simp only [Bool.toNat_false,add_zero]
      dsimp only [n]
      omega
    exact integer_moment_family n false (Fintype.equivFinOfCardEq hcard)
  · have hcard : Fintype.card (Rows (familyPeriod n true))=m := by
      rw [family_card]
      simp only [Bool.toNat_true]
      dsimp only [n]
      omega
    exact integer_moment_family n true (Fintype.equivFinOfCardEq hcard)

#print axioms integer_moment_family
#print axioms integer_counterexample_every_m_ge_twenty_four
end
end BDRS.TwoMomentSix
