import TraceHistory
import TraceFiniteKinematics
import TraceForcePotential

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 450000

theorem actual_small_block_entry {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j) (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (s : ℕ)
    (hsmall : ∀ j<detectionN K,‖tailForce K Q (s+j)‖≤detectionD K) :
    actualEnergy K hK hdiag hcrit (tailPair Q (s+1))≤tau := by
  let x : ℕ → Vec := fun j => (tailPair Q (s+j)).1
  let v : ℕ → Vec := fun j => (tailPair Q (s+j)).1-(tailPair Q (s+j)).2
  let g : ℕ → Vec := fun j => tailForce K Q (s+j)
  have hstep (j : ℕ) : tailPair Q (s+(j+1))=actualPairMap K (tailPair Q (s+j)) := by
    rw [show s+(j+1)=s+j+1 by omega]
    exact tailPair_recurrence hK hQ hrec (s+j)
  have hvel (j : ℕ) : v (j+1)=v j-g j := by
    dsimp [v,g,tailForce]
    rw [hstep j]
    change actualOutput K ((2:ℝ) • (tailPair Q (s+j)).1-(tailPair Q (s+j)).2)-(tailPair Q (s+j)).1=_
    unfold actualOutput
    module
  have hpos (j : ℕ) : x (j+1)=x j+v (j+1) := by
    dsimp [x,v]
    rw [hstep j]
    change actualOutput K ((2:ℝ) • (tailPair Q (s+j)).1-(tailPair Q (s+j)).2)=
      (tailPair Q (s+j)).1+(actualOutput K ((2:ℝ) • (tailPair Q (s+j)).1-(tailPair Q (s+j)).2)-(tailPair Q (s+j)).1)
    abel
  have hbound (j : ℕ) : ‖x j‖≤Real.sqrt 3*positionWidth K := by
    have hh := tailPair_in_positions hK hdiag hcrit hQ hrec (s+j)
    simpa only [Metric.mem_closedBall,dist_zero_right] using hh.1.1
  have hv := detection_velocity_bound K (hbound 0) (hbound (detectionN K)) hvel hpos hsmall
  change ‖(tailPair Q (s+1)).1-(tailPair Q (s+1)).2‖≤(5:ℝ)/4096 at hv
  have hW : actualStorage K hK hdiag hcrit (tailPair Q (s+1)).1≤tau/2 := by
    have h0 := actual_small_force_storage hK hdiag hcrit
      ((2:ℝ) • (tailPair Q s).1-(tailPair Q s).2) (hsmall 0 (detectionN_pos K))
    rw [tailPair_recurrence hK hQ hrec s]
    exact h0
  unfold actualEnergy
  norm_num [tau] at hW ⊢
  nlinarith [norm_nonneg ((tailPair Q (s+1)).1-(tailPair Q (s+1)).2)]

theorem actual_avoiding_block_entropy {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j) (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j)
    (havoid : ∀ k,tau<actualEnergy K hK hdiag hcrit (tailPair Q k)) (s : ℕ) :
    detectionD K^2/72≤∑ j∈Finset.range (detectionN K),tailEntropy K Q (s+j) := by
  have hex : ∃ j,j<detectionN K ∧ detectionD K<‖tailForce K Q (s+j)‖ := by
    by_contra hh
    push_neg at hh
    have he := actual_small_block_entry hK hdiag hcrit hQ hrec s hh
    exact (not_lt_of_ge he) (havoid (s+1))
  obtain ⟨j,hj,hfast⟩ := hex
  calc
    detectionD K^2/72≤tailEntropy K Q (s+j) := tail_force_entropy_floor hK hQ (s+j) hfast
    _ ≤_ := Finset.single_le_sum (fun k _ => tailEntropy_nonneg hK hQ (s+k)) (Finset.mem_range.2 hj)

#print axioms actual_small_block_entry
#print axioms actual_avoiding_block_entropy
end
end BDRS.DiagonalTrace
