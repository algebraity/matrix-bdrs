import TraceAbsorber
import TraceGamma

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped Topology
noncomputable section
set_option maxHeartbeats 350000

/-- Tail index k is paper-current k+3 and original time k+2. BOTH
cumulative directions have already been produced. -/
def tailPair (Q : ℕ → Index → ℝ) (k : ℕ) : Vec × Vec :=
  (centeredLog (Q (k+3)),centeredLog (Q (k+2)))
def tailForce (K : Index → Index → ℝ) (Q : ℕ → Index → ℝ) (k : ℕ) : Vec :=
  actualForce K ((2:ℝ) • (tailPair Q k).1-(tailPair Q k).2)
def tailEntropy (K : Index → Index → ℝ) (Q : ℕ → Index → ℝ) (k : ℕ) : ℝ :=
  uniformKL (mass K (extrap Q (k+2)))
def tailGamma (K : Index → Index → ℝ) (Q : ℕ → Index → ℝ) (k : ℕ) : ℝ := historyGamma K Q (k+1)

lemma tailPair_recurrence {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ k j,0<Q k j)
    (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (k : ℕ) :
    tailPair Q (k+1)=actualPairMap K (tailPair Q k) :=
  (actual_centered_history hK hQ hrec (k+2)).symm
lemma tailPair_in_positions {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j) (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (k : ℕ) :
    tailPair Q k∈pairPositionSet K := actual_history_in_positions hK hdiag hcrit hQ hrec k
lemma tailPair_iterate {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ k j,0<Q k j)
    (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (s n : ℕ) :
    tailPair Q (s+n)=(actualPairMap K)^[n] (tailPair Q s) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show s+(n+1)=s+n+1 by omega,tailPair_recurrence hK hQ hrec (s+n),
      Function.iterate_succ_apply',ih]

lemma tailForce_input {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ k j,0<Q k j) (k : ℕ) :
    tailForce K Q k=centeredLog (mass K (extrap Q (k+2))) := by
  have he : (2:ℝ) • centeredLog (Q (k+3))-centeredLog (Q (k+2))=
      centeredLog (extrap Q (k+2)) := (centeredLog_bare (hQ (k+3)) (hQ (k+2))).symm
  unfold tailForce tailPair
  rw [he]
  unfold actualForce
  change centeredLog (mass K (profile (centeredLog (bare (Q (k+3)) (Q (k+2))))))=
    centeredLog (mass K (bare (Q (k+3)) (Q (k+2))))
  rw [mass_profile_centeredLog hK (bare_pos (hQ (k+3)) (hQ (k+2)))]
lemma tailEntropy_nonneg {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ k j,0<Q k j) (k : ℕ) : 0≤tailEntropy K Q k :=
  actual_bare_KL_nonneg hK (bare_pos (hQ (k+3)) (hQ (k+2)))
lemma tailGamma_lower {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hQ : ∀ k j,0<Q k j) (k : ℕ) :
    Real.log 3≤tailGamma K Q k := actual_history_gamma_lower hK hdiag hQ (k+1)
lemma tailGamma_payment {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j) (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (k : ℕ) :
    tailEntropy K Q k-4*chi K≤tailGamma K Q k-tailGamma K Q (k+1) :=
  actual_history_gamma_payment hK hdiag hcrit hQ hrec (k+1)
lemma tail_force_entropy_floor {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ k j,0<Q k j) (k : ℕ)
    (hfast : detectionD K<‖tailForce K Q k‖) : detectionD K^2/72≤tailEntropy K Q k := by
  apply entropy_floor_of_force (mass_pos hK (bare_pos (hQ (k+3)) (hQ (k+2))))
    (mass_sum hK (bare_pos (hQ (k+3)) (hQ (k+2)))) (detectionD_pos K) (detectionD_le_small K)
  rw [tailForce_input hK hQ k] at hfast
  exact hfast

#print axioms tailPair_recurrence
#print axioms tailGamma_payment
#print axioms tail_force_entropy_floor
end
end BDRS.DiagonalTrace
