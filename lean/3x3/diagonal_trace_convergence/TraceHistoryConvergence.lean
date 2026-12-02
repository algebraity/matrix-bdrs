import TraceFiniteEntry
import TraceTerminalConvergence

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior Filter Set
open scoped Topology
noncomputable section
set_option maxHeartbeats 450000

/-- EVERY positive actual cumulative history converges, with its own stationary
direction derived by finite trace payment and compact terminal descent. -/
theorem actual_history_converges {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j) (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) :
    ∃ xstar : Vec,MeanZero xstar ∧ physicalGradient K xstar=0 ∧
      Tendsto (fun n => centeredLog (Q n)) atTop (𝓝 xstar) := by
  obtain ⟨s,hs⟩ := actual_finite_terminal_entry hK hdiag hcrit hQ hrec
  have hp : tailPair Q s∈terminalPairSet K hK hdiag hcrit :=
    ⟨tailPair_in_positions hK hdiag hcrit hQ hrec s,hs⟩
  obtain ⟨xstar,hmean,hstationary,ht⟩ := actual_terminal_converges hK hdiag hcrit hp
  have hshift : Tendsto (fun n => tailPair Q (n+s)) atTop (𝓝 (xstar,xstar)) := by
    have he : (fun n => tailPair Q (n+s))=
        (fun n => (actualPairMap K)^[n] (tailPair Q s)) := funext (fun n => by
      rw [Nat.add_comm,tailPair_iterate hK hQ hrec])
    rw [he]
    exact ht
  have hall : Tendsto (tailPair Q) atTop (𝓝 (xstar,xstar)) :=
    (tendsto_add_atTop_iff_nat (f:=tailPair Q) s).1 hshift
  have hsecond : Tendsto (fun n => centeredLog (Q (n+2))) atTop (𝓝 xstar) :=
    (continuous_snd.tendsto (xstar,xstar)).comp hall
  exact ⟨xstar,hmean,hstationary,(tendsto_add_atTop_iff_nat 2).1 hsecond⟩

#print axioms actual_history_converges
end
end BDRS.DiagonalTrace
