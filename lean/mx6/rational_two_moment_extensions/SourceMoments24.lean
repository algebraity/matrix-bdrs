import TwoOrbitMoments
import Witness24Reduced
import RotatingData

namespace BDRS.TwoMomentSix
open BDRS.Cycle
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C6 := Fin 6
abbrev W := BDRS.Cycle.Witness24Reduced.Rows

def evenMass (z : C6 → ℝ) : ℝ := z 0+z 2+z 4
def oddMass (z : C6 → ℝ) : ℝ := z 1+z 3+z 5
def twoSeed (b : ℝ) : Fin 2 → ℝ := ![1,b]
def twoResponse (z : C6 → ℝ) (b : ℝ) (j : C6) : ℝ :=
  (1/2)*∑ i : Fin 2, twoSeed b ((j.val:Fin 2)-i)*z j /
    (∑ h : C6, twoSeed b ((h.val:Fin 2)-i)*z h)

lemma two_response_formula (z : C6 → ℝ) (b : ℝ) (j : C6) :
    twoResponse z b j=z j*(if j.val%2=0 then evenGradient (evenMass z) (oddMass z) b
      else oddGradient (evenMass z) (oddMass z) b) := by
  have hden (i : Fin 2) :
      (∑ h : C6, twoSeed b ((h.val:Fin 2)-i)*z h)=
        if i=0 then evenMass z+b*oddMass z else b*evenMass z+oddMass z := by
    fin_cases i <;> norm_num [twoSeed,evenMass,oddMass,Fin.sum_univ_succ] <;> ring
  unfold twoResponse
  simp_rw [hden]
  fin_cases j <;>
    norm_num [twoSeed,evenGradient,oddGradient,Fin.sum_univ_succ] <;> ring

def retainedOldBlock : Fin 4 → C6 := ![0,1,3,4]
def retainedPeriod : Fin 4 → Fin 4 := ![2,3,3,3]
def retainedSeedTable : Fin 4 → C6 → ℝ :=
  ![![1,64,128,1,64,128], ![1,8192,65536,524288,2097152,1],
    ![2,2,2,1048576,8589934592,1], ![1,1,1,4096,262144,33554432]]
def retainedSeed (l : Fin 4) (i : Fin (BDRS.OrbitBlocksSix.periodLength (retainedPeriod l))) : ℝ :=
  retainedSeedTable l (i.val:C6)
def blockResponse (d : ℕ) [NeZero d] (s : Fin d → ℝ) (z : C6 → ℝ) (j : C6) : ℝ :=
  (1/(d:ℝ))*∑ i : Fin d, s ((j.val:Fin d)-i)*z j /
    (∑ h : C6, s ((h.val:Fin d)-i)*z h)
def retainedExplicit (z : C6 → ℝ) (j : C6) : Fin 4 → ℝ :=
  ![blockResponse 3 (fun i => retainedSeedTable 0 (i.val:C6)) z j,
    blockResponse 6 (fun i => retainedSeedTable 1 (i.val:C6)) z j,
    blockResponse 6 (fun i => retainedSeedTable 2 (i.val:C6)) z j,
    blockResponse 6 (fun i => retainedSeedTable 3 (i.val:C6)) z j]
lemma retained_response_explicit (z : C6 → ℝ) (l : Fin 4) (j : C6) :
    BDRS.OrbitBlocksSix.response retainedPeriod retainedSeed z l j=retainedExplicit z j l := by
  fin_cases l <;> rfl
def sourceRowMass (v : C6 → ℝ) (i : W) : ℝ :=
  v (BDRS.Cycle.Witness24Reduced.block i)/BDRS.Cycle.Witness24Reduced.sizes (BDRS.Cycle.Witness24Reduced.block i)
def retainedResponse (j : C6) (v : C6 → ℝ) : ℝ :=
  ∑ l, v (retainedOldBlock l)*BDRS.OrbitBlocksSix.response retainedPeriod retainedSeed
    BDRS.Cycle.Witness24Reduced.z l j
def E : ℝ := evenMass BDRS.Cycle.Witness24Reduced.z
def O : ℝ := oddMass BDRS.Cycle.Witness24Reduced.z
def H : ℝ := BDRS.Cycle.Witness24Reduced.w 2
def C : ℝ := BDRS.Cycle.Witness24Reduced.w 5

