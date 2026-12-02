import PhysicalNeighborhood

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- All anchored pair attraction yields the positive normalized cumulative
profile for the SAME original K,v. Neither a supplied scalar history nor a
normalization of the prescribed total is needed. -/
theorem original_converges_of_all_pairs_attracted
    {K : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    {z : PairState J j0}
    (hatt : ∀ x,Tendsto (fun n => (logPairMap K r c j0)^[n] x) atTop (𝓝 z)) :
    ∃ a : I → ℝ,∃ b : J → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1) atTop
        (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hK hr hc hv
  have hp := hatt (anchoredLog j0 (Q 1),anchoredLog j0 (Q 0))
  have hlogs : Tendsto (fun n => anchoredLog j0 (Q n)) atTop (𝓝 z.2) := by
    have hh := continuous_snd.continuousAt.tendsto.comp hp
    simpa only [Function.comp_def,logPairMap_iterate_history j0 hK hr hc hQ hrec] using hh
  let u : J → ℝ := fun j => Real.exp ((z.2:J → ℝ) j)
  have hu : ∀ j,0<u j := fun _ => Real.exp_pos _
  have hlim : Tendsto (fun n => BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    have heval : Continuous (fun x : anchorSpace j0 => (x:J → ℝ) j) :=
      (continuous_apply j).comp continuous_subtype_val
    have hh := Real.continuous_exp.continuousAt.tendsto.comp
      (heval.continuousAt.tendsto.comp hlogs)
    simpa only [Function.comp_def,anchoredLog,BDRS.ProjectiveReduction.normalize,
      Real.exp_log (div_pos (hQ _ _) (hQ _ _))] using hh
  obtain ⟨hfix,ht,hrow,hcol⟩ := R1_original j0 hK hr hc hmass hQ hu hlim hrec
  let a : I → ℝ := fun i => r i/rowDen K u i
  have hout : scaledOutput K r c u=fun i j => a i*K i j*u j := by
    funext i j
    unfold scaledOutput
    rw [hfix]
    dsimp [a]
    ring
  rw [hout] at ht hrow hcol
  refine ⟨a,u,(fun i => div_pos (hr i) (rowDen_pos hK hu i)),hu,?_,?_,?_⟩
  · rw [hseed] at ht
    exact ht
  · exact hrow
  · exact hcol

/-- A qualitative actual all-start convergence neighborhood about EVERY positive
ordinary-rank-at-most-two matrix and equal-total positive prescribed targets.
The nearby matrix may have full rank. Every dynamical/local hypothesis is
DERIVED, the original auxiliary start is arbitrary, and both original margins
are retained at their original common total. -/
theorem positive_rank_two_has_original_convergence_neighborhood
    {K0 : Matrix I J ℝ} {r0 : I → ℝ} {c0 : J → ℝ}
    (hK0 : ∀ i j,0<K0 i j) (hrank : K0.rank≤2)
    (hr0 : ∀ i,0<r0 i) (hc0 : ∀ j,0<c0 j)
    (hmass0 : ∑ i,r0 i=∑ j,c0 j) :
    ∃ U : Set (Parameter I J),IsOpen U ∧ (K0,r0,c0)∈U ∧
      ∀ (K : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ),
        (K,r,c)∈U → (∑ i,r i=∑ j,c j) → (∀ j,0<v j) →
        ∃ a : I → ℝ,∃ b : J → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
          Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1) atTop
            (𝓝 (fun i j => a i*K i j*b j)) ∧
          (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  classical
  let j0 : J := Classical.arbitrary J
  obtain ⟨U,hU,hbase,hnear⟩ := rank_two_has_all_pairs_neighborhood j0 hK0 hrank hr0 hc0 hmass0
  refine ⟨U,hU,hbase,?_⟩
  intro K r c v hmem hmass hv
  obtain ⟨hK,hr,hc,z,_,hatt⟩ := hnear (K,r,c) hmem
  exact original_converges_of_all_pairs_attracted j0 hK hr hc hmass hv hatt

#print axioms original_converges_of_all_pairs_attracted
#print axioms positive_rank_two_has_original_convergence_neighborhood
end
end BDRS.RankTwoNeighborhood
