import SectorAllPairs
import OriginalNeighborhood

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 500000
variable {I : Type*} [Fintype I] [Nonempty I]

/-- Arbitrary positive current/previous cumulative pairs of the SAME kernel,
with the actual fixed direction derived from the global physical sector. -/
theorem sector_history_has_profile_limit {K : I → Col → ℝ} {r : I → ℝ}
    {c : Col → ℝ} {Q : ℕ → Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hs : GlobalPairSector K r c)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn K r c (extrap Q n) j=Q (n+2) j) :
    ∃ u : Col → ℝ,(∀ j,0<u j) ∧ u 2=1 ∧
      Tendsto (fun n=>normalize (2 : Col) (Q n)) atTop (𝓝 u) ∧
      (∀ j,sinkhorn K r c u j=u j) := by
  obtain ⟨u,hu,hu0,hfix,hatt⟩:=sector_all_pairs_attracted hK hr hc hmass hs
  have hp:=hatt (anchoredLog (2 : Col) (Q 1),anchoredLog (2 : Col) (Q 0))
  have hlogs : Tendsto (fun n=>anchoredLog (2 : Col) (Q n)) atTop
      (𝓝 (anchoredLog (2 : Col) u)) := by
    have hh:=continuous_snd.continuousAt.tendsto.comp hp
    simpa only [Function.comp_def,logPairMap_iterate_history (2 : Col) hK hr hc hQ hrec] using hh
  have hlim : Tendsto (fun n=>normalize (2 : Col) (Q n)) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    have heval : Continuous (fun x : anchorSpace (2 : Col)=>(x : Col → ℝ) j) :=
      (continuous_apply j).comp continuous_subtype_val
    have hh:=Real.continuous_exp.continuousAt.tendsto.comp
      (heval.continuousAt.tendsto.comp hlogs)
    simpa only [Function.comp_def,anchoredLog,BDRS.ProjectiveReduction.normalize,
      hu0,div_one,Real.exp_log (div_pos (hQ _ _) (hQ _ _)),Real.exp_log (hu j)] using hh
  exact ⟨u,hu,hu0,hlim,hfix⟩

/-- Whole ORIGINAL matrix convergence and both ORIGINAL margins. The sole
nonpositivity hypothesis is the explicitly stated all-input sector criterion;
no rank, scalar, fixed point, work, energy, local basin or entry is supplied. -/
theorem sector_original_converges {K : I → Col → ℝ} {r : I → ℝ} {c v : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hs : GlobalPairSector K r c) (hv : ∀ j,0<v j) :
    ∃ a : I → ℝ,∃ b : Col → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep r c)^[n] (K,v)).1) atTop
        (𝓝 (fun i j=>a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  obtain ⟨_,_,_,_,hatt⟩:=sector_all_pairs_attracted hK hr hc hmass hs
  exact original_converges_of_all_pairs_attracted (2 : Col) hK hr hc hmass hv hatt

#print axioms sector_history_has_profile_limit
#print axioms sector_original_converges
end
end BDRS.PairedColumnSynchronization
