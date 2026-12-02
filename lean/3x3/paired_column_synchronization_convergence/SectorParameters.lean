import AnchoredLogDynamics
import PhysicalPairSmooth
import ComplementPairPowers

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.SymmetricComplement
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 250000
variable {I : Type*} [Fintype I] [Nonempty I]

abbrev Col := Fin 3
abbrev SmallCol := Fin 2
abbrev ThreePair := PairState Col (2 : Col)
abbrev TwoPair := PairState SmallCol (1 : SmallCol)

def pairGap (z : Col → ℝ) : ℝ := Real.log (z 0/z 1)

def GlobalPairSector (K : I → Col → ℝ) (r : I → ℝ) (c : Col → ℝ) : Prop :=
  ∀ z : Col → ℝ, (∀ j,0<z j) →
    ((0≤pairGap z →
      0≤pairGap (sinkhorn K r c z) ∧
      pairGap (sinkhorn K r c z)≤tubeR*pairGap z) ∧
     (pairGap z≤0 →
      tubeR*pairGap z≤pairGap (sinkhorn K r c z) ∧
      pairGap (sinkhorn K r c z)≤0))

def AxisOutputTie (K : I → Col → ℝ) (r : I → ℝ) (c : Col → ℝ) : Prop :=
  ∀ z : Col → ℝ, (∀ j,0<z j) → z 0=z 1 →
    sinkhorn K r c z 0=sinkhorn K r c z 1

lemma positive_response {K : I → Col → ℝ} {r : I → ℝ} {c z : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hz : ∀ j,0<z j) (j : Col) : 0<sinkhorn K r c z j :=
  div_pos (hc j) (colDen_pos hK hr hz j)

lemma pairGap_log_sub {z : Col → ℝ} (hz : ∀ j,0<z j) :
    pairGap z=Real.log (z 0)-Real.log (z 1) :=
  Real.log_div (ne_of_gt (hz 0)) (ne_of_gt (hz 1))

lemma pairGap_exp (x : Col → ℝ) :
    pairGap (fun j=>Real.exp (x j))=x 0-x 1 := by
  rw [pairGap_log_sub (fun j=>Real.exp_pos (x j)),Real.log_exp,Real.log_exp]

lemma anchoredLog_pairGap {z : Col → ℝ} (hz : ∀ j,0<z j) (j0 : Col) :
    (anchoredLog j0 z : Col → ℝ) 0-(anchoredLog j0 z : Col → ℝ) 1=pairGap z := by
  change Real.log (z 0/z j0)-Real.log (z 1/z j0)=_
  rw [Real.log_div (ne_of_gt (hz 0)) (ne_of_gt (hz j0)),
    Real.log_div (ne_of_gt (hz 1)) (ne_of_gt (hz j0)),pairGap_log_sub hz]
  ring

theorem axis_output_tie_of_sector {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hs : GlobalPairSector K r c) : AxisOutputTie K r c := by
  intro z hz heq
  have hgap : pairGap z=0 := by
    simp only [pairGap,heq,div_self (ne_of_gt (hz 1)),Real.log_one]
  obtain ⟨hlo,hhi⟩ := (hs z hz).1 (by rw [hgap])
  rw [hgap,mul_zero] at hhi
  have hout : pairGap (sinkhorn K r c z)=0 := le_antisymm hhi hlo
  change Real.log (sinkhorn K r c z 0/sinkhorn K r c z 1)=0 at hout
  have hh := congrArg Real.exp hout
  rw [Real.exp_log (div_pos (positive_response hK hr hc hz 0)
    (positive_response hK hr hc hz 1)),Real.exp_zero] at hh
  exact (div_eq_one_iff_eq (ne_of_gt (positive_response hK hr hc hz 1))).1 hh

#print axioms axis_output_tie_of_sector
end
end BDRS.PairedColumnSynchronization
