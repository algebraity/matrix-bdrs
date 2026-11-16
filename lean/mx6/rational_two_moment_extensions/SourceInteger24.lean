import IntegerOrbitModel
import FamilyRationality

namespace BDRS.TwoMomentSix
open BDRS.Cycle BDRS.RealRotatingSix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def sourceKernelNat (i : BDRS.Cycle.Witness24Reduced.Rows) (j : C6) : ℕ :=
  2^BDRS.Cycle.Witness24Reduced.exponent i j
lemma source_kernel_cast (i : BDRS.Cycle.Witness24Reduced.Rows) (j : C6) :
    (sourceKernelNat i j:ℝ)=BDRS.Cycle.Witness24Reduced.K i j := by
  simp [sourceKernelNat,BDRS.Cycle.Witness24Reduced.K]
lemma source_nat_separated : ∀ i h : BDRS.Cycle.Witness24Reduced.Rows, i≠h → ∃ j : C6,
    sourceKernelNat i j*sourceKernelNat h 0≠sourceKernelNat i 0*sourceKernelNat h j := by
  decide +kernel
lemma source_rows_separated (i h : BDRS.Cycle.Witness24Reduced.Rows) (hih : i≠h) : ∃ j : C6,
    BDRS.Cycle.Witness24Reduced.K i j*BDRS.Cycle.Witness24Reduced.K h 0-
      BDRS.Cycle.Witness24Reduced.K i 0*BDRS.Cycle.Witness24Reduced.K h j≠0 := by
  obtain ⟨j,hj⟩ := source_nat_separated i h hih
  refine ⟨j,sub_ne_zero.mpr ?_⟩
  intro hh
  apply hj
  have he : ((sourceKernelNat i j*sourceKernelNat h 0:ℕ):ℝ)=
      ((sourceKernelNat i 0*sourceKernelNat h j:ℕ):ℝ) := by
    push_cast
    simpa only [source_kernel_cast] using hh
  exact_mod_cast he

def sourceSizeNat : C6 → ℕ := ![3,6,2,6,6,1]
lemma source_size_cast (j : C6) : (sourceSizeNat j:ℝ)=BDRS.Cycle.Witness24Reduced.sizes j := by
  fin_cases j <;> norm_num [sourceSizeNat,BDRS.Cycle.Witness24Reduced.sizes]
lemma source_rowMass_rational (i : BDRS.Cycle.Witness24Reduced.Rows) :
    RationalReal (BDRS.Cycle.Witness24Reduced.r i) := by
  unfold BDRS.Cycle.Witness24Reduced.r
  rw [←source_size_cast]
  exact rr_div (source_weight_rational _) (rr_nat _)
lemma source_input_rational (i : BDRS.Cycle.Witness24Reduced.Rows) (j : C6) :
    RationalReal (input BDRS.Cycle.Witness24Reduced.q BDRS.Cycle.Witness24Reduced.K i j) := by
  unfold input
  rw [←source_kernel_cast]
  exact rr_mul (rr_nat _) (source_Q_rational 1 j)
lemma source_balance (j : C6) :
    z BDRS.Cycle.Witness24Reduced.q j*
      colDen BDRS.Cycle.Witness24Reduced.K BDRS.Cycle.Witness24Reduced.r
        (z BDRS.Cycle.Witness24Reduced.q) j=target BDRS.Cycle.Witness24Reduced.q j := by
  rw [source_z_eq,BDRS.Cycle.Witness24Reduced.base_colDen,←source_target_eq]
  field_simp [ne_of_gt (BDRS.Cycle.Witness24Reduced.z_pos j)]

theorem source_integer_counterexample : IntegerSixCounterexample (R:=Fin 24) BDRS.Cycle.Witness24Reduced.q := by
  apply integer_counterexample_of_data (K:=BDRS.Cycle.Witness24Reduced.K)
    (r:=BDRS.Cycle.Witness24Reduced.r) (per:=BDRS.Cycle.Witness24Reduced.rowPerm)
    (Equiv.refl (Fin 24)) BDRS.Cycle.Witness24Reduced.q_pos source_q_rational
  · apply rotation_injective_of_two_inequalities <;> norm_num [BDRS.Cycle.Witness24Reduced.q]
  · exact BDRS.Cycle.Witness24Reduced.K_pos
  · exact BDRS.Cycle.Witness24Reduced.r_pos
  · exact source_rowMass_rational
  · exact source_input_rational
  · exact BDRS.Cycle.Witness24Reduced.K_rot
  · exact BDRS.Cycle.Witness24Reduced.r_rot
  · exact source_balance
  · exact source_rows_separated
  · exact BDRS.Cycle.Witness24Reduced.K_crossratio_bound
  · refine ⟨16,14,3,1,?_⟩
    norm_num [BDRS.Cycle.Witness24Reduced.K,BDRS.Cycle.Witness24Reduced.exponent]

#print axioms source_integer_counterexample
end
end BDRS.TwoMomentSix
