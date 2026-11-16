import SourceMoments24
import CrossRatio24Reduced

namespace BDRS.TwoMomentSix
open BDRS.OrbitBlocksSix
open scoped Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev RetainedRows := Rows retainedPeriod
def retainedSeedNatTable : Fin 4 → C6 → ℕ :=
  ![![1,64,128,1,64,128], ![1,8192,65536,524288,2097152,1],
    ![2,2,2,1048576,8589934592,1], ![1,1,1,4096,262144,33554432]]
def retainedKernelNat (i : RetainedRows) (j : C6) : ℕ :=
  retainedSeedNatTable i.1 ((((j.val:Fin (periodLength (retainedPeriod i.1)))-i.2).val):C6)
lemma retained_table_cast (l : Fin 4) (j : C6) :
    (retainedSeedNatTable l j:ℝ)=retainedSeedTable l j := by
  fin_cases l <;> fin_cases j <;> norm_num [retainedSeedNatTable,retainedSeedTable]
lemma retained_kernel_cast (i : RetainedRows) (j : C6) :
    (retainedKernelNat i j:ℝ)=kernel retainedPeriod retainedSeed i j := by
  exact retained_table_cast _ _

lemma retained_nat_separated : ∀ i h : RetainedRows, i≠h → ∃ j : C6,
    retainedKernelNat i j*retainedKernelNat h 0≠retainedKernelNat i 0*retainedKernelNat h j := by
  decide +kernel
lemma retained_nat_nonperiod_two : ∀ i : RetainedRows, ∃ j : C6,
    retainedKernelNat i (j+2)≠retainedKernelNat i j := by
  decide +kernel

theorem retained_rows_separated (i h : RetainedRows) (hih : i≠h) : ∃ j : C6,
    kernel retainedPeriod retainedSeed i j*kernel retainedPeriod retainedSeed h 0≠
      kernel retainedPeriod retainedSeed i 0*kernel retainedPeriod retainedSeed h j := by
  obtain ⟨j,hj⟩ := retained_nat_separated i h hih
  refine ⟨j,?_⟩
  intro hh
  apply hj
  have hh' : ((retainedKernelNat i j*retainedKernelNat h 0:ℕ):ℝ)=
      ((retainedKernelNat i 0*retainedKernelNat h j:ℕ):ℝ) := by
    push_cast
    simpa only [retained_kernel_cast] using hh
  exact_mod_cast hh'

theorem retained_nonperiod_two (i : RetainedRows) : ∃ j : C6,
    kernel retainedPeriod retainedSeed i (j+2)≠kernel retainedPeriod retainedSeed i j := by
  obtain ⟨j,hj⟩ := retained_nat_nonperiod_two i
  refine ⟨j,?_⟩
  intro hh
  apply hj
  have hh' : (retainedKernelNat i (j+2):ℝ)=(retainedKernelNat i j:ℝ) := by
    simpa only [retained_kernel_cast] using hh
  exact_mod_cast hh'

lemma retained_ratio_enclosures (i : RetainedRows) (j h : C6) :
    BDRS.Cycle.Witness24Reduced.ratioLower j h≤
      kernel retainedPeriod retainedSeed i j/kernel retainedPeriod retainedSeed i h ∧
    kernel retainedPeriod retainedSeed i j/kernel retainedPeriod retainedSeed i h≤
      BDRS.Cycle.Witness24Reduced.ratioUpper j h := by
  rcases i with ⟨l,i⟩
  fin_cases l
  all_goals first | change Fin 3 at i | change Fin 6 at i
  all_goals fin_cases i <;> fin_cases j <;> fin_cases h <;>
    norm_num [kernel,retainedPeriod,retainedSeed,retainedSeedTable,
      BDRS.Cycle.Witness24Reduced.ratioLower,BDRS.Cycle.Witness24Reduced.ratioUpper,
      periodLength,show (-1:Fin 3)=2 by decide,show (-2:Fin 3)=1 by decide]

lemma source_envelopes_contain_low (j h : C6) (hjh : j≠h) :
    BDRS.Cycle.Witness24Reduced.ratioLower j h≤1/4 ∧
      4≤BDRS.Cycle.Witness24Reduced.ratioUpper j h := by
  fin_cases j <;> fin_cases h <;>
    norm_num [BDRS.Cycle.Witness24Reduced.ratioLower,BDRS.Cycle.Witness24Reduced.ratioUpper] at *

#print axioms retained_rows_separated
#print axioms retained_nonperiod_two
#print axioms retained_ratio_enclosures
end
end BDRS.TwoMomentSix