lemma E_pos : 0 < E := by norm_num [E,evenMass,BDRS.Cycle.Witness24Reduced.z]
lemma O_pos : 0 < O := by norm_num [O,oddMass,BDRS.Cycle.Witness24Reduced.z]
lemma H_pos : 0 < H := BDRS.Cycle.Witness24Reduced.w_pos 2
lemma C_pos : 0 < C := BDRS.Cycle.Witness24Reduced.w_pos 5
lemma retained_seed_pos (l : Fin 4)
    (i : Fin (BDRS.OrbitBlocksSix.periodLength (retainedPeriod l))) : 0 < retainedSeed l i := by
  unfold retainedSeed
  generalize (i.val:C6)=j
  fin_cases l <;> fin_cases j <;> norm_num [retainedSeedTable]

/-- Pure linear identity in the six block weights; no large source fractions are evaluated. -/
lemma source_response_decomposition (v : C6 → ℝ) (j : C6) :
    retainedResponse j v+
      v 2*BDRS.Cycle.Witness24Reduced.z j*(if j.val%2=0 then evenGradient E O 128 else oddGradient E O 128)+
      v 5*BDRS.Cycle.Witness24Reduced.z j/(E+O)=
    BDRS.Cycle.Witness24Reduced.z j*colDen BDRS.Cycle.Witness24Reduced.K
      (sourceRowMass v) BDRS.Cycle.Witness24Reduced.z j := by
  unfold retainedResponse
  simp_rw [retained_response_explicit]
  fin_cases j <;>
    norm_num [retainedOldBlock,retainedExplicit,blockResponse,retainedSeedTable,
      E,O,evenMass,oddMass,evenGradient,oddGradient,
      colDen,rowDen,BDRS.Cycle.Witness24Reduced.K,BDRS.Cycle.Witness24Reduced.exponent,
      sourceRowMass,BDRS.Cycle.Witness24Reduced.block,BDRS.Cycle.Witness24Reduced.sizes,
      BDRS.Cycle.Witness24Reduced.z,Fin.sum_univ_succ,
      show (-1:Fin 3)=2 by decide,show (-2:Fin 3)=1 by decide] <;> ring

lemma source_z_eq : BDRS.RealRotatingSix.z BDRS.Cycle.Witness24Reduced.q=BDRS.Cycle.Witness24Reduced.z := by
  funext j
  fin_cases j <;> norm_num [BDRS.RealRotatingSix.z,BDRS.Cycle.Witness24Reduced.q,BDRS.Cycle.Witness24Reduced.z]

lemma source_target_eq (j : C6) : BDRS.Cycle.Witness24Reduced.p j=
    BDRS.RealRotatingSix.target BDRS.Cycle.Witness24Reduced.q j := by
  have hz := source_z_eq
  unfold BDRS.RealRotatingSix.target BDRS.RealRotatingSix.alpha
  rw [hz]
  fin_cases j <;> norm_num [BDRS.Cycle.Witness24Reduced.p,BDRS.Cycle.Witness24Reduced.z,
    BDRS.Cycle.Witness24Reduced.q,Fin.sum_univ_succ]

theorem source_moment_balance (j : C6) :
    retainedResponse j BDRS.Cycle.Witness24Reduced.w+
      H*BDRS.Cycle.Witness24Reduced.z j*(if j.val%2=0 then evenGradient E O 128 else oddGradient E O 128)+
      C*BDRS.Cycle.Witness24Reduced.z j/(E+O)=
      BDRS.RealRotatingSix.target BDRS.Cycle.Witness24Reduced.q j := by
  have hh := source_response_decomposition BDRS.Cycle.Witness24Reduced.w j
  change retainedResponse j BDRS.Cycle.Witness24Reduced.w+
      H*BDRS.Cycle.Witness24Reduced.z j*(if j.val%2=0 then evenGradient E O 128 else oddGradient E O 128)+
      C*BDRS.Cycle.Witness24Reduced.z j/(E+O)=
    BDRS.Cycle.Witness24Reduced.z j*colDen BDRS.Cycle.Witness24Reduced.K
      BDRS.Cycle.Witness24Reduced.r BDRS.Cycle.Witness24Reduced.z j at hh
  rw [BDRS.Cycle.Witness24Reduced.base_colDen] at hh
  rw [←source_target_eq]
  rw [hh]
  field_simp [ne_of_gt (BDRS.Cycle.Witness24Reduced.z_pos j)]

#print axioms source_moment_balance
#print axioms two_response_formula
end
end BDRS.TwoMomentSix
